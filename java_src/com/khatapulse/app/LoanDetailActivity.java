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
 * Per-loan screen with full edit (Date/Amount/Reason) protected by Fingerprint/PIN
 * and multi-select bulk delete.
 */
public class LoanDetailActivity extends Activity {
    public static final String EXTRA_LOAN_ID = "extra_loan_id";

    private PulseDatabase db;
    private long loanId;
    private PulseDatabase.EmiLoan loan;

    private boolean selectMode = false;
    private final Set<Long> selectedIds = new HashSet<>();

    private LinearLayout listContainer;
    private TextView tvTotalPaid;
    private TextView tvPaidCount;
    private TextView btnManual;
    private TextView btnDeleteAction;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        PulseTheme.applyWindowColors(this);
        PulseTheme.ThemeColors t = PulseTheme.current(this);

        db = PulseDatabase.getInstance(this);
        loanId = getIntent().getLongExtra(EXTRA_LOAN_ID, -1L);
        loan = db.getEmiLoanById(loanId);
        if (loan == null) {
            finish();
            return;
        }

        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(Color.parseColor(t.pageBg));

        LinearLayout header = PulseUiUtils.buildHeader(this, loan.loanName, "Sync SMS", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                syncSmsNow();
            }
        });
        root.addView(header);

        // Hero Card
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

        LinearLayout left = new LinearLayout(this);
        left.setOrientation(LinearLayout.VERTICAL);
        left.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        left.addView(PulseUiUtils.label(this, "TOTAL PAID", 10, "#94a3b8", true));
        tvTotalPaid = PulseUiUtils.label(this, "₹0", 22, "#34d399", true);
        left.addView(tvTotalPaid);

        LinearLayout right = new LinearLayout(this);
        right.setOrientation(LinearLayout.VERTICAL);
        right.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        right.addView(PulseUiUtils.label(this, "INSTALLMENTS PAID", 10, "#94a3b8", true));
        tvPaidCount = PulseUiUtils.label(this, "0 EMIs", 22, "#ffffff", true);
        right.addView(tvPaidCount);

        hero.addView(left);
        hero.addView(right);
        root.addView(hero);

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
        LinearLayout bottomBar = new LinearLayout(this);
        bottomBar.setOrientation(LinearLayout.HORIZONTAL);
        bottomBar.setBackgroundColor(Color.parseColor(t.cardBg));
        bottomBar.setPadding(PulseUiUtils.dp(this, 14), PulseUiUtils.dp(this, 10),
                PulseUiUtils.dp(this, 14), PulseUiUtils.dp(this, 10));

        btnManual = PulseUiUtils.label(this, "+ Mark EMI Paid", 14, "#ffffff", true);
        btnManual.setGravity(Gravity.CENTER);
        btnManual.setBackground(PulseUiUtils.roundedBg(this, t.primary, 24));
        LinearLayout.LayoutParams mLp = new LinearLayout.LayoutParams(0, PulseUiUtils.dp(this, 48), 1f);
        mLp.rightMargin = PulseUiUtils.dp(this, 6);
        btnManual.setLayoutParams(mLp);

        btnDeleteAction = PulseUiUtils.label(this, "Delete Loan", 14, t.negative, true);
        btnDeleteAction.setGravity(Gravity.CENTER);
        btnDeleteAction.setBackground(PulseUiUtils.roundedStrokeBg(this, t.cardBg, t.negative, 24));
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
                final SmsSyncHelper.SyncResult res = SmsSyncHelper.syncInbox(LoanDetailActivity.this);
                runOnUiThread(new Runnable() {
                    @Override
                    public void run() {
                        refreshUi();
                        Toast.makeText(LoanDetailActivity.this,
                                "Synced: " + res.emiMatched + " EMI",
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
                        Toast.makeText(LoanDetailActivity.this, "Pehle EMIs select karein", Toast.LENGTH_SHORT).show();
                        return;
                    }
                    final List<Long> toDelete = new ArrayList<>(selectedIds);
                    PulseSecurityGate.confirmDelete(LoanDetailActivity.this, toDelete.size() + " EMI entries", new Runnable() {
                        @Override
                        public void run() {
                            db.deleteEmiPayments(toDelete);
                            selectMode = false;
                            selectedIds.clear();
                            refreshUi();
                            Toast.makeText(LoanDetailActivity.this, "Deleted " + toDelete.size() + " EMIs", Toast.LENGTH_SHORT).show();
                        }
                    });
                }
            });
        } else {
            btnManual.setText("+ Mark EMI Paid");
            btnManual.setBackground(PulseUiUtils.roundedBg(this, t.primary, 24));
            btnManual.setTextColor(Color.WHITE);
            btnManual.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    showEmiFormDialog(null);
                }
            });

            btnDeleteAction.setText("Delete Loan");
            btnDeleteAction.setBackground(PulseUiUtils.roundedStrokeBg(this, t.cardBg, t.negative, 24));
            btnDeleteAction.setTextColor(Color.parseColor(t.negative));
            btnDeleteAction.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    PulseSecurityGate.confirmDelete(LoanDetailActivity.this, loan.loanName, new Runnable() {
                        @Override
                        public void run() {
                            db.deleteEmiLoan(loan.id);
                            Toast.makeText(LoanDetailActivity.this, "Loan deleted", Toast.LENGTH_SHORT).show();
                            finish();
                        }
                    });
                }
            });
        }
    }

    private void refreshUi() {
        PulseTheme.ThemeColors t = PulseTheme.current(this);
        loan = db.getEmiLoanById(loanId);
        if (loan == null) {
            finish();
            return;
        }
        updateBottomBar();
        tvTotalPaid.setText(PulseUiUtils.formatRupees(loan.totalPaidAmount));
        tvPaidCount.setText(loan.totalPaidCount + (loan.totalPaidCount == 1 ? " EMI" : " EMIs"));

        listContainer.removeAllViews();
        final List<PulseDatabase.EmiPayment> payments = db.getPaymentsForLoan(loan.id);

        LinearLayout secRow = new LinearLayout(this);
        secRow.setOrientation(LinearLayout.HORIZONTAL);
        secRow.setGravity(Gravity.CENTER_VERTICAL);
        secRow.setPadding(PulseUiUtils.dp(this, 4), 0, 0, PulseUiUtils.dp(this, 8));

        TextView sec = PulseUiUtils.label(this,
                "LOAN NO: " + loan.loanNumber + "  •  " + payments.size() + " PAID", 11, t.textMuted, true);
        sec.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        secRow.addView(sec);

        if (!payments.isEmpty()) {
            TextView btnSelect = PulseUiUtils.label(
                    this,
                    selectMode ? (selectedIds.size() == payments.size() ? "Unselect All" : "Select All") : "Select",
                    12, t.primary, true);
            btnSelect.setBackground(PulseUiUtils.roundedStrokeBg(this, t.primarySoftBg, t.primarySoftStroke, 14));
            btnSelect.setPadding(PulseUiUtils.dp(this, 12), PulseUiUtils.dp(this, 6),
                    PulseUiUtils.dp(this, 12), PulseUiUtils.dp(this, 6));
            btnSelect.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (!selectMode) {
                        selectMode = true;
                    } else if (selectedIds.size() == payments.size()) {
                        selectedIds.clear();
                    } else {
                        for (PulseDatabase.EmiPayment ep : payments) selectedIds.add(ep.id);
                    }
                    refreshUi();
                }
            });
            secRow.addView(btnSelect);
        }
        listContainer.addView(secRow);

        if (payments.isEmpty()) {
            TextView empty = PulseUiUtils.label(this,
                    "Is loan ki abhi koi EMI record nahi hui hai.\n'Sync SMS' dabayein ya '+ Mark EMI Paid' se entry karein.",
                    14, t.textMuted, false);
            empty.setPadding(PulseUiUtils.dp(this, 8), PulseUiUtils.dp(this, 20),
                    PulseUiUtils.dp(this, 8), PulseUiUtils.dp(this, 20));
            listContainer.addView(empty);
            return;
        }

        for (final PulseDatabase.EmiPayment p : payments) {
            final boolean isSelected = selectedIds.contains(p.id);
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
            String amtText = (selectMode ? (isSelected ? "☑  " : "☐  ") : "") + PulseUiUtils.formatRupees(p.amount);
            TextView tvAmt = PulseUiUtils.label(this, amtText, 16, t.positive, true);
            tvAmt.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            TextView tvSrc = PulseUiUtils.label(this, p.source, 11, t.textMuted, true);
            top.addView(tvAmt);
            top.addView(tvSrc);
            row.addView(top);

            String reasonText = (p.reason != null && !p.reason.isEmpty())
                    ? "Reason: " + p.reason : "Tap to Edit Reason";
            TextView tvReason = PulseUiUtils.label(this, reasonText, 13,
                    (p.reason != null && !p.reason.isEmpty()) ? t.textPrimary : t.warning, false);
            tvReason.setPadding(0, PulseUiUtils.dp(this, 4), 0, 0);
            row.addView(tvReason);

            row.addView(PulseUiUtils.label(this,
                    "Date: " + PulseUiUtils.formatDate(p.paidAt) + (selectMode ? "" : "  •  Tap to Edit"),
                    11, t.textMuted, false));

            row.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (selectMode) {
                        if (selectedIds.contains(p.id)) selectedIds.remove(p.id);
                        else selectedIds.add(p.id);
                        refreshUi();
                    } else {
                        showEmiFormDialog(p);
                    }
                }
            });
            row.setOnLongClickListener(new View.OnLongClickListener() {
                @Override
                public boolean onLongClick(View v) {
                    selectMode = true;
                    selectedIds.add(p.id);
                    refreshUi();
                    return true;
                }
            });
            listContainer.addView(row);
        }
    }

    private void showEmiFormDialog(final PulseDatabase.EmiPayment existing) {
        final PulseTheme.ThemeColors t = PulseTheme.current(this);
        final boolean isEdit = (existing != null);

        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);

        final Calendar cal = Calendar.getInstance();
        if (isEdit) {
            cal.setTimeInMillis(existing.paidAt);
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
                        LoanDetailActivity.this,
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
                this, "EMI Amount (₹)",
                InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL);
        if (isEdit) {
            etAmt.setText(String.valueOf(existing.amount));
        } else if (loan.expectedAmount > 0) {
            etAmt.setText(String.valueOf(Math.round(loan.expectedAmount)));
        }

        final EditText etReason = PulseUiUtils.styledInput(
                this, "Reason (e.g. " + loan.loanName + " EMI)",
                InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_CAP_SENTENCES);
        etReason.setText(isEdit ? existing.reason : (loan.loanName + " EMI"));

        box.addView(tvDatePicker);
        box.addView(etAmt);
        box.addView(etReason);

        final AlertDialog[] holder = new AlertDialog[1];
        holder[0] = PulseUiUtils.showCardDialog(
                this,
                isEdit ? "Edit EMI Entry" : "Mark EMI Paid",
                isEdit ? (loan.loanName + " • Fingerprint/PIN verify hoga") : (loan.loanName + " (" + loan.loanNumber + ")"),
                box,
                isEdit ? "Verify & Save" : "Save EMI",
                isEdit ? t.primary : t.positive,
                true,
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        double amt = loan.expectedAmount;
                        try { amt = Double.parseDouble(etAmt.getText().toString().trim()); } catch (Exception ignored) {}
                        if (amt <= 0) {
                            Toast.makeText(LoanDetailActivity.this, "Valid amount dalein", Toast.LENGTH_SHORT).show();
                            return;
                        }
                        final double finalAmt = amt;
                        final String finalReason = etReason.getText().toString().trim();
                        final long paidAt = cal.getTimeInMillis();

                        if (isEdit) {
                            if (holder[0] != null) holder[0].dismiss();
                            PulseSecurityGate.verifyIdentity(
                                    LoanDetailActivity.this,
                                    "Verify to Save Edit",
                                    "EMI edit save karne ke liye Fingerprint ya PIN verify karein",
                                    t.primary,
                                    new Runnable() {
                                        @Override
                                        public void run() {
                                            db.updateEmiPayment(existing.id, finalAmt, paidAt, finalReason);
                                            refreshUi();
                                            Toast.makeText(LoanDetailActivity.this, "EMI updated", Toast.LENGTH_SHORT).show();
                                        }
                                    });
                        } else {
                            db.recordEmiPayment(loan.id, finalAmt, paidAt, "MANUAL", finalReason, "", "");
                            if (holder[0] != null) holder[0].dismiss();
                            refreshUi();
                        }
                    }
                });
    }
}
