package com.khatapulse.app.pulse;

import android.content.Context;
import android.content.pm.PackageManager;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.List;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Parses bank/NBFC SMS messages (read & unread) tuned for Kotak, Axis, HDFC,
 * and NACH/EMI formats across up to 180 days.
 */
public final class SmsSyncHelper {
    private static final Pattern AMOUNT_PATTERN = Pattern.compile(
            "(?:rs\\.?|inr|₹)\\s*([0-9,]+(?:\\.[0-9]{1,2})?)",
            Pattern.CASE_INSENSITIVE);
    private static final Pattern CARD_LAST4_PATTERN = Pattern.compile(
            "(?:card(?:\\s+no\\.?)?|cc|ending(?:\\s+with)?|xx+)\\s*[-#*xX]*([0-9]{4})",
            Pattern.CASE_INSENSITIVE);
    private static final Pattern MERCHANT_PATTERN = Pattern.compile(
            "(?:\\bat|\\btowards)\\s+([A-Za-z0-9 &._*:/-]{2,45})",
            Pattern.CASE_INSENSITIVE);

    private static final String[] BANK_TOKENS = {
            "kotak", "axis", "hdfc", "icici", "sbi", "idfc", "indusind", "rbl", "yes bank", "amex", "au bank"
    };

    private SmsSyncHelper() {}

    public static class SyncResult {
        public int emiMatched;
        public int cardMatched;
    }

    public static boolean hasReadSmsPermission(Context context) {
        if (Build.VERSION.SDK_INT < 23) return true;
        return context.checkSelfPermission("android.permission.READ_SMS")
                == PackageManager.PERMISSION_GRANTED;
    }

    /**
     * Scans all inbox SMS (read AND unread) from the last 180 days.
     * Deduplication relies on emi_payments (loan+month) and card_spends (sms_hash),
     * so newly registered cards/loans retroactively capture past SMS on sync.
     */
    public static SyncResult syncInbox(Context context) {
        SyncResult result = new SyncResult();
        if (!hasReadSmsPermission(context)) return result;

        long lookbackMs = System.currentTimeMillis() - (180L * 24L * 60L * 60L * 1000L);
        Uri uri = Uri.parse("content://sms/inbox");
        String[] projection = {"address", "body", "date"};
        String selection = "date >= ?";
        String[] args = {String.valueOf(lookbackMs)};

        Cursor cursor = null;
        try {
            cursor = context.getContentResolver().query(uri, projection, selection, args, "date DESC");
            if (cursor == null) return result;
            while (cursor.moveToNext()) {
                String sender = cursor.getString(0);
                String body = cursor.getString(1);
                long dateMs = cursor.getLong(2);
                int outcome = processSmsText(context, sender, body, dateMs, false);
                if (outcome == 1) result.emiMatched++;
                else if (outcome == 2) result.cardMatched++;
            }
        } catch (Throwable ignored) {
        } finally {
            if (cursor != null) cursor.close();
        }
        return result;
    }

    /**
     * @return 0 = ignored/already recorded, 1 = EMI recorded, 2 = Card spend recorded
     */
    public static int processSmsText(Context context, String sender, String body, long timestampMs, boolean notifyForCard) {
        if (body == null || body.trim().isEmpty()) return 0;

        // Normalize multi-line bank SMS (e.g. Axis Bank newline before merchant)
        String cleanBody = body.replaceAll("\\s+", " ").trim();
        String lower = cleanBody.toLowerCase(Locale.ROOT);
        String senderLower = sender == null ? "" : sender.toLowerCase(Locale.ROOT);

        // Hard noise exclusions (OTPs, promos, reminders, reversals, bill statements)
        if (lower.contains("otp")
                || lower.contains("one time password")
                || lower.contains("verification code")
                || lower.contains("emi reminder")
                || lower.contains("maintain balance")
                || lower.contains("click & pay")
                || lower.contains("is due on")
                || lower.contains("due in ")) {
            return 0;
        }

        String hash = sha256(senderLower + "|" + (timestampMs / 60000L) + "|" + cleanBody);
        PulseDatabase db = PulseDatabase.getInstance(context);

        String snippet = cleanBody.length() > 140 ? cleanBody.substring(0, 140) + "..." : cleanBody;
        double amount = extractAmount(cleanBody);

        // 1) Check EMI Debits (Loan number match OR NACH/ECS debit matching expected amount/name)
        List<PulseDatabase.EmiLoan> loans = db.getAllEmiLoans();
        if (!loans.isEmpty() && isActualEmiDebit(lower)) {
            String normalizedBody = cleanBody.replaceAll("[^A-Za-z0-9]", "").toLowerCase(Locale.ROOT);
            for (PulseDatabase.EmiLoan loan : loans) {
                if (!loan.active || loan.loanNumber == null) continue;
                String normLoan = loan.loanNumber.replaceAll("[^A-Za-z0-9]", "").toLowerCase(Locale.ROOT);
                boolean matchedByNumber = false;
                if (normLoan.length() >= 4) {
                    String last4 = normLoan.substring(normLoan.length() - 4);
                    matchedByNumber = normalizedBody.contains(normLoan) || lower.contains(last4);
                }

                boolean matchedByNachAndAmount = false;
                if (!matchedByNumber && (lower.contains("nach") || lower.contains("ecs") || lower.contains("emi"))
                        && amount > 0 && loan.expectedAmount > 0) {
                    double diff = Math.abs(amount - loan.expectedAmount);
                    if (diff <= Math.max(50.0, loan.expectedAmount * 0.05)) {
                        matchedByNachAndAmount = true;
                    }
                }

                if (matchedByNumber || matchedByNachAndAmount) {
                    double finalAmt = amount > 0 ? amount : loan.expectedAmount;
                    if (finalAmt > 0) {
                        String emiReason = loan.loanName + " Monthly EMI";
                        long rowId = db.recordEmiPayment(loan.id, finalAmt, timestampMs, "AUTO_SMS", emiReason, hash, snippet);
                        db.markSmsProcessed(hash);
                        if (rowId > 0) return 1;
                    }
                }
            }
        }

        // 2) Check Credit Card Spend (including Axis Bill Pay "Processed payment of INR ... - Axis Bank" when user holds an Axis card)
        boolean isAxisBillPay = lower.contains("processed payment of") && (lower.contains("axis bank") || senderLower.contains("axis"));
        if (amount > 0 && (isCardSpendContext(lower) || isAxisBillPay)) {
            String detectedLast4 = extractCardLast4(cleanBody);
            List<PulseDatabase.CreditCard> cards = db.getAllCreditCards();
            long matchedCardId = 0;
            String matchedLabel = "Credit Card";
            String matchedLast4 = detectedLast4;

            // Pass A: exact last-4 match
            for (PulseDatabase.CreditCard card : cards) {
                if (!card.active || card.last4 == null || card.last4.isEmpty()) continue;
                if (card.last4.equals(detectedLast4) || cleanBody.contains(card.last4)) {
                    matchedCardId = card.id;
                    matchedLabel = card.cardName + " (" + card.last4 + ")";
                    matchedLast4 = card.last4;
                    break;
                }
            }

            // Pass B: fallback by Bank Name when SMS omits last 4 digits (e.g. Axis Bill Pay or card-less bank SMS)
            if (matchedCardId == 0) {
                PulseDatabase.CreditCard bankCard = findUniqueCardByBank(cards, lower + " " + senderLower);
                if (bankCard != null) {
                    matchedCardId = bankCard.id;
                    matchedLabel = bankCard.cardName + " (" + bankCard.last4 + ")";
                    matchedLast4 = bankCard.last4;
                }
            }

            if (matchedCardId > 0 || (!isAxisBillPay && lower.contains("credit card"))) {
                if (matchedCardId == 0 && !matchedLast4.isEmpty()) {
                    matchedLabel = "Card XX" + matchedLast4;
                }
                String merchant = isAxisBillPay ? "Axis Bill Pay" : extractMerchant(cleanBody);
                long spendId = db.recordCardSpend(
                        matchedCardId,
                        matchedLast4,
                        amount,
                        merchant,
                        "",
                        timestampMs,
                        "AUTO_SMS",
                        hash,
                        snippet);
                db.markSmsProcessed(hash);
                if (spendId > 0) {
                    if (notifyForCard) {
                        PulseNotifier.showCardReasonPrompt(context, spendId, matchedLabel, amount, merchant);
                    }
                    return 2;
                }
            }
        }

        return 0;
    }

    private static PulseDatabase.CreditCard findUniqueCardByBank(List<PulseDatabase.CreditCard> cards, String smsContext) {
        PulseDatabase.CreditCard match = null;
        int matchCount = 0;
        for (String bank : BANK_TOKENS) {
            if (!smsContext.contains(bank)) continue;
            for (PulseDatabase.CreditCard c : cards) {
                if (c.active && c.cardName != null && c.cardName.toLowerCase(Locale.ROOT).contains(bank)) {
                    match = c;
                    matchCount++;
                }
            }
        }
        return matchCount == 1 ? match : null;
    }

    private static boolean isActualEmiDebit(String lower) {
        if (lower.contains("reminder") || lower.contains("upcoming") || lower.contains("please pay")) {
            return false;
        }
        boolean hasDebit = lower.contains("debited")
                || lower.contains("deducted")
                || lower.contains("paid")
                || lower.contains("received")
                || lower.contains("successful");
        boolean hasEmiHint = lower.contains("emi")
                || lower.contains("loan")
                || lower.contains("nach")
                || lower.contains("ecs")
                || lower.contains("auto-debit")
                || lower.contains("autodebit");
        return hasDebit && hasEmiHint;
    }

    private static boolean isCardSpendContext(String lower) {
        if (lower.contains("debit card")
                || lower.contains("payment received")
                || lower.contains("thank you for payment")
                || lower.contains("credited to your")
                || lower.contains("declined")
                || lower.contains("reversed")
                || lower.contains("refund")
                || lower.contains("cashback")
                || lower.contains("statement for")
                || lower.contains("total due")
                || lower.contains("min due")
                || lower.contains("limit options")
                || lower.contains("has been generated")) {
            return false;
        }
        boolean hasCardWord = lower.contains("credit card")
                || lower.contains("bank card")
                || lower.contains("card xx")
                || lower.contains("card no")
                || lower.contains("card ending")
                || lower.contains("cc ");
        boolean hasSpendWord = lower.contains("spent")
                || lower.contains("debited")
                || lower.contains("txn")
                || lower.contains("purchase");
        return hasCardWord && hasSpendWord;
    }

    private static double extractAmount(String body) {
        Matcher m = AMOUNT_PATTERN.matcher(body);
        if (m.find()) {
            try {
                return Double.parseDouble(m.group(1).replace(",", ""));
            } catch (NumberFormatException ignored) {}
        }
        return 0;
    }

    private static String extractCardLast4(String body) {
        Matcher m = CARD_LAST4_PATTERN.matcher(body);
        if (m.find()) {
            return m.group(1);
        }
        return "";
    }

    private static String extractMerchant(String body) {
        Matcher m = MERCHANT_PATTERN.matcher(body);
        while (m.find()) {
            String raw = m.group(1).trim();
            // Skip "on 27-11-26" date matches if captured, trim trailing "Avl limit" / "On 2026..."
            raw = raw.replaceAll("(?i)\\s+(?:avl|not you|on\\s+\\d{2}[-/]\\d{2}|on\\s+20\\d{2}).*$", "").trim();
            if (raw.endsWith(".")) raw = raw.substring(0, raw.length() - 1).trim();
            if (!raw.isEmpty() && !raw.toLowerCase(Locale.ROOT).startsWith("kotak")
                    && !raw.toLowerCase(Locale.ROOT).startsWith("axis")
                    && !raw.toLowerCase(Locale.ROOT).startsWith("hdfc card")) {
                return raw;
            }
        }
        return "";
    }

    private static String sha256(String input) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] digest = md.digest(input.getBytes(StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder(digest.length * 2);
            for (byte b : digest) {
                sb.append(String.format(Locale.US, "%02x", b));
            }
            return sb.toString();
        } catch (Exception e) {
            return String.valueOf(input.hashCode());
        }
    }
}
