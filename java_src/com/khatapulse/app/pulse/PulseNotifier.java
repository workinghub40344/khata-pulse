package com.khatapulse.app.pulse;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.RemoteInput;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.os.Build;

import com.khatapulse.app.CreditCardActivity;
import com.khatapulse.app.MainActivity;

import java.text.NumberFormat;
import java.util.Locale;

/**
 * Handles KhataPulse notifications:
 * 1) Instant Credit Card "Reason Do" prompt with inline RemoteInput reply.
 * 2) 3x daily sync reminder to open the app.
 */
public final class PulseNotifier {
    public static final String CHANNEL_CARD_REASON = "khata_pulse_card_reason";
    public static final String CHANNEL_REMINDER = "khata_pulse_reminders";
    public static final String KEY_TEXT_REPLY = "key_card_reason_reply";
    public static final String EXTRA_SPEND_ID = "extra_spend_id";

    private PulseNotifier() {}

    public static void ensureChannels(Context context) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return;
        NotificationManager nm = (NotificationManager) context.getSystemService(Context.NOTIFICATION_SERVICE);
        if (nm == null) return;

        NotificationChannel reasonCh = new NotificationChannel(
                CHANNEL_CARD_REASON,
                "Credit Card Spend Reason",
                NotificationManager.IMPORTANCE_HIGH);
        reasonCh.setDescription("Turant notification jab credit card se kharch ho");
        nm.createNotificationChannel(reasonCh);

        NotificationChannel remCh = new NotificationChannel(
                CHANNEL_REMINDER,
                "Daily Sync Reminders",
                NotificationManager.IMPORTANCE_DEFAULT);
        remCh.setDescription("Din me 3 baar EMI aur Card sync reminder");
        nm.createNotificationChannel(remCh);
    }

    private static boolean canNotify(Context context) {
        if (Build.VERSION.SDK_INT >= 33) {
            return context.checkSelfPermission("android.permission.POST_NOTIFICATIONS")
                    == PackageManager.PERMISSION_GRANTED;
        }
        return true;
    }

    public static void showCardReasonPrompt(Context context, long spendId, String cardLabel, double amount, String merchant) {
        if (!canNotify(context)) return;
        ensureChannels(context);
        NotificationManager nm = (NotificationManager) context.getSystemService(Context.NOTIFICATION_SERVICE);
        if (nm == null) return;

        int notifId = (int) (30000 + (spendId % 10000));
        NumberFormat nf = NumberFormat.getNumberInstance(new Locale("en", "IN"));
        nf.setMaximumFractionDigits(0);
        String amtStr = "₹" + nf.format(Math.round(amount));

        String title = amtStr + " kharch (" + cardLabel + ") — Reason do!";
        String body = (merchant != null && !merchant.isEmpty())
                ? "Merchant: " + merchant + " • Ye kharch kyu kiya?"
                : "Ye credit card kharch kyu kiya? Reply me reason likho.";

        Intent openIntent = new Intent(context, CreditCardActivity.class);
        openIntent.putExtra(EXTRA_SPEND_ID, spendId);
        openIntent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP);
        PendingIntent contentPi = PendingIntent.getActivity(
                context, notifId, openIntent,
                PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);

        Notification.Builder builder = Build.VERSION.SDK_INT >= Build.VERSION_CODES.O
                ? new Notification.Builder(context, CHANNEL_CARD_REASON)
                : new Notification.Builder(context);

        int iconRes = context.getApplicationInfo().icon;
        builder.setSmallIcon(iconRes)
                .setContentTitle(title)
                .setContentText(body)
                .setStyle(new Notification.BigTextStyle().bigText(body))
                .setContentIntent(contentPi)
                .setAutoCancel(true);

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
            RemoteInput remoteInput = new RemoteInput.Builder(KEY_TEXT_REPLY)
                    .setLabel("Reason likho (jaise: Petrol, Food)...")
                    .build();

            Intent replyIntent = new Intent(context, ReasonReplyReceiver.class);
            replyIntent.putExtra(EXTRA_SPEND_ID, spendId);
            replyIntent.putExtra("notif_id", notifId);
            int replyFlags = Build.VERSION.SDK_INT >= 31
                    ? (PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_MUTABLE)
                    : PendingIntent.FLAG_UPDATE_CURRENT;
            PendingIntent replyPi = PendingIntent.getBroadcast(context, notifId, replyIntent, replyFlags);

            Notification.Action replyAction = new Notification.Action.Builder(
                    iconRes, "Reason Likho", replyPi)
                    .addRemoteInput(remoteInput)
                    .build();
            builder.addAction(replyAction);
        }

        nm.notify(notifId, builder.build());
    }

    public static void showDailySyncReminder(Context context, int slotIndex) {
        if (!canNotify(context)) return;
        ensureChannels(context);
        NotificationManager nm = (NotificationManager) context.getSystemService(Context.NOTIFICATION_SERVICE);
        if (nm == null) return;

        PulseDatabase db = PulseDatabase.getInstance(context);
        int pending = db.getPendingReasonCount();
        String msg = pending > 0
                ? "App kholein: " + pending + " card kharch ka reason pending hai + SMS sync karein."
                : "Naye EMI aur Credit Card SMS sync karne ke liye ek baar KhataPulse kholein.";

        Intent openIntent = new Intent(context, MainActivity.class);
        openIntent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP);
        PendingIntent contentPi = PendingIntent.getActivity(
                context, 2000 + slotIndex, openIntent,
                PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);

        Notification.Builder builder = Build.VERSION.SDK_INT >= Build.VERSION_CODES.O
                ? new Notification.Builder(context, CHANNEL_REMINDER)
                : new Notification.Builder(context);

        builder.setSmallIcon(context.getApplicationInfo().icon)
                .setContentTitle("KhataPulse Update Reminder")
                .setContentText(msg)
                .setStyle(new Notification.BigTextStyle().bigText(msg))
                .setContentIntent(contentPi)
                .setAutoCancel(true);

        nm.notify(2000 + slotIndex, builder.build());
    }
}
