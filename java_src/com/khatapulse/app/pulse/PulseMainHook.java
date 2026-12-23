package com.khatapulse.app.pulse;

import android.app.Activity;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.khatapulse.app.CreditCardActivity;
import com.khatapulse.app.EmiTrackerActivity;

import java.util.ArrayList;
import java.util.List;

/**
 * Hooks KhataPulse EMI, Credit Card, Theme Switcher, and Mandatory App Lock into MainActivity.
 */
public final class PulseMainHook {
    private static final int REQ_PULSE_PERMS = 0x66;
    private static final int TAG_PULSE_BAR = 0x70554C53;

    private PulseMainHook() {}

    public static void onMainCreated(final Activity activity) {
        if (activity == null) return;
        PulseTheme.applyToMainActivity(activity);
        PulseSecurityGate.ensureMandatoryAppLock(activity);
        PulseNotifier.ensureChannels(activity);
        ReminderScheduler.scheduleDailyReminders(activity);
        requestPulsePermissionsIfNeeded(activity);
        injectNavigationBar(activity);
        runBackgroundSync(activity);
        PulseUpdateChecker.checkForUpdate(activity, false);
    }

    private static void requestPulsePermissionsIfNeeded(Activity activity) {
        if (Build.VERSION.SDK_INT < 23) return;
        List<String> needed = new ArrayList<>();
        if (activity.checkSelfPermission("android.permission.READ_SMS") != PackageManager.PERMISSION_GRANTED) {
            needed.add("android.permission.READ_SMS");
        }
        if (activity.checkSelfPermission("android.permission.RECEIVE_SMS") != PackageManager.PERMISSION_GRANTED) {
            needed.add("android.permission.RECEIVE_SMS");
        }
        if (Build.VERSION.SDK_INT >= 33
                && activity.checkSelfPermission("android.permission.POST_NOTIFICATIONS") != PackageManager.PERMISSION_GRANTED) {
            needed.add("android.permission.POST_NOTIFICATIONS");
        }
        if (!needed.isEmpty()) {
            activity.requestPermissions(needed.toArray(new String[0]), REQ_PULSE_PERMS);
        }
    }

    private static void injectNavigationBar(final Activity activity) {
        View content = activity.findViewById(android.R.id.content);
        if (!(content instanceof ViewGroup)) return;
        ViewGroup contentGroup = (ViewGroup) content;
        if (contentGroup.getChildCount() == 0) return;
        View root = contentGroup.getChildAt(0);
        if (!(root instanceof LinearLayout)) return;
        LinearLayout rootLayout = (LinearLayout) root;

        if (rootLayout.findViewWithTag(TAG_PULSE_BAR) != null) return;

        PulseTheme.ThemeColors t = PulseTheme.current(activity);
        float d = activity.getResources().getDisplayMetrics().density;
        int dp14 = Math.round(14 * d);
        int dp8 = Math.round(8 * d);
        int dp48 = Math.round(48 * d);

        LinearLayout row = new LinearLayout(activity);
        row.setTag(TAG_PULSE_BAR);
        row.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rowLp.setMargins(dp14, dp8, dp14, 0);
        row.setLayoutParams(rowLp);

        TextView btnEmi = buildNavButton(activity, "EMI Tracker", t.primary, "#ffffff", null, d);
        LinearLayout.LayoutParams emiLp = new LinearLayout.LayoutParams(0, dp48, 1f);
        emiLp.rightMargin = Math.round(4 * d);
        btnEmi.setLayoutParams(emiLp);
        btnEmi.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                activity.startActivity(new Intent(activity, EmiTrackerActivity.class));
            }
        });

        final TextView btnCard = buildNavButton(activity, "Credit Cards", t.heroBg, "#ffffff", t.cardStroke, d);
        LinearLayout.LayoutParams cardLp = new LinearLayout.LayoutParams(0, dp48, 1f);
        cardLp.leftMargin = Math.round(4 * d);
        cardLp.rightMargin = Math.round(4 * d);
        btnCard.setLayoutParams(cardLp);
        btnCard.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                activity.startActivity(new Intent(activity, CreditCardActivity.class));
            }
        });

        TextView btnTheme = buildNavButton(activity, "Theme", t.cardBg, t.textPrimary, t.cardStroke, d);
        LinearLayout.LayoutParams themeLp = new LinearLayout.LayoutParams(Math.round(76 * d), dp48);
        themeLp.leftMargin = Math.round(4 * d);
        btnTheme.setLayoutParams(themeLp);
        btnTheme.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                PulseTheme.showThemePickerDialog(activity, new Runnable() {
                    @Override
                    public void run() {
                        activity.recreate();
                    }
                });
            }
        });

        row.addView(btnEmi);
        row.addView(btnCard);
        row.addView(btnTheme);

        int insertIndex = Math.min(2, rootLayout.getChildCount());
        rootLayout.addView(row, insertIndex);
        updateCardBadge(activity, btnCard);
    }

    private static TextView buildNavButton(Activity activity, String label, String hexBg, String hexText, String strokeHex, float density) {
        TextView tv = new TextView(activity);
        tv.setText(label);
        tv.setTextColor(Color.parseColor(hexText));
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12);
        tv.setTypeface(Typeface.DEFAULT_BOLD);
        tv.setGravity(Gravity.CENTER);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(Color.parseColor(hexBg));
        if (strokeHex != null) {
            bg.setStroke(Math.round(1 * density), Color.parseColor(strokeHex));
        }
        bg.setCornerRadius(12 * density);
        tv.setBackground(bg);
        tv.setClickable(true);
        tv.setFocusable(true);
        return tv;
    }

    private static void updateCardBadge(final Activity activity, final TextView btnCard) {
        new Thread(new Runnable() {
            @Override
            public void run() {
                final int pending = PulseDatabase.getInstance(activity).getPendingReasonCount();
                activity.runOnUiThread(new Runnable() {
                    @Override
                    public void run() {
                        if (pending > 0) {
                            btnCard.setText("Cards (" + pending + ")");
                        } else {
                            btnCard.setText("Credit Cards");
                        }
                    }
                });
            }
        }).start();
    }

    private static void runBackgroundSync(final Activity activity) {
        new Thread(new Runnable() {
            @Override
            public void run() {
                SmsSyncHelper.syncInbox(activity.getApplicationContext());
            }
        }).start();
    }
}
