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
 * Credit Card Tracker main screen: theme-aware, per-card totals,
 * and multi-select bulk delete.
 */
public class CreditCardActivity extends Activity {
    private PulseDatabase db;
    private LinearLayout listContainer;
    private TextView tvAllCyclesTotal;
    private TextView tvPendingCount;
    private TextView btnBottomAction;
    private TextView btnBottomCancel;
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

        LinearLayout header = PulseUiUtils.buildHeader(this, "Credit Cards", "Sync SMS", new View.OnClickListener() {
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
        leftTile.addView(PulseUiUtils.label(this, "CURRENT CYCLES TOTAL", 10, "#94a3b8", true));
        tvAllCyclesTotal = PulseUiUtils.label(this, "₹0", 22, "#fb7185", true);
        leftTile.addView(tvAllCyclesTotal);

        LinearLayout rightTile = new LinearLayout(this);
        rightTile.setOrientation(LinearLayout.VERTICAL);
        rightTile.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        rightTile.addView(PulseUiUtils.label(this, "PENDING REASONS", 10, "#94a3b8", true));
        tvPendingCount = PulseUiUtils.label(this, "0", 22, "#fbbf24", true);
        rightTile.addView(tvPendingCount);

        hero.addView(leftTile);
        hero.addView(rightTile);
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

        btnBottomAction = PulseUiUtils.label(this, "+ Add Credit Card", 15, "#ffffff", true);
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
                final SmsSyncHelper.SyncResult res = SmsSyncHelper.syncInbox(CreditCardActivity.this);
                runOnUiThread(new Runnable() {
                    @Override
                    public void run() {
                        refreshUi();
                        Toast.makeText(CreditCardActivity.this,
                                "Synced: " + res.cardMatched + " Card spends",
                                Toast.LENGTH_SHORT).show();
                    }
                });
            }
        }).start();
    }

    private void refreshUi() {
        PulseTheme.ThemeColors t = PulseTheme.current(this);
        listContainer.removeAllViews();
        final List<PulseDatabase.CreditCard> cards = db.getAllCreditCards();

        double totalCycles = 0;
        int totalPending = 0;
        for (PulseDatabase.CreditCard c : cards) {
            totalCycles += c.cycleTotal;
            totalPending += c.pendingReasonCount;
        }
        tvAllCyclesTotal.setText(PulseUiUtils.formatRupees(totalCycles));
        tvPendingCount.setText(String.valueOf(totalPending));

        if (selectMode) {
            btnBottomCancel.setVisibility(View.VISIBLE);
            btnBottomCancel.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    selectMode = false;
                    selectedIds.clear();
                    refreshUi();
                }
            });
            btnBottomAction.setText("Delete Cards (" + selectedIds.size() + ")");
            btnBottomAction.setBackground(PulseUiUtils.roundedBg(this, "#dc2626", 24));
            btnBottomAction.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (selectedIds.isEmpty()) {
                        Toast.makeText(CreditCardActivity.this, "Pehle cards select karein", Toast.LENGTH_SHORT).show();
                        return;
                    }
                    final List<PulseDatabase.CreditCard> toDelete = new ArrayList<>();
                    for (PulseDatabase.CreditCard cc : cards) {
                        if (selectedIds.contains(cc.id)) toDelete.add(cc);
                    }
                    PulseSecurityGate.confirmDelete(CreditCardActivity.this, toDelete.size() + " cards", new Runnable() {
                        @Override
                        public void run() {
                            db.deleteCreditCards(toDelete);
                            selectMode = false;
                            selectedIds.clear();
                            refreshUi();
                        }
                    });
                }
            });
        } else {
            btnBottomCancel.setVisibility(View.GONE);
            btnBottomAction.setText("+ Add Credit Card");
            btnBottomAction.setBackground(PulseUiUtils.roundedBg(this, t.primary, 24));
            btnBottomAction.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    showAddCardDialog();
                }
            });
        }

        LinearLayout secRow = new LinearLayout(this);
        secRow.setOrientation(LinearLayout.HORIZONTAL);
        secRow.setGravity(Gravity.CENTER_VERTICAL);
        secRow.setPadding(PulseUiUtils.dp(this, 4), 0, 0, PulseUiUtils.dp(this, 8));

        TextView secCards = PulseUiUtils.label(this, "MY CREDIT CARDS (TAP TO OPEN)", 11, t.textMuted, true);
        secCards.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        secRow.addView(secCards);

        if (!cards.isEmpty()) {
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
        }
        listContainer.addView(secRow);

        if (cards.isEmpty()) {
            TextView empty = PulseUiUtils.label(this,
                    "Abhi koi Credit Card add nahi hai.\nNeeche '+ Add Credit Card' dabakar Card Name, Last 4 Digits aur Bill Generation Day (jaise 21) dalein.",
                    14, t.textMuted, false);
            empty.setPadding(PulseUiUtils.dp(this, 10), PulseUiUtils.dp(this, 24),
                    PulseUiUtils.dp(this, 10), PulseUiUtils.dp(this, 24));
            listContainer.addView(empty);
            return;
        }

        for (final PulseDatabase.CreditCard c : cards) {
            PulseDatabase.BillingCycle bc = PulseDatabase.getBillingCycle(c.billDay, 0);
            final boolean isSelected = selectedIds.contains(c.id);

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
            String titleStr = (selectMode ? (isSelected ? "☑  " : "☐  ") : "") + c.cardName + "  •  XX" + c.last4;
            TextView tvName = PulseUiUtils.label(this, titleStr, 16, t.textPrimary, true);
            tvName.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            TextView tvBill = PulseUiUtils.label(this, PulseUiUtils.formatRupees(c.cycleTotal), 17, t.negative, true);
            topRow.addView(tvName);
            topRow.addView(tvBill);
            card.addView(topRow);

            String sub = "Cycle: " + bc.label + " (Bill Day: " + c.billDay + "th)";
            if (c.pendingReasonCount > 0) {
                sub += "  •  " + c.pendingReasonCount + " reason pending";
            }
            TextView tvSub = PulseUiUtils.label(
                    this, sub, 12,
                    c.pendingReasonCount > 0 ? t.warning : t.textMuted,
                    false);
            tvSub.setPadding(0, PulseUiUtils.dp(this, 5), 0, 0);
            card.addView(tvSub);

            card.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (selectMode) {
                        if (selectedIds.contains(c.id)) selectedIds.remove(c.id);
                        else selectedIds.add(c.id);
                        refreshUi();
                    } else {
                        Intent it = new Intent(CreditCardActivity.this, CardDetailActivity.class);
                        it.putExtra(CardDetailActivity.EXTRA_CARD_ID, c.id);
                        startActivity(it);
                    }
                }
            });
            card.setOnLongClickListener(new View.OnLongClickListener() {
                @Override
                public boolean onLongClick(View v) {
                    selectMode = true;
                    selectedIds.add(c.id);
                    refreshUi();
                    return true;
                }
            });
            listContainer.addView(card);
        }
    }

    private void showAddCardDialog() {
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);

        final EditText etName = PulseUiUtils.styledInput(
                this, "Card Name (e.g. Kotak League)",
                InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_CAP_WORDS);
        final EditText etLast4 = PulseUiUtils.styledInput(
                this, "Last 4 Digits (e.g. 4321)",
                InputType.TYPE_CLASS_NUMBER);
        final EditText etBillDay = PulseUiUtils.styledInput(
                this, "Bill Generation Day (1-28, e.g. 21)",
                InputType.TYPE_CLASS_NUMBER);

        box.addView(etName);
        box.addView(etLast4);
        box.addView(etBillDay);

        final AlertDialog[] holder = new AlertDialog[1];
        holder[0] = PulseUiUtils.showCardDialog(
                this,
                "Add Credit Card",
                "Bill generation date ke hisaab se har mahine ka cycle alag track hoga.",
                box,
                "Save Card",
                PulseTheme.current(this).primary,
                true,
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        String name = etName.getText().toString().trim();
                        String last4 = etLast4.getText().toString().trim();
                        int billDay = 1;
                        try { billDay = Integer.parseInt(etBillDay.getText().toString().trim()); } catch (Exception ignored) {}
                        if (name.isEmpty() || last4.length() != 4) {
                            Toast.makeText(CreditCardActivity.this, "Card Name aur exact 4 digits dalein", Toast.LENGTH_SHORT).show();
                            return;
                        }
                        if (billDay < 1 || billDay > 28) {
                            Toast.makeText(CreditCardActivity.this, "Bill Day 1 se 28 ke beech dalein", Toast.LENGTH_SHORT).show();
                            return;
                        }
                        db.addCreditCard(name, last4, billDay);
                        if (holder[0] != null) holder[0].dismiss();
                        syncSmsNow();
                    }
                });
    }
}
