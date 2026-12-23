package com.khatapulse.app.pulse;

import android.app.Activity;
import android.app.AlertDialog;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.text.NumberFormat;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/**
 * Shared theme-aware UI helpers and polished popup builders for KhataPulse.
 */
public final class PulseUiUtils {
    private PulseUiUtils() {}

    public static int dp(Activity a, int val) {
        return Math.round(val * a.getResources().getDisplayMetrics().density);
    }

    public static GradientDrawable roundedBg(Activity a, String hexColor, int radiusDp) {
        GradientDrawable gd = new GradientDrawable();
        gd.setColor(Color.parseColor(hexColor));
        gd.setCornerRadius(dp(a, radiusDp));
        return gd;
    }

    public static GradientDrawable roundedStrokeBg(Activity a, String fillHex, String strokeHex, int radiusDp) {
        GradientDrawable gd = new GradientDrawable();
        gd.setColor(Color.parseColor(fillHex));
        gd.setStroke(dp(a, 1), Color.parseColor(strokeHex));
        gd.setCornerRadius(dp(a, radiusDp));
        return gd;
    }

    public static TextView label(Activity a, String text, int sp, String hexColor, boolean bold) {
        TextView tv = new TextView(a);
        tv.setText(text);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
        tv.setTextColor(Color.parseColor(hexColor));
        if (bold) tv.setTypeface(Typeface.DEFAULT_BOLD);
        return tv;
    }

    public static EditText styledInput(Activity a, String hint, int inputType) {
        PulseTheme.ThemeColors t = PulseTheme.current(a);
        EditText et = new EditText(a);
        et.setHint(hint);
        et.setInputType(inputType);
        et.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
        et.setTextColor(Color.parseColor(t.textPrimary));
        et.setHintTextColor(Color.parseColor(t.textMuted));
        et.setBackground(roundedStrokeBg(a, t.inputBg, t.inputStroke, 10));
        et.setPadding(dp(a, 14), dp(a, 12), dp(a, 14), dp(a, 12));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = dp(a, 10);
        et.setLayoutParams(lp);
        return et;
    }

    public static AlertDialog showCardDialog(
            Activity a,
            String title,
            String subtitle,
            View bodyView,
            String positiveLabel,
            String positiveHex,
            boolean cancelable,
            final View.OnClickListener onPositive) {

        PulseTheme.ThemeColors t = PulseTheme.current(a);
        LinearLayout card = new LinearLayout(a);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(roundedStrokeBg(a, t.cardBg, t.cardStroke, 18));
        card.setPadding(dp(a, 20), dp(a, 18), dp(a, 20), dp(a, 16));

        TextView tvTitle = label(a, title, 18, t.textPrimary, true);
        card.addView(tvTitle);

        if (subtitle != null && !subtitle.isEmpty()) {
            TextView tvSub = label(a, subtitle, 13, t.textMuted, false);
            tvSub.setPadding(0, dp(a, 4), 0, dp(a, 12));
            card.addView(tvSub);
        } else {
            View spacer = new View(a);
            spacer.setLayoutParams(new LinearLayout.LayoutParams(1, dp(a, 12)));
            card.addView(spacer);
        }

        if (bodyView != null) {
            card.addView(bodyView);
        }

        LinearLayout btnRow = new LinearLayout(a);
        btnRow.setOrientation(LinearLayout.HORIZONTAL);
        btnRow.setPadding(0, dp(a, 8), 0, 0);

        final AlertDialog dialog = new AlertDialog.Builder(a)
                .setView(card)
                .setCancelable(cancelable)
                .create();

        if (dialog.getWindow() != null) {
            dialog.getWindow().setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        }

        boolean showCancelBtn = cancelable && !"Close".equals(positiveLabel);
        if (showCancelBtn) {
            TextView btnCancel = label(a, "Cancel", 14, t.textPrimary, true);
            btnCancel.setGravity(Gravity.CENTER);
            btnCancel.setBackground(roundedStrokeBg(a, t.inputBg, t.cardStroke, 12));
            LinearLayout.LayoutParams cLp = new LinearLayout.LayoutParams(0, dp(a, 48), 1f);
            cLp.rightMargin = dp(a, 6);
            btnCancel.setLayoutParams(cLp);
            btnCancel.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    dialog.dismiss();
                }
            });
            btnRow.addView(btnCancel);
        }

        TextView btnOk = label(a, positiveLabel, 14, "#ffffff", true);
        btnOk.setGravity(Gravity.CENTER);
        btnOk.setBackground(roundedBg(a, positiveHex == null ? t.primary : positiveHex, 12));
        LinearLayout.LayoutParams okLp = new LinearLayout.LayoutParams(0, dp(a, 48), 1f);
        if (showCancelBtn) okLp.leftMargin = dp(a, 6);
        btnOk.setLayoutParams(okLp);
        btnOk.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (onPositive != null) {
                    onPositive.onClick(v);
                }
            }
        });
        btnRow.addView(btnOk);
        card.addView(btnRow);

        dialog.show();
        return dialog;
    }

    public static LinearLayout buildHeader(final Activity a, String title, String actionText, View.OnClickListener actionListener) {
        PulseTheme.ThemeColors t = PulseTheme.current(a);
        LinearLayout header = new LinearLayout(a);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setBackgroundColor(Color.parseColor(t.pageBg));
        header.setPadding(dp(a, 12), dp(a, 10), dp(a, 14), dp(a, 8));

        TextView btnBack = label(a, "←", 20, t.textPrimary, true);
        btnBack.setGravity(Gravity.CENTER);
        btnBack.setBackground(roundedStrokeBg(a, t.cardBg, t.cardStroke, 24));
        btnBack.setLayoutParams(new LinearLayout.LayoutParams(dp(a, 48), dp(a, 48)));
        btnBack.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                a.finish();
            }
        });

        TextView tvTitle = label(a, title, 18, t.textPrimary, true);
        LinearLayout.LayoutParams titleLp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        titleLp.leftMargin = dp(a, 12);
        tvTitle.setLayoutParams(titleLp);

        header.addView(btnBack);
        header.addView(tvTitle);

        if (actionText != null && actionListener != null) {
            TextView btnAction = label(a, actionText, 12, "#ffffff", true);
            btnAction.setGravity(Gravity.CENTER);
            btnAction.setBackground(roundedBg(a, t.primary, 20));
            btnAction.setPadding(dp(a, 14), 0, dp(a, 14), 0);
            btnAction.setLayoutParams(new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, dp(a, 44)));
            btnAction.setOnClickListener(actionListener);
            header.addView(btnAction);
        }
        return header;
    }

    public static String formatRupees(double amount) {
        NumberFormat nf = NumberFormat.getNumberInstance(new Locale("en", "IN"));
        nf.setMaximumFractionDigits(0);
        return "₹" + nf.format(Math.round(amount));
    }

    public static String formatDate(long ts) {
        return new SimpleDateFormat("dd MMM yyyy, hh:mm a", Locale.US).format(new Date(ts));
    }
}
