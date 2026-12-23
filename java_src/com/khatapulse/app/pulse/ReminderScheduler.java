package com.khatapulse.app.pulse;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;

import java.util.Calendar;

/**
 * Schedules 3 daily lightweight reminder notifications (11:00, 16:00, 21:30)
 * so the app does not need a 24x7 foreground service.
 */
public final class ReminderScheduler {
    private static final int[] HOURS = {11, 16, 21};
    private static final int[] MINUTES = {0, 0, 30};

    private ReminderScheduler() {}

    public static void scheduleDailyReminders(Context context) {
        AlarmManager am = (AlarmManager) context.getSystemService(Context.ALARM_SERVICE);
        if (am == null) return;

        long now = System.currentTimeMillis();
        for (int i = 0; i < HOURS.length; i++) {
            Calendar cal = Calendar.getInstance();
            cal.set(Calendar.HOUR_OF_DAY, HOURS[i]);
            cal.set(Calendar.MINUTE, MINUTES[i]);
            cal.set(Calendar.SECOND, 0);
            cal.set(Calendar.MILLISECOND, 0);
            if (cal.getTimeInMillis() <= now) {
                cal.add(Calendar.DAY_OF_YEAR, 1);
            }

            Intent intent = new Intent(context, DailyReminderReceiver.class);
            intent.putExtra("slot_index", i);
            PendingIntent pi = PendingIntent.getBroadcast(
                    context,
                    4100 + i,
                    intent,
                    PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);

            am.setInexactRepeating(
                    AlarmManager.RTC_WAKEUP,
                    cal.getTimeInMillis(),
                    AlarmManager.INTERVAL_DAY,
                    pi);
        }
    }
}
