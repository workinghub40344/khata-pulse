package com.khatapulse.app;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.graphics.Color;
import android.os.Bundle;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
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

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * EMI Tracker main screen: theme-aware, 2-button switch (Registered Loans | Recent EMI),
 * overall paid stats, and multi-select bulk delete.
 */
public class EmiTrackerActivity extends Activity {
    private PulseDatabase db;
    private LinearLayout listContainer;
    private TextView tvTotalPaidAll;
    private TextView tvTotalEmisAll;
    private TextView tabLoans;
    private TextView tabRecent;
    private TextView btnBottomAction;
    private TextView btnBottomCancel;
    private boolean showRecentTab = false;
    private boolean selectMode = false;
    private final Set<Long> selectedIds = new HashSet<>();

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        PulseTheme.applyWindowColors(this);
        PulseTheme.ThemeColors t = PulseTheme.current(this);
        db = PulseDatabase.getInstance(this);

        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(Color.parseColor(t.pageBg));

        LinearLayout header = PulseUiUtils.buildHeader(this, "EMI Tracker", "Sync SMS", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                syncSmsNow();
            }
        });
        root.addView(header);

        LinearLayout hero = new LinearLayout(this);
        hero.setOrientation(LinearLayout.HORIZONTAL);
        hero.setBackground(PulseUiUtils.roundedBg(this, t.heroBg, 16));
        hero.setPadding(PulseUiUtils.dp(this, 16), PulseUiUtils.dp(this, 14),
                PulseUiUtils.dp(this, 16), PulseUiUtils.dp(this, 14));
        LinearLayout.LayoutParams heroLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        heroLp.setMargins(PulseUiUtils.dp(this, 14), PulseUiUtils.dp(this, 4),
                PulseUiUtils.dp(this, 14), PulseUiUtils.dp(this, 10));
        hero.setLayoutParams(heroLp);

        LinearLayout leftTile = new LinearLayout(this);
        leftTile.setOrientation(LinearLayout.VERTICAL);
        leftTile.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        leftTile.addView(PulseUiUtils.label(this, "TOTAL EMI PAID", 10, "#94a3b8", true));
        tvTotalPaidAll = PulseUiUtils.label(this, "₹0", 22, "#34d399", true);
        leftTile.addView(tvTotalPaidAll);

        LinearLayout rightTile = new LinearLayout(this);
        rightTile.setOrientation(LinearLayout.VERTICAL);
        rightTile.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        rightTile.addView(PulseUiUtils.label(this, "INSTALLMENTS PAID", 10, "#94a3b8", true));
        tvTotalEmisAll = PulseUiUtils.label(this, "0 EMIs", 22, "#ffffff", true);
        rightTile.addView(tvTotalEmisAll);

        hero.addView(leftTile);
        hero.addView(rightTile);
        root.addView(hero);

        // 2-Button Switch: Registered Loans | Recent EMI
        LinearLayout switchRow = new LinearLayout(this);
        switchRow.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout.LayoutParams swLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        swLp.setMargins(PulseUiUtils.dp(this, 14), 0, PulseUiUtils.dp(this, 14), PulseUiUtils.dp(this, 10));
        switchRow.setLayoutParams(swLp);

        tabLoans = PulseUiUtils.label(this, "Registered Loans", 13, "#ffffff", true);
        tabLoans.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams t1Lp = new LinearLayout.LayoutParams(0, PulseUiUtils.dp(this, 44), 1f);
        t1Lp.rightMargin = PulseUiUtils.dp(this, 5);
        tabLoans.setLayoutParams(t1Lp);
        tabLoans.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showRecentTab = false;
                selectMode = false;
                selectedIds.clear();
                refreshUi();
            }
        });

        tabRecent = PulseUiUtils.label(this, "Recent EMI", 13, t.textPrimary, true);
        tabRecent.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams t2Lp = new LinearLayout.LayoutParams(0, PulseUiUtils.dp(this, 44), 1f);
        t2Lp.leftMargin = PulseUiUtils.dp(this, 5);
        tabRecent.setLayoutParams(t2Lp);
        tabRecent.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showRecentTab = true;
                selectMode = false;
                selectedIds.clear();
                refreshUi();
            }
        });

        switchRow.addView(tabLoans);
        switchRow.addView(tabRecent);
        root.addView(switchRow);

        ScrollView scroll = new ScrollView(this);
        scroll.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        listContainer = new LinearLayout(this);
        listContainer.setOrientation(LinearLayout.VERTICAL);
        listContainer.setPadding(PulseUiUtils.dp(this, 14), 0,
                PulseUiUtils.dp(this, 14), PulseUiUtils.dp(this, 14));
        scroll.addView(listContainer);
        root.addView(scroll);

        LinearLayout bottomBar = new LinearLayout(this);
        bottomBar.setOrientation(LinearLayout.HORIZONTAL);
        bottomBar.setBackgroundColor(Color.parseColor(t.cardBg));
        bottomBar.setPadding(PulseUiUtils.dp(this, 14), PulseUiUtils.dp(this, 10),
                PulseUiUtils.dp(this, 14), PulseUiUtils.dp(this, 10));

        btnBottomCancel = PulseUiUtils.label(this, "Cancel", 14, t.textPrimary, true);
        btnBottomCancel.setGravity(Gravity.CENTER);
        btnBottomCancel.setBackground(PulseUiUtils.roundedStrokeBg(this, t.inputBg, t.cardStroke, 24));
        LinearLayout.LayoutParams cLp = new LinearLayout.LayoutParams(0, PulseUiUtils.dp(this, 48), 1f);
        cLp.rightMargin = PulseUiUtils.dp(this, 6);
        btnBottomCancel.setLayoutParams(cLp);
        btnBottomCancel.setVisibility(View.GONE);

        btnBottomAction = PulseUiUtils.label(this, "+ Add Loan Number", 15, "#ffffff", true);
        btnBottomAction.setGravity(Gravity.CENTER);
        btnBottomAction.setBackground(PulseUiUtils.roundedBg(this, t.primary, 24));
        btnBottomAction.setLayoutParams(new LinearLayout.LayoutParams(0, PulseUiUtils.dp(this, 48), 1f));

        bottomBar.addView(btnBottomCancel);
        bottomBar.addView(btnBottomAction);
        root.addView(bottomBar);

        setContentView(root);
        UiInsetsHelper.applyEdgeToEdgeInsets(this, header, bottomBar);
    }

    @Override
    protected void onResume() {
        super.onResume();
        refreshUi();
    }

    private void syncSmsNow() {
        new Thread(new Runnable() {
            @Override
            public void run() {
                final SmsSyncHelper.SyncResult res = SmsSyncHelper.syncInbox(EmiTrackerActivity.this);
                runOnUiThread(new Runnable() {
                    @Override
                    public void run() {
                        refreshUi();
                        Toast.makeText(EmiTrackerActivity.this,
                                "Synced: " + res.emiMatched + " EMI, " + res.cardMatched + " Card",
                                Toast.LENGTH_SHORT).show();
                    }
                });
            }
        }).start();
    }

    private void updateTabStyles() {
        PulseTheme.ThemeColors t = PulseTheme.current(this);
        tabLoans.setBackground(!showRecentTab
                ? PulseUiUtils.roundedBg(this, t.primary, 22)
                : PulseUiUtils.roundedStrokeBg(this, t.cardBg, t.cardStroke, 22));
        tabLoans.setTextColor(Color.parseColor(!showRecentTab ? "#ffffff" : t.textPrimary));

        tabRecent.setBackground(showRecentTab
                ? PulseUiUtils.roundedBg(this, t.primary, 22)
                : PulseUiUtils.roundedStrokeBg(this, t.cardBg, t.cardStroke, 22));
        tabRecent.setTextColor(Color.parseColor(showRecentTab ? "#ffffff" : t.textPrimary));
    }

    private void refreshUi() {
        PulseTheme.ThemeColors t = PulseTheme.current(this);
        updateTabStyles();
        listContainer.removeAllViews();
        final List<PulseDatabase.EmiLoan> loans = db.getAllEmiLoans();

        double totalPaid = 0;
        int totalCount = 0;
        for (PulseDatabase.EmiLoan l : loans) {
            totalPaid += l.totalPaidAmount;
            totalCount += l.totalPaidCount;
        }
        tvTotalPaidAll.setText(PulseUiUtils.formatRupees(totalPaid));
        tvTotalEmisAll.setText(totalCount + (totalCount == 1 ? " EMI" : " EMIs"));

        if (selectMode && !showRecentTab) {
            btnBottomCancel.setVisibility(View.VISIBLE);
            btnBottomCancel.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    selectMode = false;
                    selectedIds.clear();
                    refreshUi();
                }
            });
            btnBottomAction.setText("Delete Loans (" + selectedIds.size() + ")");
            btnBottomAction.setBackground(PulseUiUtils.roundedBg(this, "#dc2626", 24));
            btnBottomAction.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (selectedIds.isEmpty()) {
                        Toast.makeText(EmiTrackerActivity.this, "Pehle loans select karein", Toast.LENGTH_SHORT).show();
                        return;
                    }
                    final List<Long> toDelete = new ArrayList<>(selectedIds);
                    PulseSecurityGate.confirmDelete(EmiTrackerActivity.this, toDelete.size() + " loans", new Runnable() {
                        @Override
                        public void run() {
                            db.deleteEmiLoans(toDelete);
                            selectMode = false;
                            selectedIds.clear();
                            refreshUi();
                        }
                    });
                }
            });
        } else {
            btnBottomCancel.setVisibility(View.GONE);
            btnBottomAction.setText("+ Add Loan Number");
            btnBottomAction.setBackground(PulseUiUtils.roundedBg(this, t.primary, 24));
            btnBottomAction.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    showAddLoanDialog();
                }
            });
        }

        if (!showRecentTab) {
            renderRegisteredLoans(loans);
        } else {
            renderRecentPayments();
        }
    }

    private void renderRegisteredLoans(final List<PulseDatabase.EmiLoan> loans) {
        PulseTheme.ThemeColors t = PulseTheme.current(this);
        if (loans.isEmpty()) {
            TextView empty = PulseUiUtils.label(this,
                    "Koi Loan Number add nahi hai.\nNeeche '+ Add Loan Number' dabakar loan (jaise Chetak Scooty) aur uska Loan No. dalein.",
                    14, t.textMuted, false);
            empty.setPadding(PulseUiUtils.dp(this, 12), PulseUiUtils.dp(this, 24),
                    PulseUiUtils.dp(this, 12), PulseUiUtils.dp(this, 24));
            listContainer.addView(empty);
            return;
        }

        LinearLayout secRow = new LinearLayout(this);
        secRow.setOrientation(LinearLayout.HORIZONTAL);
        secRow.setGravity(Gravity.CENTER_VERTICAL);
        secRow.setPadding(PulseUiUtils.dp(this, 4), 0, 0, PulseUiUtils.dp(this, 8));
        TextView secTitle = PulseUiUtils.label(this, "MY LOANS (TAP TO OPEN)", 11, t.textMuted, true);
        secTitle.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        secRow.addView(secTitle);

        TextView btnSel = PulseUiUtils.label(this, selectMode ? "Done" : "Select", 12, t.primary, true);
        btnSel.setBackground(PulseUiUtils.roundedStrokeBg(this, t.primarySoftBg, t.primarySoftStroke, 14));
        btnSel.setPadding(PulseUiUtils.dp(this, 12), PulseUiUtils.dp(this, 6),
                PulseUiUtils.dp(this, 12), PulseUiUtils.dp(this, 6));
        btnSel.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                selectMode = !selectMode;
                if (!selectMode) selectedIds.clear();
                refreshUi();
            }
        });
        secRow.addView(btnSel);
        listContainer.addView(secRow);

        for (final PulseDatabase.EmiLoan loan : loans) {
            final boolean isSelected = selectedIds.contains(loan.id);
            LinearLayout card = new LinearLayout(this);
            card.setOrientation(LinearLayout.VERTICAL);
            card.setBackground(PulseUiUtils.roundedStrokeBg(
                    this,
                    isSelected ? t.primarySoftBg : t.cardBg,
                    isSelected ? t.primary : t.cardStroke,
                    14));
            card.setPadding(PulseUiUtils.dp(this, 16), PulseUiUtils.dp(this, 14),
                    PulseUiUtils.dp(this, 16), PulseUiUtils.dp(this, 14));
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.bottomMargin = PulseUiUtils.dp(this, 10);
            card.setLayoutParams(lp);

            LinearLayout topRow = new LinearLayout(this);
            topRow.setOrientation(LinearLayout.HORIZONTAL);
            String titleStr = (selectMode ? (isSelected ? "☑  " : "☐  ") : "") + loan.loanName;
            TextView tvName = PulseUiUtils.label(this, titleStr, 16, t.textPrimary, true);
            tvName.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            TextView tvStatus = PulseUiUtils.label(
                    this,
                    loan.paidThisMonth ? "PAID THIS MONTH" : "PENDING",
                    11,
                    loan.paidThisMonth ? t.positive : t.warning,
                    true);
            topRow.addView(tvName);
            topRow.addView(tvStatus);
            card.addView(topRow);

            String meta = "Loan No: " + loan.loanNumber + "  •  Due: " + loan.dueDay + "th  •  EMI: "
                    + PulseUiUtils.formatRupees(loan.expectedAmount);
            TextView tvMeta = PulseUiUtils.label(this, meta, 12, t.textMuted, false);
            tvMeta.setPadding(0, PulseUiUtils.dp(this, 4), 0, 0);
            card.addView(tvMeta);

            String stats = loan.totalPaidCount + " EMIs Paid  •  Total: " + PulseUiUtils.formatRupees(loan.totalPaidAmount);
            TextView tvStats = PulseUiUtils.label(this, stats, 13, t.primary, true);
            tvStats.setPadding(0, PulseUiUtils.dp(this, 6), 0, 0);
            card.addView(tvStats);

            card.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (selectMode) {
                        if (selectedIds.contains(loan.id)) selectedIds.remove(loan.id);
                        else selectedIds.add(loan.id);
                        refreshUi();
                    } else {
                        Intent it = new Intent(EmiTrackerActivity.this, LoanDetailActivity.class);
                        it.putExtra(LoanDetailActivity.EXTRA_LOAN_ID, loan.id);
                        startActivity(it);
                    }
                }
            });
            card.setOnLongClickListener(new View.OnLongClickListener() {
                @Override
                public boolean onLongClick(View v) {
                    selectMode = true;
                    selectedIds.add(loan.id);
                    refreshUi();
                    return true;
                }
            });
            listContainer.addView(card);
        }
    }

    private void renderRecentPayments() {
        PulseTheme.ThemeColors t = PulseTheme.current(this);
        List<PulseDatabase.EmiPayment> payments = db.getRecentEmiPayments(40);
        if (payments.isEmpty()) {
            TextView empty = PulseUiUtils.label(this,
                    "Abhi koi EMI payment record nahi hai.",
                    14, t.textMuted, false);
            empty.setPadding(PulseUiUtils.dp(this, 12), PulseUiUtils.dp(this, 24),
                    PulseUiUtils.dp(this, 12), PulseUiUtils.dp(this, 24));
            listContainer.addView(empty);
            return;
        }

        for (final PulseDatabase.EmiPayment p : payments) {
            LinearLayout row = new LinearLayout(this);
            row.setOrientation(LinearLayout.VERTICAL);
            row.setBackground(PulseUiUtils.roundedStrokeBg(this, t.cardBg, t.cardStroke, 12));
            row.setPadding(PulseUiUtils.dp(this, 14), PulseUiUtils.dp(this, 12),
                    PulseUiUtils.dp(this, 14), PulseUiUtils.dp(this, 12));
            LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            rlp.bottomMargin = PulseUiUtils.dp(this, 8);
            row.setLayoutParams(rlp);

            LinearLayout top = new LinearLayout(this);
            top.setOrientation(LinearLayout.HORIZONTAL);
            TextView tvTitle = PulseUiUtils.label(this, p.loanName, 15, t.textPrimary, true);
            tvTitle.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            TextView tvAmt = PulseUiUtils.label(this, PulseUiUtils.formatRupees(p.amount), 15, t.positive, true);
            top.addView(tvTitle);
            top.addView(tvAmt);
            row.addView(top);

            if (p.reason != null && !p.reason.isEmpty()) {
                TextView tvReason = PulseUiUtils.label(this, "Reason: " + p.reason, 12, t.textPrimary, false);
                tvReason.setPadding(0, PulseUiUtils.dp(this, 3), 0, 0);
                row.addView(tvReason);
            }

            row.addView(PulseUiUtils.label(this,
                    PulseUiUtils.formatDate(p.paidAt) + "  •  " + p.source, 11, t.textMuted, false));

            row.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    Intent it = new Intent(EmiTrackerActivity.this, LoanDetailActivity.class);
                    it.putExtra(LoanDetailActivity.EXTRA_LOAN_ID, p.loanId);
                    startActivity(it);
                }
            });
            listContainer.addView(row);
        }
    }

    private void showAddLoanDialog() {
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);

        final EditText etName = PulseUiUtils.styledInput(
                this, "Loan / Category Name (e.g. Chetak Scooty)",
                InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_CAP_WORDS);
        final EditText etNumber = PulseUiUtils.styledInput(
                this, "Loan Number / Last 4 digits (e.g. 9821)",
                InputType.TYPE_CLASS_TEXT);
        final EditText etAmt = PulseUiUtils.styledInput(
                this, "Monthly EMI Amount (₹)",
                InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL);
        final EditText etDay = PulseUiUtils.styledInput(
                this, "Due Day of Month (1-31, e.g. 5)",
                InputType.TYPE_CLASS_NUMBER);

        box.addView(etName);
        box.addView(etNumber);
        box.addView(etAmt);
        box.addView(etDay);

        final AlertDialog[] holder = new AlertDialog[1];
        holder[0] = PulseUiUtils.showCardDialog(
                this,
                "Add EMI Loan",
                "Loan Number match hote hi SMS se har mahine EMI auto-save hogi.",
                box,
                "Save Loan",
                PulseTheme.current(this).primary,
                true,
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        String name = etName.getText().toString().trim();
                        String num = etNumber.getText().toString().trim();
                        if (name.isEmpty() || num.length() < 4) {
                            Toast.makeText(EmiTrackerActivity.this, "Valid Loan Name aur min 4 digit Loan No. dalein", Toast.LENGTH_SHORT).show();
                            return;
                        }
                        double amt = 0;
                        int day = 5;
                        try { amt = Double.parseDouble(etAmt.getText().toString().trim()); } catch (Exception ignored) {}
                        try { day = Integer.parseInt(etDay.getText().toString().trim()); } catch (Exception ignored) {}
                        db.addEmiLoan(name, num, amt, day);
                        if (holder[0] != null) holder[0].dismiss();
                        syncSmsNow();
                    }
                });
    }
}
