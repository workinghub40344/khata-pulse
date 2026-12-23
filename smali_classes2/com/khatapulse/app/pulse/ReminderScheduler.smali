.class public final Lcom/khatapulse/app/pulse/ReminderScheduler;
.super Ljava/lang/Object;
.source "ReminderScheduler.java"


# static fields
.field private static final HOURS:[I

.field private static final MINUTES:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 15
    const/16 v0, 0x10

    const/16 v1, 0x15

    const/16 v2, 0xb

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/khatapulse/app/pulse/ReminderScheduler;->HOURS:[I

    .line 16
    const/4 v0, 0x0

    const/16 v1, 0x1e

    filled-new-array {v0, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/khatapulse/app/pulse/ReminderScheduler;->MINUTES:[I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static scheduleDailyReminders(Landroid/content/Context;)V
    .registers 12

    .line 21
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/app/AlarmManager;

    .line 22
    if-nez v1, :cond_c

    return-void

    .line 24
    :cond_c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 25
    const/4 v0, 0x0

    move v10, v0

    :goto_12
    sget-object v2, Lcom/khatapulse/app/pulse/ReminderScheduler;->HOURS:[I

    array-length v2, v2

    if-ge v10, v2, :cond_67

    .line 26
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    .line 27
    sget-object v3, Lcom/khatapulse/app/pulse/ReminderScheduler;->HOURS:[I

    aget v3, v3, v10

    const/16 v4, 0xb

    invoke-virtual {v2, v4, v3}, Ljava/util/Calendar;->set(II)V

    .line 28
    sget-object v3, Lcom/khatapulse/app/pulse/ReminderScheduler;->MINUTES:[I

    aget v3, v3, v10

    const/16 v4, 0xc

    invoke-virtual {v2, v4, v3}, Ljava/util/Calendar;->set(II)V

    .line 29
    const/16 v3, 0xd

    invoke-virtual {v2, v3, v0}, Ljava/util/Calendar;->set(II)V

    .line 30
    const/16 v3, 0xe

    invoke-virtual {v2, v3, v0}, Ljava/util/Calendar;->set(II)V

    .line 31
    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v3

    cmp-long v3, v3, v8

    if-gtz v3, :cond_44

    .line 32
    const/4 v3, 0x6

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->add(II)V

    .line 35
    :cond_44
    new-instance v3, Landroid/content/Intent;

    const-class v4, Lcom/khatapulse/app/pulse/DailyReminderReceiver;

    invoke-direct {v3, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 36
    const-string v4, "slot_index"

    invoke-virtual {v3, v4, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 37
    add-int/lit16 v4, v10, 0x1004

    const/high16 v5, 0xc000000

    invoke-static {p0, v4, v3, v5}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v7

    .line 43
    nop

    .line 45
    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v3

    .line 43
    const/4 v2, 0x0

    const-wide/32 v5, 0x5265c00

    invoke-virtual/range {v1 .. v7}, Landroid/app/AlarmManager;->setInexactRepeating(IJJLandroid/app/PendingIntent;)V

    .line 25
    add-int/lit8 v10, v10, 0x1

    goto :goto_12

    .line 49
    :cond_67
    return-void
.end method
