.class public Lcom/khatapulse/app/pulse/DailyReminderReceiver;
.super Landroid/content/BroadcastReceiver;
.source "DailyReminderReceiver.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 13
    const/4 v0, 0x0

    if-nez p2, :cond_4

    goto :goto_a

    :cond_4
    const-string v1, "slot_index"

    invoke-virtual {p2, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 14
    :goto_a
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/khatapulse/app/pulse/PulseNotifier;->showDailySyncReminder(Landroid/content/Context;I)V

    .line 15
    return-void
.end method
