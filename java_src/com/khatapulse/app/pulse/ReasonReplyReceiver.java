package com.khatapulse.app.pulse;

import android.app.Notification;
import android.app.NotificationManager;
import android.app.RemoteInput;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;

/**
 * Captures inline notification reply for Credit Card spend reason.
 */
public class ReasonReplyReceiver extends BroadcastReceiver {
    @Override
    public void onReceive(Context context, Intent intent) {
        if (intent == null) return;
        Bundle results = RemoteInput.getResultsFromIntent(intent);
        if (results == null) return;

        CharSequence reply = results.getCharSequence(PulseNotifier.KEY_TEXT_REPLY);
        long spendId = intent.getLongExtra(PulseNotifier.EXTRA_SPEND_ID, -1L);
        int notifId = intent.getIntExtra("notif_id", 0);

        if (spendId > 0 && reply != null) {
            String reason = reply.toString().trim();
            if (!reason.isEmpty()) {
                PulseDatabase.getInstance(context).updateSpendReason(spendId, reason);

                NotificationManager nm = (NotificationManager) context.getSystemService(Context.NOTIFICATION_SERVICE);
                if (nm != null && notifId != 0) {
                    Notification.Builder builder = Build.VERSION.SDK_INT >= Build.VERSION_CODES.O
                            ? new Notification.Builder(context, PulseNotifier.CHANNEL_CARD_REASON)
                            : new Notification.Builder(context);
                    builder.setSmallIcon(context.getApplicationInfo().icon)
                            .setContentTitle("Reason Saved")
                            .setContentText("Saved: " + reason)
                            .setAutoCancel(true);
                    nm.notify(notifId, builder.build());
                }
            }
        }
    }
}
