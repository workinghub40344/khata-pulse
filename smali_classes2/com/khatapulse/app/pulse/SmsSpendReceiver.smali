.class public Lcom/khatapulse/app/pulse/SmsSpendReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SmsSpendReceiver.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 16

    .line 16
    if-eqz p2, :cond_6d

    const-string v0, "android.provider.Telephony.SMS_RECEIVED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_6d

    .line 19
    :cond_f
    invoke-static {p2}, Landroid/provider/Telephony$Sms$Intents;->getMessagesFromIntent(Landroid/content/Intent;)[Landroid/telephony/SmsMessage;

    move-result-object p2

    .line 20
    if-eqz p2, :cond_6c

    array-length v0, p2

    if-nez v0, :cond_19

    goto :goto_6c

    .line 22
    :cond_19
    const/4 v0, 0x0

    aget-object v1, p2, v0

    invoke-virtual {v1}, Landroid/telephony/SmsMessage;->getDisplayOriginatingAddress()Ljava/lang/String;

    move-result-object v5

    .line 23
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 24
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 25
    array-length v4, p2

    move-wide v7, v2

    :goto_2b
    if-ge v0, v4, :cond_50

    aget-object v2, p2, v0

    .line 26
    if-eqz v2, :cond_4d

    invoke-virtual {v2}, Landroid/telephony/SmsMessage;->getMessageBody()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4d

    .line 27
    invoke-virtual {v2}, Landroid/telephony/SmsMessage;->getMessageBody()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    invoke-virtual {v2}, Landroid/telephony/SmsMessage;->getTimestampMillis()J

    move-result-wide v9

    const-wide/16 v11, 0x0

    cmp-long v3, v9, v11

    if-lez v3, :cond_4d

    .line 29
    invoke-virtual {v2}, Landroid/telephony/SmsMessage;->getTimestampMillis()J

    move-result-wide v2

    move-wide v7, v2

    .line 25
    :cond_4d
    add-int/lit8 v0, v0, 0x1

    goto :goto_2b

    .line 33
    :cond_50
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 34
    nop

    .line 35
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/SmsSpendReceiver;->goAsync()Landroid/content/BroadcastReceiver$PendingResult;

    move-result-object v9

    .line 36
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    .line 38
    new-instance p1, Ljava/lang/Thread;

    new-instance v2, Lcom/khatapulse/app/pulse/SmsSpendReceiver$1;

    move-object v3, p0

    invoke-direct/range {v2 .. v9}, Lcom/khatapulse/app/pulse/SmsSpendReceiver$1;-><init>(Lcom/khatapulse/app/pulse/SmsSpendReceiver;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLandroid/content/BroadcastReceiver$PendingResult;)V

    invoke-direct {p1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 47
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 48
    return-void

    .line 20
    :cond_6c
    :goto_6c
    return-void

    .line 17
    :cond_6d
    :goto_6d
    return-void
.end method
