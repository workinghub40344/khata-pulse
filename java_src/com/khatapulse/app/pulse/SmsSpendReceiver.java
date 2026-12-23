package com.khatapulse.app.pulse;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.provider.Telephony;
import android.telephony.SmsMessage;

/**
 * Lightweight receiver woken only when an SMS arrives.
 * Checks for EMI or Credit Card spends and triggers instant "Reason Do" prompt.
 */
public class SmsSpendReceiver extends BroadcastReceiver {
    @Override
    public void onReceive(Context context, Intent intent) {
        if (intent == null || !Telephony.Sms.Intents.SMS_RECEIVED_ACTION.equals(intent.getAction())) {
            return;
        }
        final SmsMessage[] messages = Telephony.Sms.Intents.getMessagesFromIntent(intent);
        if (messages == null || messages.length == 0) return;

        final String sender = messages[0].getDisplayOriginatingAddress();
        final StringBuilder fullBody = new StringBuilder();
        long ts = System.currentTimeMillis();
        for (SmsMessage msg : messages) {
            if (msg != null && msg.getMessageBody() != null) {
                fullBody.append(msg.getMessageBody());
                if (msg.getTimestampMillis() > 0) {
                    ts = msg.getTimestampMillis();
                }
            }
        }
        final String bodyText = fullBody.toString();
        final long timestampMs = ts;
        final PendingResult pendingResult = goAsync();
        final Context appCtx = context.getApplicationContext();

        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    SmsSyncHelper.processSmsText(appCtx, sender, bodyText, timestampMs, true);
                } finally {
                    pendingResult.finish();
                }
            }
        }).start();
    }
}
