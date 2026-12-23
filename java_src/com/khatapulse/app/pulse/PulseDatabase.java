package com.khatapulse.app.pulse;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;

import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.List;
import java.util.Locale;

/**
 * Dedicated SQLite storage for KhataPulse EMI loans, EMI payments,
 * credit cards (with billing cycle day), card spends, and SMS deduplication.
 */
public class PulseDatabase extends SQLiteOpenHelper {
    private static final String DB_NAME = "khata_pulse.db";
    private static final int DB_VERSION = 2;
    private static PulseDatabase instance;

    public static class EmiLoan {
        public long id;
        public String loanName;
        public String loanNumber;
        public double expectedAmount;
        public int dueDay;
        public boolean active;
        public boolean paidThisMonth;
        public long lastPaidAt;
        public double lastPaidAmount;
        public int totalPaidCount;
        public double totalPaidAmount;
    }

    public static class EmiPayment {
        public long id;
        public long loanId;
        public String loanName;
        public String loanNumber;
        public double amount;
        public long paidAt;
        public String yearMonth;
        public String source;
        public String reason;
        public String smsSnippet;
    }

    public static class CreditCard {
        public long id;
        public String cardName;
        public String last4;
        public int billDay;
        public boolean active;
        public double cycleTotal;
        public int pendingReasonCount;
    }

    public static class CardSpend {
        public long id;
        public long cardId;
        public String cardName;
        public String cardLast4;
        public double amount;
        public String merchant;
        public String reason;
        public long spentAt;
        public String source;
        public String smsSnippet;
    }

    public static class BillingCycle {
        public long startMs;
        public long endMs;
        public String label;
    }

    private PulseDatabase(Context context) {
        super(context.getApplicationContext(), DB_NAME, null, DB_VERSION);
    }

    public static synchronized PulseDatabase getInstance(Context context) {
        if (instance == null) {
            instance = new PulseDatabase(context);
        }
        return instance;
    }

    @Override
    public void onCreate(SQLiteDatabase db) {
        db.execSQL("CREATE TABLE emi_loans ("
                + "id INTEGER PRIMARY KEY AUTOINCREMENT,"
                + "loan_name TEXT NOT NULL,"
                + "loan_number TEXT NOT NULL,"
                + "expected_amount REAL NOT NULL DEFAULT 0,"
                + "due_day INTEGER NOT NULL DEFAULT 5,"
                + "active INTEGER NOT NULL DEFAULT 1,"
                + "created_at INTEGER NOT NULL)");

        db.execSQL("CREATE TABLE emi_payments ("
                + "id INTEGER PRIMARY KEY AUTOINCREMENT,"
                + "loan_id INTEGER NOT NULL,"
                + "amount REAL NOT NULL,"
                + "paid_at INTEGER NOT NULL,"
                + "year_month TEXT NOT NULL,"
                + "sms_hash TEXT DEFAULT '',"
                + "sms_snippet TEXT DEFAULT '',"
                + "reason TEXT DEFAULT '',"
                + "source TEXT NOT NULL DEFAULT 'MANUAL',"
                + "created_at INTEGER NOT NULL,"
                + "FOREIGN KEY(loan_id) REFERENCES emi_loans(id) ON DELETE CASCADE)");

        db.execSQL("CREATE INDEX idx_emi_pay_loan_ym ON emi_payments(loan_id, year_month)");

        db.execSQL("CREATE TABLE credit_cards ("
                + "id INTEGER PRIMARY KEY AUTOINCREMENT,"
                + "card_name TEXT NOT NULL,"
                + "last4 TEXT NOT NULL,"
                + "bill_day INTEGER NOT NULL DEFAULT 1,"
                + "active INTEGER NOT NULL DEFAULT 1,"
                + "created_at INTEGER NOT NULL)");

        db.execSQL("CREATE TABLE card_spends ("
                + "id INTEGER PRIMARY KEY AUTOINCREMENT,"
                + "card_id INTEGER NOT NULL DEFAULT 0,"
                + "card_last4 TEXT NOT NULL DEFAULT '',"
                + "amount REAL NOT NULL,"
                + "merchant TEXT DEFAULT '',"
                + "reason TEXT DEFAULT '',"
                + "spent_at INTEGER NOT NULL,"
                + "sms_hash TEXT DEFAULT '',"
                + "sms_snippet TEXT DEFAULT '',"
                + "source TEXT NOT NULL DEFAULT 'MANUAL',"
                + "created_at INTEGER NOT NULL)");

        db.execSQL("CREATE INDEX idx_card_spends_time ON card_spends(spent_at DESC)");

        db.execSQL("CREATE TABLE processed_sms ("
                + "sms_hash TEXT PRIMARY KEY,"
                + "processed_at INTEGER NOT NULL)");
    }

    @Override
    public void onUpgrade(SQLiteDatabase db, int oldVersion, int newVersion) {
        if (oldVersion < 2) {
            try {
                db.execSQL("ALTER TABLE credit_cards ADD COLUMN bill_day INTEGER NOT NULL DEFAULT 1");
            } catch (Exception ignored) {}
            try {
                db.execSQL("ALTER TABLE emi_payments ADD COLUMN reason TEXT DEFAULT ''");
            } catch (Exception ignored) {}
        }
    }

    public static String toYearMonth(long timestampMs) {
        return new SimpleDateFormat("yyyy-MM", Locale.US).format(new Date(timestampMs));
    }

    /**
     * Computes billing cycle [startMs, endMs) for a given billDay (1..31).
     * offset = 0 is current cycle, 1 is previous cycle, up to 4 (last 5 cycles).
     */
    public static BillingCycle getBillingCycle(int billDay, int offset) {
        int safeDay = Math.max(1, Math.min(28, billDay));
        Calendar now = Calendar.getInstance();
        Calendar start = Calendar.getInstance();
        start.set(Calendar.HOUR_OF_DAY, 0);
        start.set(Calendar.MINUTE, 0);
        start.set(Calendar.SECOND, 0);
        start.set(Calendar.MILLISECOND, 0);

        if (now.get(Calendar.DAY_OF_MONTH) >= safeDay) {
            start.set(Calendar.DAY_OF_MONTH, safeDay);
        } else {
            start.add(Calendar.MONTH, -1);
            start.set(Calendar.DAY_OF_MONTH, safeDay);
        }
        if (offset > 0) {
            start.add(Calendar.MONTH, -offset);
        }

        Calendar end = (Calendar) start.clone();
        end.add(Calendar.MONTH, 1);

        Calendar endDisplay = (Calendar) end.clone();
        endDisplay.add(Calendar.MILLISECOND, -1);

        SimpleDateFormat fmt = new SimpleDateFormat("dd MMM", Locale.US);
        BillingCycle bc = new BillingCycle();
        bc.startMs = start.getTimeInMillis();
        bc.endMs = end.getTimeInMillis();
        bc.label = fmt.format(start.getTime()) + " - " + fmt.format(endDisplay.getTime());
        return bc;
    }

    public synchronized boolean isSmsProcessed(String smsHash) {
        if (smsHash == null || smsHash.isEmpty()) return false;
        SQLiteDatabase db = getReadableDatabase();
        Cursor c = db.rawQuery("SELECT 1 FROM processed_sms WHERE sms_hash = ? LIMIT 1", new String[]{smsHash});
        try {
            return c.moveToFirst();
        } finally {
            c.close();
        }
    }

    public synchronized void markSmsProcessed(String smsHash) {
        if (smsHash == null || smsHash.isEmpty()) return;
        SQLiteDatabase db = getWritableDatabase();
        ContentValues cv = new ContentValues();
        cv.put("sms_hash", smsHash);
        cv.put("processed_at", System.currentTimeMillis());
        db.insertWithOnConflict("processed_sms", null, cv, SQLiteDatabase.CONFLICT_IGNORE);
    }

    // --- EMI Loans ---

    public synchronized long addEmiLoan(String name, String loanNumber, double expectedAmount, int dueDay) {
        SQLiteDatabase db = getWritableDatabase();
        ContentValues cv = new ContentValues();
        cv.put("loan_name", name.trim());
        cv.put("loan_number", loanNumber.trim());
        cv.put("expected_amount", expectedAmount);
        cv.put("due_day", Math.max(1, Math.min(31, dueDay)));
        cv.put("active", 1);
        cv.put("created_at", System.currentTimeMillis());
        return db.insert("emi_loans", null, cv);
    }

    public synchronized void deleteEmiLoan(long loanId) {
        SQLiteDatabase db = getWritableDatabase();
        db.delete("emi_payments", "loan_id = ?", new String[]{String.valueOf(loanId)});
        db.delete("emi_loans", "id = ?", new String[]{String.valueOf(loanId)});
    }

    public synchronized void deleteEmiPayment(long paymentId) {
        SQLiteDatabase db = getWritableDatabase();
        db.delete("emi_payments", "id = ?", new String[]{String.valueOf(paymentId)});
    }

    public synchronized EmiLoan getEmiLoanById(long loanId) {
        List<EmiLoan> all = getAllEmiLoans();
        for (EmiLoan l : all) {
            if (l.id == loanId) return l;
        }
        return null;
    }

    public synchronized List<EmiLoan> getAllEmiLoans() {
        List<EmiLoan> list = new ArrayList<>();
        String currentYm = toYearMonth(System.currentTimeMillis());
        SQLiteDatabase db = getReadableDatabase();
        Cursor c = db.rawQuery("SELECT id, loan_name, loan_number, expected_amount, due_day, active FROM emi_loans ORDER BY due_day ASC, id DESC", null);
        try {
            while (c.moveToNext()) {
                EmiLoan loan = new EmiLoan();
                loan.id = c.getLong(0);
                loan.loanName = c.getString(1);
                loan.loanNumber = c.getString(2);
                loan.expectedAmount = c.getDouble(3);
                loan.dueDay = c.getInt(4);
                loan.active = c.getInt(5) == 1;

                Cursor pc = db.rawQuery(
                        "SELECT amount, paid_at FROM emi_payments WHERE loan_id = ? AND year_month = ? ORDER BY paid_at DESC LIMIT 1",
                        new String[]{String.valueOf(loan.id), currentYm});
                try {
                    if (pc.moveToFirst()) {
                        loan.paidThisMonth = true;
                        loan.lastPaidAmount = pc.getDouble(0);
                        loan.lastPaidAt = pc.getLong(1);
                    }
                } finally {
                    pc.close();
                }

                Cursor sc = db.rawQuery(
                        "SELECT COUNT(*), COALESCE(SUM(amount), 0) FROM emi_payments WHERE loan_id = ?",
                        new String[]{String.valueOf(loan.id)});
                try {
                    if (sc.moveToFirst()) {
                        loan.totalPaidCount = sc.getInt(0);
                        loan.totalPaidAmount = sc.getDouble(1);
                    }
                } finally {
                    sc.close();
                }
                list.add(loan);
            }
        } finally {
            c.close();
        }
        return list;
    }

    public synchronized boolean hasEmiPaymentForMonth(long loanId, String yearMonth) {
        SQLiteDatabase db = getReadableDatabase();
        Cursor c = db.rawQuery(
                "SELECT 1 FROM emi_payments WHERE loan_id = ? AND year_month = ? LIMIT 1",
                new String[]{String.valueOf(loanId), yearMonth});
        try {
            return c.moveToFirst();
        } finally {
            c.close();
        }
    }

    public synchronized long recordEmiPayment(long loanId, double amount, long paidAt, String source, String reason, String smsHash, String snippet) {
        String ym = toYearMonth(paidAt);
        if ("AUTO_SMS".equals(source) && hasEmiPaymentForMonth(loanId, ym)) {
            return -1L;
        }
        SQLiteDatabase db = getWritableDatabase();
        ContentValues cv = new ContentValues();
        cv.put("loan_id", loanId);
        cv.put("amount", amount);
        cv.put("paid_at", paidAt);
        cv.put("year_month", ym);
        cv.put("source", source);
        cv.put("reason", reason == null ? "" : reason.trim());
        cv.put("sms_hash", smsHash == null ? "" : smsHash);
        cv.put("sms_snippet", snippet == null ? "" : snippet);
        cv.put("created_at", System.currentTimeMillis());
        return db.insert("emi_payments", null, cv);
    }

    public synchronized void updateEmiPaymentReason(long paymentId, String reason) {
        SQLiteDatabase db = getWritableDatabase();
        ContentValues cv = new ContentValues();
        cv.put("reason", reason == null ? "" : reason.trim());
        db.update("emi_payments", cv, "id = ?", new String[]{String.valueOf(paymentId)});
    }

    public synchronized void updateEmiPayment(long paymentId, double amount, long paidAt, String reason) {
        SQLiteDatabase db = getWritableDatabase();
        ContentValues cv = new ContentValues();
        cv.put("amount", amount);
        cv.put("paid_at", paidAt);
        cv.put("year_month", toYearMonth(paidAt));
        cv.put("reason", reason == null ? "" : reason.trim());
        db.update("emi_payments", cv, "id = ?", new String[]{String.valueOf(paymentId)});
    }

    public synchronized void deleteEmiPayments(List<Long> paymentIds) {
        if (paymentIds == null || paymentIds.isEmpty()) return;
        SQLiteDatabase db = getWritableDatabase();
        db.beginTransaction();
        try {
            for (Long id : paymentIds) {
                db.delete("emi_payments", "id = ?", new String[]{String.valueOf(id)});
            }
            db.setTransactionSuccessful();
        } finally {
            db.endTransaction();
        }
    }

    public synchronized void deleteEmiLoans(List<Long> loanIds) {
        if (loanIds == null || loanIds.isEmpty()) return;
        SQLiteDatabase db = getWritableDatabase();
        db.beginTransaction();
        try {
            for (Long id : loanIds) {
                db.delete("emi_payments", "loan_id = ?", new String[]{String.valueOf(id)});
                db.delete("emi_loans", "id = ?", new String[]{String.valueOf(id)});
            }
            db.setTransactionSuccessful();
        } finally {
            db.endTransaction();
        }
    }

    public synchronized List<EmiPayment> getPaymentsForLoan(long loanId) {
        return queryEmiPayments("WHERE p.loan_id = ?", new String[]{String.valueOf(loanId)}, 200);
    }

    public synchronized List<EmiPayment> getRecentEmiPayments(int limit) {
        return queryEmiPayments("", null, limit);
    }

    private List<EmiPayment> queryEmiPayments(String whereClause, String[] args, int limit) {
        List<EmiPayment> list = new ArrayList<>();
        SQLiteDatabase db = getReadableDatabase();
        String sql = "SELECT p.id, p.loan_id, l.loan_name, l.loan_number, p.amount, p.paid_at, p.year_month, p.source, p.reason, p.sms_snippet "
                + "FROM emi_payments p LEFT JOIN emi_loans l ON p.loan_id = l.id "
                + whereClause + " ORDER BY p.paid_at DESC LIMIT " + limit;
        Cursor c = db.rawQuery(sql, args);
        try {
            while (c.moveToNext()) {
                EmiPayment p = new EmiPayment();
                p.id = c.getLong(0);
                p.loanId = c.getLong(1);
                p.loanName = c.getString(2) == null ? "Loan" : c.getString(2);
                p.loanNumber = c.getString(3) == null ? "" : c.getString(3);
                p.amount = c.getDouble(4);
                p.paidAt = c.getLong(5);
                p.yearMonth = c.getString(6);
                p.source = c.getString(7);
                p.reason = c.getString(8) == null ? "" : c.getString(8);
                p.smsSnippet = c.getString(9) == null ? "" : c.getString(9);
                list.add(p);
            }
        } finally {
            c.close();
        }
        return list;
    }

    // --- Credit Cards & Spends ---

    public synchronized long addCreditCard(String cardName, String last4, int billDay) {
        SQLiteDatabase db = getWritableDatabase();
        ContentValues cv = new ContentValues();
        cv.put("card_name", cardName.trim());
        cv.put("last4", last4.trim());
        cv.put("bill_day", Math.max(1, Math.min(28, billDay)));
        cv.put("active", 1);
        cv.put("created_at", System.currentTimeMillis());
        long id = db.insert("credit_cards", null, cv);
        if (id > 0 && last4 != null && !last4.trim().isEmpty()) {
            ContentValues linkCv = new ContentValues();
            linkCv.put("card_id", id);
            db.update("card_spends", linkCv, "card_id = 0 AND card_last4 = ?", new String[]{last4.trim()});
        }
        return id;
    }

    public synchronized void updateCreditCardBillDay(long cardId, int billDay) {
        SQLiteDatabase db = getWritableDatabase();
        ContentValues cv = new ContentValues();
        cv.put("bill_day", Math.max(1, Math.min(28, billDay)));
        db.update("credit_cards", cv, "id = ?", new String[]{String.valueOf(cardId)});
    }

    public synchronized void deleteCreditCard(long cardId, String last4) {
        SQLiteDatabase db = getWritableDatabase();
        db.delete("card_spends", "card_id = ? OR (card_last4 != '' AND card_last4 = ?)",
                new String[]{String.valueOf(cardId), last4 == null ? "" : last4});
        db.delete("credit_cards", "id = ?", new String[]{String.valueOf(cardId)});
    }

    public synchronized void deleteCardSpend(long spendId) {
        SQLiteDatabase db = getWritableDatabase();
        db.delete("card_spends", "id = ?", new String[]{String.valueOf(spendId)});
    }

    public synchronized void deleteCardSpends(List<Long> spendIds) {
        if (spendIds == null || spendIds.isEmpty()) return;
        SQLiteDatabase db = getWritableDatabase();
        db.beginTransaction();
        try {
            for (Long id : spendIds) {
                db.delete("card_spends", "id = ?", new String[]{String.valueOf(id)});
            }
            db.setTransactionSuccessful();
        } finally {
            db.endTransaction();
        }
    }

    public synchronized void deleteCreditCards(List<CreditCard> cards) {
        if (cards == null || cards.isEmpty()) return;
        SQLiteDatabase db = getWritableDatabase();
        db.beginTransaction();
        try {
            for (CreditCard c : cards) {
                db.delete("card_spends", "card_id = ? OR (card_last4 != '' AND card_last4 = ?)",
                        new String[]{String.valueOf(c.id), c.last4 == null ? "" : c.last4});
                db.delete("credit_cards", "id = ?", new String[]{String.valueOf(c.id)});
            }
            db.setTransactionSuccessful();
        } finally {
            db.endTransaction();
        }
    }

    public synchronized CreditCard getCreditCardById(long cardId) {
        List<CreditCard> all = getAllCreditCards();
        for (CreditCard c : all) {
            if (c.id == cardId) return c;
        }
        return null;
    }

    public synchronized List<CreditCard> getAllCreditCards() {
        List<CreditCard> list = new ArrayList<>();
        SQLiteDatabase db = getReadableDatabase();
        Cursor c = db.rawQuery("SELECT id, card_name, last4, bill_day, active FROM credit_cards ORDER BY id DESC", null);
        try {
            while (c.moveToNext()) {
                CreditCard card = new CreditCard();
                card.id = c.getLong(0);
                card.cardName = c.getString(1);
                card.last4 = c.getString(2);
                card.billDay = c.getInt(3);
                card.active = c.getInt(4) == 1;
                BillingCycle current = getBillingCycle(card.billDay, 0);
                card.cycleTotal = getCardCycleTotal(card.id, card.last4, current.startMs, current.endMs);
                card.pendingReasonCount = getPendingReasonCountForCard(card.id, card.last4, current.startMs, current.endMs);
                list.add(card);
            }
        } finally {
            c.close();
        }
        return list;
    }

    public synchronized double getCardCycleTotal(long cardId, String last4, long startMs, long endMs) {
        SQLiteDatabase db = getReadableDatabase();
        Cursor c = db.rawQuery(
                "SELECT COALESCE(SUM(amount), 0) FROM card_spends WHERE (card_id = ? OR (card_last4 != '' AND card_last4 = ?)) AND spent_at >= ? AND spent_at < ?",
                new String[]{String.valueOf(cardId), last4 == null ? "" : last4, String.valueOf(startMs), String.valueOf(endMs)});
        try {
            if (c.moveToFirst()) return c.getDouble(0);
            return 0;
        } finally {
            c.close();
        }
    }

    public synchronized int getPendingReasonCountForCard(long cardId, String last4, long startMs, long endMs) {
        SQLiteDatabase db = getReadableDatabase();
        Cursor c = db.rawQuery(
                "SELECT COUNT(*) FROM card_spends WHERE (card_id = ? OR (card_last4 != '' AND card_last4 = ?)) AND spent_at >= ? AND spent_at < ? AND (reason IS NULL OR TRIM(reason) = '')",
                new String[]{String.valueOf(cardId), last4 == null ? "" : last4, String.valueOf(startMs), String.valueOf(endMs)});
        try {
            if (c.moveToFirst()) return c.getInt(0);
            return 0;
        } finally {
            c.close();
        }
    }

    public synchronized List<CardSpend> getCardSpendsForCycle(long cardId, String last4, long startMs, long endMs) {
        List<CardSpend> list = new ArrayList<>();
        SQLiteDatabase db = getReadableDatabase();
        Cursor c = db.rawQuery(
                "SELECT s.id, s.card_id, c.card_name, s.card_last4, s.amount, s.merchant, s.reason, s.spent_at, s.source, s.sms_snippet "
                        + "FROM card_spends s LEFT JOIN credit_cards c ON s.card_id = c.id "
                        + "WHERE (s.card_id = ? OR (s.card_last4 != '' AND s.card_last4 = ?)) "
                        + "AND s.spent_at >= ? AND s.spent_at < ? "
                        + "ORDER BY s.spent_at DESC",
                new String[]{String.valueOf(cardId), last4 == null ? "" : last4, String.valueOf(startMs), String.valueOf(endMs)});
        try {
            while (c.moveToNext()) {
                CardSpend s = new CardSpend();
                s.id = c.getLong(0);
                s.cardId = c.getLong(1);
                s.cardName = c.getString(2);
                s.cardLast4 = c.getString(3);
                s.amount = c.getDouble(4);
                s.merchant = c.getString(5);
                s.reason = c.getString(6);
                s.spentAt = c.getLong(7);
                s.source = c.getString(8);
                s.smsSnippet = c.getString(9);
                list.add(s);
            }
        } finally {
            c.close();
        }
        return list;
    }

    public synchronized long recordCardSpend(long cardId, String last4, double amount, String merchant,
                                            String reason, long spentAt, String source, String smsHash, String snippet) {
        if (smsHash != null && !smsHash.isEmpty()) {
            SQLiteDatabase rdb = getReadableDatabase();
            Cursor c = rdb.rawQuery("SELECT id FROM card_spends WHERE sms_hash = ? LIMIT 1", new String[]{smsHash});
            try {
                if (c.moveToFirst()) return -1L;
            } finally {
                c.close();
            }
            // Also prevent double-counting companion confirmation SMS (e.g. Axis BillPay + XX5113 within +/-5 mins)
            long winStart = spentAt - 300000L;
            long winEnd = spentAt + 300000L;
            Cursor dc = rdb.rawQuery(
                    "SELECT id FROM card_spends WHERE source = 'AUTO_SMS' AND ABS(amount - ?) < 0.01 AND spent_at >= ? AND spent_at <= ? AND (card_id = ? OR (card_last4 != '' AND card_last4 = ?)) LIMIT 1",
                    new String[]{String.valueOf(amount), String.valueOf(winStart), String.valueOf(winEnd),
                            String.valueOf(cardId), last4 == null ? "" : last4});
            try {
                if (dc.moveToFirst()) return -1L;
            } finally {
                dc.close();
            }
        }
        SQLiteDatabase db = getWritableDatabase();
        ContentValues cv = new ContentValues();
        cv.put("card_id", cardId);
        cv.put("card_last4", last4 == null ? "" : last4);
        cv.put("amount", amount);
        cv.put("merchant", merchant == null ? "" : merchant);
        cv.put("reason", reason == null ? "" : reason.trim());
        cv.put("spent_at", spentAt);
        cv.put("source", source);
        cv.put("sms_hash", smsHash == null ? "" : smsHash);
        cv.put("sms_snippet", snippet == null ? "" : snippet);
        cv.put("created_at", System.currentTimeMillis());
        return db.insert("card_spends", null, cv);
    }

    public synchronized void updateSpendReason(long spendId, String reason) {
        SQLiteDatabase db = getWritableDatabase();
        ContentValues cv = new ContentValues();
        cv.put("reason", reason == null ? "" : reason.trim());
        db.update("card_spends", cv, "id = ?", new String[]{String.valueOf(spendId)});
    }

    public synchronized void updateCardSpend(long spendId, double amount, String merchant, String reason, long spentAt) {
        SQLiteDatabase db = getWritableDatabase();
        ContentValues cv = new ContentValues();
        cv.put("amount", amount);
        cv.put("merchant", merchant == null ? "" : merchant.trim());
        cv.put("reason", reason == null ? "" : reason.trim());
        cv.put("spent_at", spentAt);
        db.update("card_spends", cv, "id = ?", new String[]{String.valueOf(spendId)});
    }

    public synchronized int getPendingReasonCount() {
        SQLiteDatabase db = getReadableDatabase();
        Cursor c = db.rawQuery("SELECT COUNT(*) FROM card_spends WHERE reason IS NULL OR TRIM(reason) = ''", null);
        try {
            if (c.moveToFirst()) return c.getInt(0);
            return 0;
        } finally {
            c.close();
        }
    }
}
