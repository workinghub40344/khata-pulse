package com.khatapulse.app.pulse;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.TextView;

/**
 * 5 complete color theme presets (including true AMOLED Dark)
 * persisted in SharedPreferences and applied across all KhataPulse screens.
 */
public final class PulseTheme {
    private static final String PREFS_NAME = "khata_pulse_theme";
    private static final String KEY_PRESET = "theme_preset_idx";

    public static class ThemeColors {
        public final String name;
        public final String subtitle;
        public final String pageBg;
        public final String cardBg;
        public final String cardStroke;
        public final String heroBg;
        public final String primary;
        public final String primarySoftBg;
        public final String primarySoftStroke;
        public final String textPrimary;
        public final String textMuted;
        public final String inputBg;
        public final String inputStroke;
        public final String positive;
        public final String negative;
        public final String warning;
        public final boolean isDark;

        public ThemeColors(String name, String subtitle, String pageBg, String cardBg, String cardStroke,
                           String heroBg, String primary, String primarySoftBg, String primarySoftStroke,
                           String textPrimary, String textMuted, String inputBg, String inputStroke,
                           String positive, String negative, String warning, boolean isDark) {
            this.name = name;
            this.subtitle = subtitle;
            this.pageBg = pageBg;
            this.cardBg = cardBg;
            this.cardStroke = cardStroke;
            this.heroBg = heroBg;
            this.primary = primary;
            this.primarySoftBg = primarySoftBg;
            this.primarySoftStroke = primarySoftStroke;
            this.textPrimary = textPrimary;
            this.textMuted = textMuted;
            this.inputBg = inputBg;
            this.inputStroke = inputStroke;
            this.positive = positive;
            this.negative = negative;
            this.warning = warning;
            this.isDark = isDark;
        }
    }

    public static final ThemeColors[] PRESETS = {
            new ThemeColors(
                    "Classic Light", "Clean light paper & cobalt blue",
                    "#f5f5f7", "#ffffff", "#e6e6eb", "#141b24",
                    "#1c69d4", "#eef4fc", "#bfdbfe",
                    "#1d1d1f", "#6e6e73", "#f5f5f7", "#d1d5db",
                    "#059669", "#dc2626", "#b45309", false),
            new ThemeColors(
                    "AMOLED Dark", "True pitch-black battery saver",
                    "#000000", "#0d0d10", "#1f2026", "#14151a",
                    "#3b82f6", "#111c33", "#1e3a8a",
                    "#f8fafc", "#94a3b8", "#16171d", "#2c2e38",
                    "#34d399", "#fb7185", "#fbbf24", true),
            new ThemeColors(
                    "Midnight Indigo", "Deep slate blue & electric indigo",
                    "#0b1120", "#131c31", "#24324d", "#1b2640",
                    "#6366f1", "#1e1b4b", "#4338ca",
                    "#f1f5f9", "#94a3b8", "#1e293b", "#334155",
                    "#34d399", "#fb7185", "#fbbf24", true),
            new ThemeColors(
                    "Emerald Mint", "Fresh mint & forest green",
                    "#ecfdf5", "#ffffff", "#bbf7d0", "#064e3b",
                    "#059669", "#d1fae5", "#6ee7b7",
                    "#064e3b", "#047857", "#f0fdf4", "#a7f3d0",
                    "#047857", "#dc2626", "#b45309", false),
            new ThemeColors(
                    "Royal Sunset", "Warm ivory & vibrant saffron",
                    "#fff7ed", "#ffffff", "#fed7aa", "#431407",
                    "#ea580c", "#ffedd5", "#fdba74",
                    "#1c1917", "#78716c", "#fffaf5", "#fdba74",
                    "#059669", "#dc2626", "#d97706", false)
    };

    private PulseTheme() {}

    public static int getPresetIndex(Context ctx) {
        SharedPreferences sp = ctx.getApplicationContext().getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
        int idx = sp.getInt(KEY_PRESET, 0);
        if (idx < 0 || idx >= PRESETS.length) return 0;
        return idx;
    }

    public static void setPresetIndex(Context ctx, int idx) {
        if (idx < 0 || idx >= PRESETS.length) idx = 0;
        SharedPreferences sp = ctx.getApplicationContext().getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
        sp.edit().putInt(KEY_PRESET, idx).apply();
    }

    public static ThemeColors current(Context ctx) {
        return PRESETS[getPresetIndex(ctx)];
    }

    public static void applyWindowColors(Activity a) {
        ThemeColors t = current(a);
        Window w = a.getWindow();
        if (w != null) {
            w.setBackgroundDrawable(new ColorDrawable(Color.parseColor(t.pageBg)));
            w.setStatusBarColor(Color.parseColor(t.pageBg));
            w.setNavigationBarColor(Color.parseColor(t.cardBg));
        }
    }

    /**
     * Dynamically styles MainActivity's existing XML views to match the selected preset.
     */
    public static void applyToMainActivity(Activity a) {
        ThemeColors t = current(a);
        applyWindowColors(a);
        View content = a.findViewById(android.R.id.content);
        if (!(content instanceof ViewGroup)) return;
        ViewGroup cg = (ViewGroup) content;
        if (cg.getChildCount() == 0) return;
        View root = cg.getChildAt(0);
        root.setBackgroundColor(Color.parseColor(t.pageBg));

        if (root instanceof ViewGroup) {
            ViewGroup rg = (ViewGroup) root;
            for (int i = 0; i < rg.getChildCount(); i++) {
                View child = rg.getChildAt(i);
                int id = child.getId();
                String idName = "";
                try {
                    if (id != View.NO_ID) idName = a.getResources().getResourceEntryName(id);
                } catch (Exception ignored) {}

                if ("headerMain".equals(idName)) {
                    child.setBackgroundColor(Color.parseColor(t.pageBg));
                    recolorTextViews(child, t);
                } else if ("bottomBarMain".equals(idName)) {
                    child.setBackgroundColor(Color.parseColor(t.cardBg));
                } else if (i == 1) {
                    // Hero Summary Card
                    child.setBackground(PulseUiUtils.roundedBg(a, t.heroBg, 16));
                } else if (child instanceof ViewGroup && !(child.getTag() instanceof Integer)) {
                    // Check if it holds lvCustomers or search box
                    if (containsListView(child)) {
                        child.setBackground(PulseUiUtils.roundedStrokeBg(a, t.cardBg, t.cardStroke, 14));
                    } else if (t.isDark) {
                        recolorTextViews(child, t);
                    }
                }
            }
        }
    }

    private static boolean containsListView(View v) {
        if (v instanceof ListView) return true;
        if (v instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) v;
            for (int i = 0; i < vg.getChildCount(); i++) {
                if (containsListView(vg.getChildAt(i))) return true;
            }
        }
        return false;
    }

    private static void recolorTextViews(View v, ThemeColors t) {
        if (v instanceof TextView) {
            TextView tv = (TextView) v;
            int cur = tv.getCurrentTextColor();
            // Keep explicit accent green/red/white badges, recolor dark text in dark mode
            if (t.isDark && (cur == Color.parseColor("#1d1d1f") || cur == Color.parseColor("#3c3c43"))) {
                tv.setTextColor(Color.parseColor(t.textPrimary));
            } else if (t.isDark && cur == Color.parseColor("#6e6e73")) {
                tv.setTextColor(Color.parseColor(t.textMuted));
            }
        } else if (v instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) v;
            for (int i = 0; i < vg.getChildCount(); i++) {
                recolorTextViews(vg.getChildAt(i), t);
            }
        }
    }

    public static void showThemePickerDialog(final Activity a, final Runnable onPicked) {
        LinearLayout list = new LinearLayout(a);
        list.setOrientation(LinearLayout.VERTICAL);

        final int currentIdx = getPresetIndex(a);
        final AlertDialog[] holder = new AlertDialog[1];

        for (int i = 0; i < PRESETS.length; i++) {
            final int idx = i;
            ThemeColors p = PRESETS[i];
            boolean selected = (i == currentIdx);

            LinearLayout row = new LinearLayout(a);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setBackground(PulseUiUtils.roundedStrokeBg(
                    a,
                    selected ? p.primarySoftBg : current(a).inputBg,
                    selected ? p.primary : current(a).cardStroke,
                    12));
            row.setPadding(PulseUiUtils.dp(a, 12), PulseUiUtils.dp(a, 12),
                    PulseUiUtils.dp(a, 12), PulseUiUtils.dp(a, 12));
            LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            rlp.bottomMargin = PulseUiUtils.dp(a, 8);
            row.setLayoutParams(rlp);

            // Color swatch preview
            View swatch = new View(a);
            GradientDrawable swBg = new GradientDrawable();
            swBg.setColor(Color.parseColor(p.pageBg));
            swBg.setStroke(PulseUiUtils.dp(a, 3), Color.parseColor(p.primary));
            swBg.setCornerRadius(PulseUiUtils.dp(a, 14));
            swatch.setBackground(swBg);
            LinearLayout.LayoutParams swLp = new LinearLayout.LayoutParams(PulseUiUtils.dp(a, 28), PulseUiUtils.dp(a, 28));
            swLp.rightMargin = PulseUiUtils.dp(a, 12);
            swatch.setLayoutParams(swLp);

            LinearLayout textCol = new LinearLayout(a);
            textCol.setOrientation(LinearLayout.VERTICAL);
            textCol.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            textCol.addView(PulseUiUtils.label(a, p.name + (selected ? "  ✓" : ""), 15,
                    selected ? p.primary : current(a).textPrimary, true));
            textCol.addView(PulseUiUtils.label(a, p.subtitle, 11,
                    selected ? p.primary : current(a).textMuted, false));

            row.addView(swatch);
            row.addView(textCol);
            row.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    setPresetIndex(a, idx);
                    if (holder[0] != null) holder[0].dismiss();
                    if (onPicked != null) onPicked.run();
                }
            });
            list.addView(row);
        }

        holder[0] = PulseUiUtils.showCardDialog(
                a,
                "Choose App Theme",
                "5 presets available — changes apply across KhataPulse.",
                list,
                "Close",
                current(a).primary,
                true,
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        if (holder[0] != null) holder[0].dismiss();
                    }
                });
    }
}
