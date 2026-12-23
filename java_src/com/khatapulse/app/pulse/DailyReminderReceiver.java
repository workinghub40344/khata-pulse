package com.khatapulse.app.pulse;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

/**
 * Fires 3 times a day to remind the user to open KhataPulse for SMS sync.
 */
public class DailyReminderReceiver extends BroadcastReceiver {
    @Override
    public void onReceive(Context context, Intent intent) {
        int slot = intent == null ? 0 : intent.getIntExtra("slot_index", 0);
        PulseNotifier.showDailySyncReminder(context.getApplicationContext(), slot);
    }
}
