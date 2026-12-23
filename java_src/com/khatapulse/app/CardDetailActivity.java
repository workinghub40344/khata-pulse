package com.khatapulse.app;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.DatePickerDialog;
import android.graphics.Color;
import android.os.Bundle;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.DatePicker;
import android.widget.EditText;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.khatapulse.app.pulse.PulseDatabase;
import com.khatapulse.app.pulse.PulseSecurityGate;
import com.khatapulse.app.pulse.PulseTheme;
import com.khatapulse.app.pulse.PulseUiUtils;
import com.khatapulse.app.pulse.SmsSyncHelper;
import com.khatapulse.app.ui.UiInsetsHelper;

import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;

/**
 * Per-card screen with 5 billing cycles, full edit (Date/Amount/Merchant/Reason)
 * protected by Fingerprint/PIN, and multi-select bulk delete.
 */
public class CardDetailActivity extends Activity {
    public static final String EXTRA_CARD_ID = "extra_card_id";

    private PulseDatabase db;
    private long cardId;
    private PulseDatabase.CreditCard card;
    private int selectedCycleOffset = 0;

    private boolean selectMode = false;
    private final Set<Long> selectedIds = new HashSet<>();

    private LinearLayout cycleTabsRow;
    private LinearLayout listContainer;
    private LinearLayout bottomBar;
    private TextView tvCycleTotal;
    private TextView tvPendingCount;
    private TextView tvBillDayInfo;
    private TextView btnManual;
    private TextView btnDeleteAction;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        PulseTheme.applyWindowColors(this);
        PulseTheme.ThemeColors t = PulseTheme.current(this);

        db = PulseDatabase.getInstance(this);
        cardId = getIntent().getLongExtra(EXTRA_CARD_ID, -1L);
        card = db.getCreditCardById(cardId);
        if (card == null) {
            finish();
            return;
        }

        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(Color.parseColor(t.pageBg));

        LinearLayout header = PulseUiUtils.buildHeader(
                this,
                card.cardName + " (XX" + card.last4 + ")",
                "Sync SMS",
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        syncSmsNow();
                    }
                });
        root.addView(header);

        // Hero Card
        LinearLayout hero = new LinearLayout(this);
        hero.setOrientation(LinearLayout.VERTICAL);
        hero.setBackground(PulseUiUtils.roundedBg(this, t.heroBg, 16));
        hero.setPadding(PulseUiUtils.dp(this, 16), PulseUiUtils.dp(this, 14),
                PulseUiUtils.dp(this, 16), PulseUiUtils.dp(this, 14));
        LinearLayout.LayoutParams heroLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        heroLp.setMargins(PulseUiUtils.dp(this, 14), PulseUiUtils.dp(this, 4),
                PulseUiUtils.dp(this, 14), PulseUiUtils.dp(this, 8));
        hero.setLayoutParams(heroLp);

        LinearLayout statsRow = new LinearLayout(this);
        statsRow.setOrientation(LinearLayout.HORIZONTAL);

        LinearLayout left = new LinearLayout(this);
        left.setOrientation(LinearLayout.VERTICAL);
        left.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        left.addView(PulseUiUtils.label(this, "CYCLE BILL TOTAL", 10, "#94a3b8", true));
        tvCycleTotal = PulseUiUtils.label(this, "₹0", 24, "#fb7185", true);
        left.addView(tvCycleTotal);

        LinearLayout right = new LinearLayout(this);
        right.setOrientation(LinearLayout.VERTICAL);
        right.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        right.addView(PulseUiUtils.label(this, "PENDING REASONS", 10, "#94a3b8", true));
        tvPendingCount = PulseUiUtils.label(this, "0", 24, "#fbbf24", true);
        right.addView(tvPendingCount);

        statsRow.addView(left);
        statsRow.addView(right);
        hero.addView(statsRow);

        tvBillDayInfo = PulseUiUtils.label(this, "", 12, "#93c5fd", true);
        tvBillDayInfo.setPadding(0, PulseUiUtils.dp(this, 8), 0, 0);
        tvBillDayInfo.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showEditBillDayDialog();
            }
        });
        hero.addView(tvBillDayInfo);
        root.addView(hero);

        // 5-Month Billing Cycle Selector
        HorizontalScrollView cycleScroll = new HorizontalScrollView(this);
        cycleScroll.setHorizontalScrollBarEnabled(false);
        cycleScroll.setPadding(PulseUiUtils.dp(this, 14), 0, PulseUiUtils.dp(this, 14), PulseUiUtils.dp(this, 8));
        cycleTabsRow = new LinearLayout(this);
        cycleTabsRow.setOrientation(LinearLayout.HORIZONTAL);
        cycleScroll.addView(cycleTabsRow);
        root.addView(cycleScroll);

        ScrollView scroll = new ScrollView(this);
        scroll.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        listContainer = new LinearLayout(this);
        listContainer.setOrientation(LinearLayout.VERTICAL);
        listContainer.setPadding(PulseUiUtils.dp(this, 14), 0,
                PulseUiUtils.dp(this, 14), PulseUiUtils.dp(this, 14));
        scroll.addView(listContainer);
        root.addView(scroll);

        // Bottom Bar
        bottomBar = new LinearLayout(this);
        bottomBar.setOrientation(LinearLayout.HORIZONTAL);
        bottomBar.setBackgroundColor(Color.parseColor(t.cardBg));
        bottomBar.setPadding(PulseUiUtils.dp(this, 14), PulseUiUtils.dp(this, 10),
                PulseUiUtils.dp(this, 14), PulseUiUtils.dp(this, 10));

        btnManual = PulseUiUtils.label(this, "+ Manual Spend", 14, "#ffffff", true);
        btnManual.setGravity(Gravity.CENTER);
        btnManual.setBackground(PulseUiUtils.roundedBg(this, t.primary, 24));
        LinearLayout.LayoutParams mLp = new LinearLayout.LayoutParams(0, PulseUiUtils.dp(this, 48), 1f);
        mLp.rightMargin = PulseUiUtils.dp(this, 6);
        btnManual.setLayoutParams(mLp);

        btnDeleteAction = PulseUiUtils.label(this, "Delete Card", 14, "#dc2626", true);
        btnDeleteAction.setGravity(Gravity.CENTER);
        btnDeleteAction.setBackground(PulseUiUtils.roundedStrokeBg(this, "#fef2f2", "#fecaca", 24));
        LinearLayout.LayoutParams dLp = new LinearLayout.LayoutParams(0, PulseUiUtils.dp(this, 48), 1f);
        dLp.leftMargin = PulseUiUtils.dp(this, 6);
        btnDeleteAction.setLayoutParams(dLp);

        bottomBar.addView(btnManual);
        bottomBar.addView(btnDeleteAction);
        root.addView(bottomBar);

        setContentView(root);
        UiInsetsHelper.applyEdgeToEdgeInsets(this, header, bottomBar);
        refreshUi();
    }

    private void syncSmsNow() {
        new Thread(new Runnable() {
            @Override
            public void run() {
                final SmsSyncHelper.SyncResult res = SmsSyncHelper.syncInbox(CardDetailActivity.this);
                runOnUiThread(new Runnable() {
                    @Override
                    public void run() {
                        refreshUi();
                        Toast.makeText(CardDetailActivity.this,
                                "Synced: " + res.cardMatched + " Card spends",
                                Toast.LENGTH_SHORT).show();
                    }
                });
            }
        }).start();
    }

    private void updateBottomBar() {
        PulseTheme.ThemeColors t = PulseTheme.current(this);
        if (selectMode) {
            btnManual.setText("Cancel Select");
            btnManual.setBackground(PulseUiUtils.roundedStrokeBg(this, t.inputBg, t.cardStroke, 24));
            btnManual.setTextColor(Color.parseColor(t.textPrimary));
            btnManual.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    selectMode = false;
                    selectedIds.clear();
                    refreshUi();
                }
            });

            btnDeleteAction.setText("Delete (" + selectedIds.size() + ")");
            btnDeleteAction.setBackground(PulseUiUtils.roundedBg(this, "#dc2626", 24));
            btnDeleteAction.setTextColor(Color.WHITE);
            btnDeleteAction.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (selectedIds.isEmpty()) {
                        Toast.makeText(CardDetailActivity.this, "Pehle spends select karein", Toast.LENGTH_SHORT).show();
                        return;
                    }
                    final List<Long> toDelete = new ArrayList<>(selectedIds);
                    PulseSecurityGate.confirmDelete(CardDetailActivity.this, toDelete.size() + " spends", new Runnable() {
                        @Override
                        public void run() {
                            db.deleteCardSpends(toDelete);
                            selectMode = false;
                            selectedIds.clear();
                            refreshUi();
                            Toast.makeText(CardDetailActivity.this, "Deleted " + toDelete.size() + " spends", Toast.LENGTH_SHORT).show();
                        }
                    });
                }
            });
        } else {
            btnManual.setText("+ Manual Spend");
            btnManual.setBackground(PulseUiUtils.roundedBg(this, t.primary, 24));
            btnManual.setTextColor(Color.WHITE);
            btnManual.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    showSpendFormDialog(null);
                }
            });

            btnDeleteAction.setText("Delete Card");
            btnDeleteAction.setBackground(PulseUiUtils.roundedStrokeBg(this, t.cardBg, t.negative, 24));
            btnDeleteAction.setTextColor(Color.parseColor(t.negative));
            btnDeleteAction.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    PulseSecurityGate.confirmDelete(CardDetailActivity.this, card.cardName, new Runnable() {
                        @Override
                        public void run() {
                            db.deleteCreditCard(card.id, card.last4);
                            Toast.makeText(CardDetailActivity.this, "Card deleted", Toast.LENGTH_SHORT).show();
                            finish();
                        }
                    });
                }
            });
        }
    }

    private void refreshUi() {
        PulseTheme.ThemeColors t = PulseTheme.current(this);
        card = db.getCreditCardById(cardId);
        if (card == null) {
            finish();
            return;
        }
        tvBillDayInfo.setText("Bill Generation Day: " + card.billDay + "th  (Tap to Change)");
        updateBottomBar();

        cycleTabsRow.removeAllViews();
        for (int i = 0; i < 5; i++) {
            final int offset = i;
            PulseDatabase.BillingCycle bc = PulseDatabase.getBillingCycle(card.billDay, i);
            boolean active = (i == selectedCycleOffset);
            TextView pill = PulseUiUtils.label(
                    this,
                    (i == 0 ? "Current: " : "") + bc.label,
                    12,
                    active ? "#ffffff" : t.textPrimary,
                    active);
            pill.setGravity(Gravity.CENTER);
            pill.setBackground(active
                    ? PulseUiUtils.roundedBg(this, t.primary, 20)
                    : PulseUiUtils.roundedStrokeBg(this, t.cardBg, t.cardStroke, 20));
            pill.setPadding(PulseUiUtils.dp(this, 16), 0, PulseUiUtils.dp(this, 16), 0);
            LinearLayout.LayoutParams pLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, PulseUiUtils.dp(this, 42));
            pLp.rightMargin = PulseUiUtils.dp(this, 8);
            pill.setLayoutParams(pLp);
            pill.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    selectedCycleOffset = offset;
                    selectedIds.clear();
                    refreshUi();
                }
            });
            cycleTabsRow.addView(pill);
        }

        PulseDatabase.BillingCycle selCycle = PulseDatabase.getBillingCycle(card.billDay, selectedCycleOffset);
        double total = db.getCardCycleTotal(card.id, card.last4, selCycle.startMs, selCycle.endMs);
        int pending = db.getPendingReasonCountForCard(card.id, card.last4, selCycle.startMs, selCycle.endMs);
        tvCycleTotal.setText(PulseUiUtils.formatRupees(total));
        tvPendingCount.setText(String.valueOf(pending));

        listContainer.removeAllViews();
        final List<PulseDatabase.CardSpend> spends = db.getCardSpendsForCycle(
                card.id, card.last4, selCycle.startMs, selCycle.endMs);

        // Section Header + Select / Select All Toggle
        LinearLayout secRow = new LinearLayout(this);
        secRow.setOrientation(LinearLayout.HORIZONTAL);
        secRow.setGravity(Gravity.CENTER_VERTICAL);
        secRow.setPadding(PulseUiUtils.dp(this, 4), 0, 0, PulseUiUtils.dp(this, 8));

        TextView secTitle = PulseUiUtils.label(
                this,
                "SPENDS (" + selCycle.label + ") • " + spends.size(),
                11, t.textMuted, true);
        secTitle.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        secRow.addView(secTitle);

        if (!spends.isEmpty()) {
            TextView btnSelect = PulseUiUtils.label(
                    this,
                    selectMode ? (selectedIds.size() == spends.size() ? "Unselect All" : "Select All") : "Select",
                    12, t.primary, true);
            btnSelect.setBackground(PulseUiUtils.roundedStrokeBg(this, t.primarySoftBg, t.primarySoftStroke, 14));
            btnSelect.setPadding(PulseUiUtils.dp(this, 12), PulseUiUtils.dp(this, 6),
                    PulseUiUtils.dp(this, 12), PulseUiUtils.dp(this, 6));
            btnSelect.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (!selectMode) {
                        selectMode = true;
                    } else if (selectedIds.size() == spends.size()) {
                        selectedIds.clear();
                    } else {
                        for (PulseDatabase.CardSpend sp : spends) selectedIds.add(sp.id);
                    }
                    refreshUi();
                }
            });
            secRow.addView(btnSelect);
        }
        listContainer.addView(secRow);

        if (spends.isEmpty()) {
            TextView empty = PulseUiUtils.label(this,
                    "Is billing cycle (" + selCycle.label + ") me koi spend nahi mila.",
                    14, t.textMuted, false);
            empty.setPadding(PulseUiUtils.dp(this, 8), PulseUiUtils.dp(this, 20),
                    PulseUiUtils.dp(this, 8), PulseUiUtils.dp(this, 20));
            listContainer.addView(empty);
            return;
        }

        for (final PulseDatabase.CardSpend s : spends) {
            final boolean isSelected = selectedIds.contains(s.id);
            LinearLayout row = new LinearLayout(this);
            row.setOrientation(LinearLayout.VERTICAL);
            row.setBackground(PulseUiUtils.roundedStrokeBg(
                    this,
                    isSelected ? t.primarySoftBg : t.cardBg,
                    isSelected ? t.primary : t.cardStroke,
                    12));
            row.setPadding(PulseUiUtils.dp(this, 14), PulseUiUtils.dp(this, 12),
                    PulseUiUtils.dp(this, 14), PulseUiUtils.dp(this, 12));
            LinearLayout.LayoutParams rLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            rLp.bottomMargin = PulseUiUtils.dp(this, 8);
            row.setLayoutParams(rLp);

            LinearLayout top = new LinearLayout(this);
            top.setOrientation(LinearLayout.HORIZONTAL);
            String title = (s.merchant != null && !s.merchant.isEmpty()) ? s.merchant : card.cardName;
            if (selectMode) {
                title = (isSelected ? "☑  " : "☐  ") + title;
            }
            TextView tvTitle = PulseUiUtils.label(this, title, 15, t.textPrimary, true);
            tvTitle.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            TextView tvAmt = PulseUiUtils.label(this, PulseUiUtils.formatRupees(s.amount), 15, t.negative, true);
            top.addView(tvTitle);
            top.addView(tvAmt);
            row.addView(top);

            boolean missingReason = (s.reason == null || s.reason.trim().isEmpty());
            TextView tvReason = PulseUiUtils.label(
                    this,
                    missingReason ? "Reason Pending — Tap to Edit" : "Reason: " + s.reason,
                    13,
                    missingReason ? t.warning : t.positive,
                    missingReason);
            tvReason.setPadding(0, PulseUiUtils.dp(this, 4), 0, 0);
            row.addView(tvReason);

            row.addView(PulseUiUtils.label(
                    this,
                    PulseUiUtils.formatDate(s.spentAt) + " • " + s.source + (selectMode ? "" : "  •  Tap to Edit"),
                    11, t.textMuted, false));

            row.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (selectMode) {
                        if (selectedIds.contains(s.id)) selectedIds.remove(s.id);
                        else selectedIds.add(s.id);
                        refreshUi();
                    } else {
                        showSpendFormDialog(s);
                    }
                }
            });
            row.setOnLongClickListener(new View.OnLongClickListener() {
                @Override
                public boolean onLongClick(View v) {
                    selectMode = true;
                    selectedIds.add(s.id);
                    refreshUi();
                    return true;
                }
            });
            listContainer.addView(row);
        }
    }

    private void showEditBillDayDialog() {
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        final EditText etDay = PulseUiUtils.styledInput(this, "Bill Generation Day (1-28)", InputType.TYPE_CLASS_NUMBER);
        etDay.setText(String.valueOf(card.billDay));
        box.addView(etDay);

        final AlertDialog[] holder = new AlertDialog[1];
        holder[0] = PulseUiUtils.showCardDialog(
                this,
                "Update Bill Generation Day",
                "Har mahine kis taarik ko bill generate hota hai? (e.g. 21)",
                box,
                "Save",
                PulseTheme.current(this).primary,
                true,
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        int d = card.billDay;
                        try { d = Integer.parseInt(etDay.getText().toString().trim()); } catch (Exception ignored) {}
                        if (d < 1 || d > 28) {
                            Toast.makeText(CardDetailActivity.this, "1 se 28 ke beech day dalein", Toast.LENGTH_SHORT).show();
                            return;
                        }
                        db.updateCreditCardBillDay(card.id, d);
                        if (holder[0] != null) holder[0].dismiss();
                        refreshUi();
                    }
                });
    }

    /**
     * Unified Add/Edit Spend popup:
     * - When existingSpend == null -> adds manual spend
     * - When existingSpend != null -> edits Date, Amount, Merchant, Reason (requires Fingerprint/PIN!)
     */
    private void showSpendFormDialog(final PulseDatabase.CardSpend existingSpend) {
        final PulseTheme.ThemeColors t = PulseTheme.current(this);
        final boolean isEdit = (existingSpend != null);

        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);

        final Calendar cal = Calendar.getInstance();
        if (isEdit) {
            cal.setTimeInMillis(existingSpend.spentAt);
        }
        final SimpleDateFormat dateFmt = new SimpleDateFormat("dd MMM yyyy", Locale.US);

        final TextView tvDatePicker = PulseUiUtils.label(
                this,
                "Date: " + dateFmt.format(new Date(cal.getTimeInMillis())) + "   (Tap to Change)",
                14, t.primary, true);
        tvDatePicker.setBackground(PulseUiUtils.roundedStrokeBg(this, t.primarySoftBg, t.primarySoftStroke, 10));
        tvDatePicker.setPadding(PulseUiUtils.dp(this, 14), PulseUiUtils.dp(this, 12),
                PulseUiUtils.dp(this, 14), PulseUiUtils.dp(this, 12));
        LinearLayout.LayoutParams dLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        dLp.bottomMargin = PulseUiUtils.dp(this, 10);
        tvDatePicker.setLayoutParams(dLp);
        tvDatePicker.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                new DatePickerDialog(
                        CardDetailActivity.this,
                        new DatePickerDialog.OnDateSetListener() {
                            @Override
                            public void onDateSet(DatePicker view, int year, int month, int dayOfMonth) {
                                cal.set(Calendar.YEAR, year);
                                cal.set(Calendar.MONTH, month);
                                cal.set(Calendar.DAY_OF_MONTH, dayOfMonth);
                                tvDatePicker.setText("Date: " + dateFmt.format(cal.getTime()) + "   (Tap to Change)");
                            }
                        },
                        cal.get(Calendar.YEAR),
                        cal.get(Calendar.MONTH),
                        cal.get(Calendar.DAY_OF_MONTH)
                ).show();
            }
        });

        final EditText etAmt = PulseUiUtils.styledInput(
                this, "Amount (₹)",
                InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL);
        if (isEdit) {
            etAmt.setText(String.valueOf(existingSpend.amount));
        }

        final EditText etMerchant = PulseUiUtils.styledInput(
                this, "Card / Merchant Name",
                InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_CAP_WORDS);
        if (isEdit) {
            etMerchant.setText((existingSpend.merchant != null && !existingSpend.merchant.isEmpty())
                    ? existingSpend.merchant : card.cardName);
        } else {
            etMerchant.setText(card.cardName);
        }

        final EditText etReason = PulseUiUtils.styledInput(
                this, "Reason (e.g. Grocery, Petrol)",
                InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_CAP_SENTENCES);
        if (isEdit && existingSpend.reason != null) {
            etReason.setText(existingSpend.reason);
        }

        box.addView(tvDatePicker);
        box.addView(etAmt);
        box.addView(etMerchant);
        box.addView(etReason);

        final String[] tags = {"Food", "Petrol", "Shopping", "Bills"};
        LinearLayout tagRow = new LinearLayout(this);
        tagRow.setOrientation(LinearLayout.HORIZONTAL);
        tagRow.setPadding(0, 0, 0, PulseUiUtils.dp(this, 6));
        for (final String tag : tags) {
            TextView chip = PulseUiUtils.label(this, tag, 12, t.primary, true);
            chip.setBackground(PulseUiUtils.roundedStrokeBg(this, t.primarySoftBg, t.primarySoftStroke, 16));
            chip.setPadding(PulseUiUtils.dp(this, 10), PulseUiUtils.dp(this, 6),
                    PulseUiUtils.dp(this, 10), PulseUiUtils.dp(this, 6));
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            clp.rightMargin = PulseUiUtils.dp(this, 6);
            chip.setLayoutParams(clp);
            chip.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    etReason.setText(tag);
                }
            });
            tagRow.addView(chip);
        }
        box.addView(tagRow);

        final AlertDialog[] holder = new AlertDialog[1];
        holder[0] = PulseUiUtils.showCardDialog(
                this,
                isEdit ? "Edit Card Spend" : "Add Manual Spend",
                isEdit ? (card.cardName + " • Fingerprint/PIN verify hoga") : (card.cardName + " (XX" + card.last4 + ")"),
                box,
                isEdit ? "Verify & Save" : "Save Spend",
                t.primary,
                true,
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        double amt = 0;
                        try { amt = Double.parseDouble(etAmt.getText().toString().trim()); } catch (Exception ignored) {}
                        if (amt <= 0) {
                            Toast.makeText(CardDetailActivity.this, "Valid amount dalein", Toast.LENGTH_SHORT).show();
                            return;
                        }
                        final double finalAmt = amt;
                        String m = etMerchant.getText().toString().trim();
                        final String finalMerchant = m.isEmpty() ? card.cardName : m;
                        final String finalReason = etReason.getText().toString().trim();
                        final long spentAt = cal.getTimeInMillis();

                        if (isEdit) {
                            if (holder[0] != null) holder[0].dismiss();
                            PulseSecurityGate.verifyIdentity(
                                    CardDetailActivity.this,
                                    "Verify to Save Edit",
                                    "Spend edit save karne ke liye Fingerprint ya PIN verify karein",
                                    t.primary,
                                    new Runnable() {
                                        @Override
                                        public void run() {
                                            db.updateCardSpend(existingSpend.id, finalAmt, finalMerchant, finalReason, spentAt);
                                            selectCycleForTimestamp(spentAt);
                                            refreshUi();
                                            Toast.makeText(CardDetailActivity.this, "Spend updated", Toast.LENGTH_SHORT).show();
                                        }
                                    });
                        } else {
                            db.recordCardSpend(card.id, card.last4, finalAmt, finalMerchant, finalReason, spentAt, "MANUAL", "", "");
                            if (holder[0] != null) holder[0].dismiss();
                            selectCycleForTimestamp(spentAt);
                            refreshUi();
                        }
                    }
                });
    }

    private void selectCycleForTimestamp(long ts) {
        for (int i = 0; i < 5; i++) {
            PulseDatabase.BillingCycle bc = PulseDatabase.getBillingCycle(card.billDay, i);
            if (ts >= bc.startMs && ts < bc.endMs) {
                selectedCycleOffset = i;
                break;
            }
        }
    }
}
