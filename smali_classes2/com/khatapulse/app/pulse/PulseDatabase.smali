.class public Lcom/khatapulse/app/pulse/PulseDatabase;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "PulseDatabase.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;,
        Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;,
        Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;,
        Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;,
        Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;
    }
.end annotation


# static fields
.field private static final DB_NAME:Ljava/lang/String; = "khata_pulse.db"

.field private static final DB_VERSION:I = 0x2

.field private static instance:Lcom/khatapulse/app/pulse/PulseDatabase;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .registers 5

    .line 82
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x2

    const-string v2, "khata_pulse.db"

    invoke-direct {p0, p1, v2, v0, v1}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 83
    return-void
.end method

.method public static getBillingCycle(II)Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;
    .registers 9

    .line 167
    const/16 v0, 0x1c

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x1

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 168
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 169
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    .line 170
    const/16 v3, 0xb

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->set(II)V

    .line 171
    const/16 v3, 0xc

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->set(II)V

    .line 172
    const/16 v3, 0xd

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->set(II)V

    .line 173
    const/16 v3, 0xe

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->set(II)V

    .line 175
    const/4 v4, 0x5

    invoke-virtual {v1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const/4 v5, -0x1

    const/4 v6, 0x2

    if-lt v1, p0, :cond_35

    .line 176
    invoke-virtual {v2, v4, p0}, Ljava/util/Calendar;->set(II)V

    goto :goto_3b

    .line 178
    :cond_35
    invoke-virtual {v2, v6, v5}, Ljava/util/Calendar;->add(II)V

    .line 179
    invoke-virtual {v2, v4, p0}, Ljava/util/Calendar;->set(II)V

    .line 181
    :goto_3b
    if-lez p1, :cond_41

    .line 182
    neg-int p0, p1

    invoke-virtual {v2, v6, p0}, Ljava/util/Calendar;->add(II)V

    .line 185
    :cond_41
    invoke-virtual {v2}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Calendar;

    .line 186
    invoke-virtual {p0, v6, v0}, Ljava/util/Calendar;->add(II)V

    .line 188
    invoke-virtual {p0}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Calendar;

    .line 189
    invoke-virtual {p1, v3, v5}, Ljava/util/Calendar;->add(II)V

    .line 191
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "dd MMM"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 192
    new-instance v1, Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;

    invoke-direct {v1}, Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;-><init>()V

    .line 193
    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v3

    iput-wide v3, v1, Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;->startMs:J

    .line 194
    invoke-virtual {p0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v3

    iput-wide v3, v1, Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;->endMs:J

    .line 195
    invoke-virtual {v2}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " - "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;->label:Ljava/lang/String;

    .line 196
    return-object v1
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseDatabase;
    .registers 3

    const-class v0, Lcom/khatapulse/app/pulse/PulseDatabase;

    monitor-enter v0

    .line 86
    :try_start_3
    sget-object v1, Lcom/khatapulse/app/pulse/PulseDatabase;->instance:Lcom/khatapulse/app/pulse/PulseDatabase;

    if-nez v1, :cond_e

    .line 87
    new-instance v1, Lcom/khatapulse/app/pulse/PulseDatabase;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/pulse/PulseDatabase;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/khatapulse/app/pulse/PulseDatabase;->instance:Lcom/khatapulse/app/pulse/PulseDatabase;

    .line 89
    :cond_e
    sget-object p0, Lcom/khatapulse/app/pulse/PulseDatabase;->instance:Lcom/khatapulse/app/pulse/PulseDatabase;
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_12

    monitor-exit v0

    return-object p0

    .line 85
    :catchall_12
    move-exception p0

    :try_start_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw p0
.end method

.method private queryEmiPayments(Ljava/lang/String;[Ljava/lang/String;I)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;",
            ">;"
        }
    .end annotation

    .line 385
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 386
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 387
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SELECT p.id, p.loan_id, l.loan_name, l.loan_number, p.amount, p.paid_at, p.year_month, p.source, p.reason, p.sms_snippet FROM emi_payments p LEFT JOIN emi_loans l ON p.loan_id = l.id "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " ORDER BY p.paid_at DESC LIMIT "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 390
    invoke-virtual {v1, p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 392
    :goto_2a
    :try_start_2a
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-eqz p2, :cond_a3

    .line 393
    new-instance p2, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;

    invoke-direct {p2}, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;-><init>()V

    .line 394
    const/4 p3, 0x0

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    iput-wide v1, p2, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->id:J

    .line 395
    const/4 p3, 0x1

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    iput-wide v1, p2, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->loanId:J

    .line 396
    const/4 p3, 0x2

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_4d

    const-string p3, "Loan"

    goto :goto_51

    :cond_4d
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    :goto_51
    iput-object p3, p2, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->loanName:Ljava/lang/String;

    .line 397
    const/4 p3, 0x3

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1
    :try_end_58
    .catchall {:try_start_2a .. :try_end_58} :catchall_a8

    const-string v2, ""

    if-nez v1, :cond_5e

    move-object p3, v2

    goto :goto_62

    :cond_5e
    :try_start_5e
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    :goto_62
    iput-object p3, p2, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->loanNumber:Ljava/lang/String;

    .line 398
    const/4 p3, 0x4

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v3

    iput-wide v3, p2, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->amount:D

    .line 399
    const/4 p3, 0x5

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    iput-wide v3, p2, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->paidAt:J

    .line 400
    const/4 p3, 0x6

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p2, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->yearMonth:Ljava/lang/String;

    .line 401
    const/4 p3, 0x7

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p2, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->source:Ljava/lang/String;

    .line 402
    const/16 p3, 0x8

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_8a

    move-object p3, v2

    goto :goto_8e

    :cond_8a
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    :goto_8e
    iput-object p3, p2, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->reason:Ljava/lang/String;

    .line 403
    const/16 p3, 0x9

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_99

    goto :goto_9d

    :cond_99
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    :goto_9d
    iput-object v2, p2, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->smsSnippet:Ljava/lang/String;

    .line 404
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_a2
    .catchall {:try_start_5e .. :try_end_a2} :catchall_a8

    .line 405
    goto :goto_2a

    .line 407
    :cond_a3
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 408
    nop

    .line 409
    return-object v0

    .line 407
    :catchall_a8
    move-exception p2

    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 408
    throw p2
.end method

.method public static toYearMonth(J)Ljava/lang/String;
    .registers 5

    .line 159
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public declared-synchronized addCreditCard(Ljava/lang/String;Ljava/lang/String;I)J
    .registers 9

    monitor-enter p0

    .line 415
    :try_start_1
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 416
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 417
    const-string v2, "card_name"

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 418
    const-string p1, "last4"

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 419
    const-string p1, "bill_day"

    const/16 v2, 0x1c

    invoke-static {v2, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/4 v2, 0x1

    invoke-static {v2, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {v1, p1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 420
    const-string p1, "active"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {v1, p1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 421
    const-string p1, "created_at"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {v1, p1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 422
    const-string p1, "credit_cards"

    const/4 p3, 0x0

    invoke-virtual {v0, p1, p3, v1}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v1

    .line 423
    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-lez p1, :cond_7c

    if-eqz p2, :cond_7c

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_7c

    .line 424
    new-instance p1, Landroid/content/ContentValues;

    invoke-direct {p1}, Landroid/content/ContentValues;-><init>()V

    .line 425
    const-string p3, "card_id"

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {p1, p3, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 426
    const-string p3, "card_spends"

    const-string v3, "card_id = 0 AND card_last4 = ?"

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p3, p1, v3, p2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_7c
    .catchall {:try_start_1 .. :try_end_7c} :catchall_7e

    .line 428
    :cond_7c
    monitor-exit p0

    return-wide v1

    .line 414
    :catchall_7e
    move-exception p1

    :try_start_7f
    monitor-exit p0
    :try_end_80
    .catchall {:try_start_7f .. :try_end_80} :catchall_7e

    throw p1
.end method

.method public declared-synchronized addEmiLoan(Ljava/lang/String;Ljava/lang/String;DI)J
    .registers 9

    monitor-enter p0

    .line 222
    :try_start_1
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 223
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 224
    const-string v2, "loan_name"

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 225
    const-string p1, "loan_number"

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 226
    const-string p1, "expected_amount"

    invoke-static {p3, p4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 227
    const-string p1, "due_day"

    const/16 p2, 0x1f

    invoke-static {p2, p5}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 p3, 0x1

    invoke-static {p3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 228
    const-string p1, "active"

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 229
    const-string p1, "created_at"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 230
    const-string p1, "emi_loans"

    const/4 p2, 0x0

    invoke-virtual {v0, p1, p2, v1}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p1
    :try_end_56
    .catchall {:try_start_1 .. :try_end_56} :catchall_58

    monitor-exit p0

    return-wide p1

    .line 221
    :catchall_58
    move-exception p1

    :try_start_59
    monitor-exit p0
    :try_end_5a
    .catchall {:try_start_59 .. :try_end_5a} :catchall_58

    throw p1
.end method

.method public declared-synchronized deleteCardSpend(J)V
    .registers 6

    monitor-enter p0

    .line 446
    :try_start_1
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 447
    const-string v1, "card_spends"

    const-string v2, "id = ?"

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, v2, p1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_16

    .line 448
    monitor-exit p0

    return-void

    .line 445
    :catchall_16
    move-exception p1

    :try_start_17
    monitor-exit p0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public declared-synchronized deleteCardSpends(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    .line 451
    if-eqz p1, :cond_42

    :try_start_3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    goto :goto_42

    .line 452
    :cond_a
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 453
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_3f

    .line 455
    :try_start_11
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_15
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_31

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 456
    const-string v2, "card_spends"

    const-string v3, "id = ?"

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v3, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 457
    goto :goto_15

    .line 458
    :cond_31
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_34
    .catchall {:try_start_11 .. :try_end_34} :catchall_3a

    .line 460
    :try_start_34
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_37
    .catchall {:try_start_34 .. :try_end_37} :catchall_3f

    .line 461
    nop

    .line 462
    monitor-exit p0

    return-void

    .line 460
    :catchall_3a
    move-exception p1

    :try_start_3b
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 461
    throw p1

    .line 450
    :catchall_3f
    move-exception p1

    monitor-exit p0
    :try_end_41
    .catchall {:try_start_3b .. :try_end_41} :catchall_3f

    throw p1

    .line 451
    :cond_42
    :goto_42
    monitor-exit p0

    return-void
.end method

.method public declared-synchronized deleteCreditCard(JLjava/lang/String;)V
    .registers 8

    monitor-enter p0

    .line 439
    :try_start_1
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 440
    const-string v1, "card_spends"

    const-string v2, "card_id = ? OR (card_last4 != \'\' AND card_last4 = ?)"

    .line 441
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    if-nez p3, :cond_11

    const-string p3, ""

    :cond_11
    filled-new-array {v3, p3}, [Ljava/lang/String;

    move-result-object p3

    .line 440
    invoke-virtual {v0, v1, v2, p3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 442
    const-string p3, "credit_cards"

    const-string v1, "id = ?"

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p3, v1, p1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_27
    .catchall {:try_start_1 .. :try_end_27} :catchall_29

    .line 443
    monitor-exit p0

    return-void

    .line 438
    :catchall_29
    move-exception p1

    :try_start_2a
    monitor-exit p0
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_29

    throw p1
.end method

.method public declared-synchronized deleteCreditCards(Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    .line 465
    if-eqz p1, :cond_5e

    :try_start_3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    goto :goto_5e

    .line 466
    :cond_a
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 467
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_5b

    .line 469
    :try_start_11
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_15
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    .line 470
    const-string v2, "card_spends"

    const-string v3, "card_id = ? OR (card_last4 != \'\' AND card_last4 = ?)"

    iget-wide v4, v1, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->id:J

    .line 471
    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->last4:Ljava/lang/String;

    if-nez v5, :cond_32

    const-string v5, ""

    goto :goto_34

    :cond_32
    iget-object v5, v1, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->last4:Ljava/lang/String;

    :goto_34
    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    .line 470
    invoke-virtual {v0, v2, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 472
    const-string v2, "credit_cards"

    const-string v3, "id = ?"

    iget-wide v4, v1, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->id:J

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v3, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 473
    goto :goto_15

    .line 474
    :cond_4d
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_50
    .catchall {:try_start_11 .. :try_end_50} :catchall_56

    .line 476
    :try_start_50
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_53
    .catchall {:try_start_50 .. :try_end_53} :catchall_5b

    .line 477
    nop

    .line 478
    monitor-exit p0

    return-void

    .line 476
    :catchall_56
    move-exception p1

    :try_start_57
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 477
    throw p1

    .line 464
    :catchall_5b
    move-exception p1

    monitor-exit p0
    :try_end_5d
    .catchall {:try_start_57 .. :try_end_5d} :catchall_5b

    throw p1

    .line 465
    :cond_5e
    :goto_5e
    monitor-exit p0

    return-void
.end method

.method public declared-synchronized deleteEmiLoan(J)V
    .registers 7

    monitor-enter p0

    .line 234
    :try_start_1
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 235
    const-string v1, "emi_payments"

    const-string v2, "loan_id = ?"

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 236
    const-string v1, "emi_loans"

    const-string v2, "id = ?"

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, v2, p1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_25

    .line 237
    monitor-exit p0

    return-void

    .line 233
    :catchall_25
    move-exception p1

    :try_start_26
    monitor-exit p0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_25

    throw p1
.end method

.method public declared-synchronized deleteEmiLoans(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    .line 362
    if-eqz p1, :cond_51

    :try_start_3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    goto :goto_51

    .line 363
    :cond_a
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 364
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_4e

    .line 366
    :try_start_11
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_15
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 367
    const-string v2, "emi_payments"

    const-string v3, "loan_id = ?"

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v2, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 368
    const-string v2, "emi_loans"

    const-string v3, "id = ?"

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v3, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 369
    goto :goto_15

    .line 370
    :cond_40
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_43
    .catchall {:try_start_11 .. :try_end_43} :catchall_49

    .line 372
    :try_start_43
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_46
    .catchall {:try_start_43 .. :try_end_46} :catchall_4e

    .line 373
    nop

    .line 374
    monitor-exit p0

    return-void

    .line 372
    :catchall_49
    move-exception p1

    :try_start_4a
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 373
    throw p1

    .line 361
    :catchall_4e
    move-exception p1

    monitor-exit p0
    :try_end_50
    .catchall {:try_start_4a .. :try_end_50} :catchall_4e

    throw p1

    .line 362
    :cond_51
    :goto_51
    monitor-exit p0

    return-void
.end method

.method public declared-synchronized deleteEmiPayment(J)V
    .registers 6

    monitor-enter p0

    .line 240
    :try_start_1
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 241
    const-string v1, "emi_payments"

    const-string v2, "id = ?"

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, v2, p1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_16

    .line 242
    monitor-exit p0

    return-void

    .line 239
    :catchall_16
    move-exception p1

    :try_start_17
    monitor-exit p0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public declared-synchronized deleteEmiPayments(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    .line 348
    if-eqz p1, :cond_42

    :try_start_3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    goto :goto_42

    .line 349
    :cond_a
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 350
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_3f

    .line 352
    :try_start_11
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_15
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_31

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 353
    const-string v2, "emi_payments"

    const-string v3, "id = ?"

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v3, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 354
    goto :goto_15

    .line 355
    :cond_31
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_34
    .catchall {:try_start_11 .. :try_end_34} :catchall_3a

    .line 357
    :try_start_34
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_37
    .catchall {:try_start_34 .. :try_end_37} :catchall_3f

    .line 358
    nop

    .line 359
    monitor-exit p0

    return-void

    .line 357
    :catchall_3a
    move-exception p1

    :try_start_3b
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 358
    throw p1

    .line 347
    :catchall_3f
    move-exception p1

    monitor-exit p0
    :try_end_41
    .catchall {:try_start_3b .. :try_end_41} :catchall_3f

    throw p1

    .line 348
    :cond_42
    :goto_42
    monitor-exit p0

    return-void
.end method

.method public declared-synchronized getAllCreditCards()Ljava/util/List;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 489
    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 490
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 491
    const-string v2, "SELECT id, card_name, last4, bill_day, active FROM credit_cards ORDER BY id DESC"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_7e

    .line 493
    :goto_11
    :try_start_11
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_71

    .line 494
    new-instance v2, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    invoke-direct {v2}, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;-><init>()V

    .line 495
    const/4 v3, 0x0

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    iput-wide v4, v2, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->id:J

    .line 496
    const/4 v4, 0x1

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v2, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->cardName:Ljava/lang/String;

    .line 497
    const/4 v5, 0x2

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v2, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->last4:Ljava/lang/String;

    .line 498
    const/4 v5, 0x3

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    iput v5, v2, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->billDay:I

    .line 499
    const/4 v5, 0x4

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    if-ne v5, v4, :cond_40

    goto :goto_41

    :cond_40
    move v4, v3

    :goto_41
    iput-boolean v4, v2, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->active:Z

    .line 500
    iget v4, v2, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->billDay:I

    invoke-static {v4, v3}, Lcom/khatapulse/app/pulse/PulseDatabase;->getBillingCycle(II)Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;

    move-result-object v3

    .line 501
    iget-wide v5, v2, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->id:J

    iget-object v7, v2, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->last4:Ljava/lang/String;

    iget-wide v8, v3, Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;->startMs:J

    iget-wide v10, v3, Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;->endMs:J
    :try_end_51
    .catchall {:try_start_11 .. :try_end_51} :catchall_78

    move-object v4, p0

    :try_start_52
    invoke-virtual/range {v4 .. v11}, Lcom/khatapulse/app/pulse/PulseDatabase;->getCardCycleTotal(JLjava/lang/String;JJ)D

    move-result-wide v5
    :try_end_56
    .catchall {:try_start_52 .. :try_end_56} :catchall_6f

    :try_start_56
    iput-wide v5, v2, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->cycleTotal:D

    .line 502
    iget-wide v8, v2, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->id:J

    iget-object v10, v2, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->last4:Ljava/lang/String;

    iget-wide v11, v3, Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;->startMs:J

    iget-wide v13, v3, Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;->endMs:J
    :try_end_60
    .catchall {:try_start_56 .. :try_end_60} :catchall_78

    move-object v7, p0

    :try_start_61
    invoke-virtual/range {v7 .. v14}, Lcom/khatapulse/app/pulse/PulseDatabase;->getPendingReasonCountForCard(JLjava/lang/String;JJ)I

    move-result v3
    :try_end_65
    .catchall {:try_start_61 .. :try_end_65} :catchall_6c

    move-object v4, v7

    :try_start_66
    iput v3, v2, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->pendingReasonCount:I

    .line 503
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_6b
    .catchall {:try_start_66 .. :try_end_6b} :catchall_6f

    .line 504
    goto :goto_11

    .line 506
    :catchall_6c
    move-exception v0

    move-object v4, v7

    goto :goto_7a

    :catchall_6f
    move-exception v0

    goto :goto_7a

    :cond_71
    move-object v4, p0

    :try_start_72
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_75
    .catchall {:try_start_72 .. :try_end_75} :catchall_82

    .line 507
    nop

    .line 508
    monitor-exit p0

    return-object v0

    .line 506
    :catchall_78
    move-exception v0

    move-object v4, p0

    :goto_7a
    :try_start_7a
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 507
    throw v0

    .line 488
    :catchall_7e
    move-exception v0

    move-object v4, p0

    :goto_80
    monitor-exit p0
    :try_end_81
    .catchall {:try_start_7a .. :try_end_81} :catchall_82

    throw v0

    :catchall_82
    move-exception v0

    goto :goto_80
.end method

.method public declared-synchronized getAllEmiLoans()Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 253
    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 254
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/khatapulse/app/pulse/PulseDatabase;->toYearMonth(J)Ljava/lang/String;

    move-result-object v1

    .line 255
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 256
    const-string v3, "SELECT id, loan_name, loan_number, expected_amount, due_day, active FROM emi_loans ORDER BY due_day ASC, id DESC"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_bb

    .line 258
    :goto_19
    :try_start_19
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_b0

    .line 259
    new-instance v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    invoke-direct {v4}, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;-><init>()V

    .line 260
    const/4 v5, 0x0

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    iput-wide v6, v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->id:J

    .line 261
    const/4 v6, 0x1

    invoke-interface {v3, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->loanName:Ljava/lang/String;

    .line 262
    const/4 v7, 0x2

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->loanNumber:Ljava/lang/String;

    .line 263
    const/4 v7, 0x3

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v7

    iput-wide v7, v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->expectedAmount:D

    .line 264
    const/4 v7, 0x4

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    iput v7, v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->dueDay:I

    .line 265
    const/4 v7, 0x5

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    if-ne v7, v6, :cond_50

    move v7, v6

    goto :goto_51

    :cond_50
    move v7, v5

    :goto_51
    iput-boolean v7, v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->active:Z

    .line 267
    const-string v7, "SELECT amount, paid_at FROM emi_payments WHERE loan_id = ? AND year_month = ? ORDER BY paid_at DESC LIMIT 1"

    iget-wide v8, v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->id:J

    .line 269
    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v8

    filled-new-array {v8, v1}, [Ljava/lang/String;

    move-result-object v8

    .line 267
    invoke-virtual {v2, v7, v8}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7
    :try_end_63
    .catchall {:try_start_19 .. :try_end_63} :catchall_b6

    .line 271
    :try_start_63
    invoke-interface {v7}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v8

    if-eqz v8, :cond_77

    .line 272
    iput-boolean v6, v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->paidThisMonth:Z

    .line 273
    invoke-interface {v7, v5}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v8

    iput-wide v8, v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->lastPaidAmount:D

    .line 274
    invoke-interface {v7, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    iput-wide v8, v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->lastPaidAt:J
    :try_end_77
    .catchall {:try_start_63 .. :try_end_77} :catchall_ab

    .line 277
    :cond_77
    :try_start_77
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    .line 278
    nop

    .line 280
    const-string v7, "SELECT COUNT(*), COALESCE(SUM(amount), 0) FROM emi_payments WHERE loan_id = ?"

    iget-wide v8, v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->id:J

    .line 282
    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    .line 280
    invoke-virtual {v2, v7, v8}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7
    :try_end_8b
    .catchall {:try_start_77 .. :try_end_8b} :catchall_b6

    .line 284
    :try_start_8b
    invoke-interface {v7}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v8

    if-eqz v8, :cond_9d

    .line 285
    invoke-interface {v7, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    iput v5, v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->totalPaidCount:I

    .line 286
    invoke-interface {v7, v6}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v5

    iput-wide v5, v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->totalPaidAmount:D
    :try_end_9d
    .catchall {:try_start_8b .. :try_end_9d} :catchall_a6

    .line 289
    :cond_9d
    :try_start_9d
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    .line 290
    nop

    .line 291
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 292
    goto/16 :goto_19

    .line 289
    :catchall_a6
    move-exception v0

    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    .line 290
    throw v0

    .line 277
    :catchall_ab
    move-exception v0

    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    .line 278
    throw v0
    :try_end_b0
    .catchall {:try_start_9d .. :try_end_b0} :catchall_b6

    .line 294
    :cond_b0
    :try_start_b0
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_b3
    .catchall {:try_start_b0 .. :try_end_b3} :catchall_bb

    .line 295
    nop

    .line 296
    monitor-exit p0

    return-object v0

    .line 294
    :catchall_b6
    move-exception v0

    :try_start_b7
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 295
    throw v0

    .line 252
    :catchall_bb
    move-exception v0

    monitor-exit p0
    :try_end_bd
    .catchall {:try_start_b7 .. :try_end_bd} :catchall_bb

    throw v0
.end method

.method public declared-synchronized getCardCycleTotal(JLjava/lang/String;JJ)D
    .registers 10

    monitor-enter p0

    .line 512
    :try_start_1
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 513
    const-string v1, "SELECT COALESCE(SUM(amount), 0) FROM card_spends WHERE (card_id = ? OR (card_last4 != \'\' AND card_last4 = ?)) AND spent_at >= ? AND spent_at < ?"

    .line 515
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    if-nez p3, :cond_f

    const-string p3, ""

    :cond_f
    invoke-static {p4, p5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-static {p6, p7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p4

    filled-new-array {p1, p3, p2, p4}, [Ljava/lang/String;

    move-result-object p1

    .line 513
    invoke-virtual {v0, v1, p1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_1f
    .catchall {:try_start_1 .. :try_end_1f} :catchall_3c

    .line 517
    :try_start_1f
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p2

    if-eqz p2, :cond_2f

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide p2
    :try_end_2a
    .catchall {:try_start_1f .. :try_end_2a} :catchall_37

    .line 520
    :try_start_2a
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_3c

    .line 517
    monitor-exit p0

    return-wide p2

    .line 518
    :cond_2f
    nop

    .line 520
    :try_start_30
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_3c

    .line 518
    monitor-exit p0

    const-wide/16 p1, 0x0

    return-wide p1

    .line 520
    :catchall_37
    move-exception p2

    :try_start_38
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 521
    throw p2

    .line 511
    :catchall_3c
    move-exception p1

    monitor-exit p0
    :try_end_3e
    .catchall {:try_start_38 .. :try_end_3e} :catchall_3c

    throw p1
.end method

.method public declared-synchronized getCardSpendsForCycle(JLjava/lang/String;JJ)Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            "JJ)",
            "Ljava/util/List<",
            "Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 538
    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 539
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 540
    const-string v2, "SELECT s.id, s.card_id, c.card_name, s.card_last4, s.amount, s.merchant, s.reason, s.spent_at, s.source, s.sms_snippet FROM card_spends s LEFT JOIN credit_cards c ON s.card_id = c.id WHERE (s.card_id = ? OR (s.card_last4 != \'\' AND s.card_last4 = ?)) AND s.spent_at >= ? AND s.spent_at < ? ORDER BY s.spent_at DESC"

    .line 546
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    if-nez p3, :cond_14

    const-string p3, ""

    :cond_14
    invoke-static {p4, p5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-static {p6, p7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p4

    filled-new-array {p1, p3, p2, p4}, [Ljava/lang/String;

    move-result-object p1

    .line 540
    invoke-virtual {v1, v2, p1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_24
    .catchall {:try_start_1 .. :try_end_24} :catchall_86

    .line 548
    :goto_24
    :try_start_24
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-eqz p2, :cond_7b

    .line 549
    new-instance p2, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;

    invoke-direct {p2}, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;-><init>()V

    .line 550
    const/4 p3, 0x0

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide p3

    iput-wide p3, p2, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->id:J

    .line 551
    const/4 p3, 0x1

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide p3

    iput-wide p3, p2, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->cardId:J

    .line 552
    const/4 p3, 0x2

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p2, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->cardName:Ljava/lang/String;

    .line 553
    const/4 p3, 0x3

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p2, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->cardLast4:Ljava/lang/String;

    .line 554
    const/4 p3, 0x4

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide p3

    iput-wide p3, p2, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->amount:D

    .line 555
    const/4 p3, 0x5

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p2, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->merchant:Ljava/lang/String;

    .line 556
    const/4 p3, 0x6

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p2, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->reason:Ljava/lang/String;

    .line 557
    const/4 p3, 0x7

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide p3

    iput-wide p3, p2, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->spentAt:J

    .line 558
    const/16 p3, 0x8

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p2, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->source:Ljava/lang/String;

    .line 559
    const/16 p3, 0x9

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p2, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->smsSnippet:Ljava/lang/String;

    .line 560
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_7a
    .catchall {:try_start_24 .. :try_end_7a} :catchall_81

    .line 561
    goto :goto_24

    .line 563
    :cond_7b
    :try_start_7b
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_7e
    .catchall {:try_start_7b .. :try_end_7e} :catchall_86

    .line 564
    nop

    .line 565
    monitor-exit p0

    return-object v0

    .line 563
    :catchall_81
    move-exception p2

    :try_start_82
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 564
    throw p2

    .line 537
    :catchall_86
    move-exception p1

    monitor-exit p0
    :try_end_88
    .catchall {:try_start_82 .. :try_end_88} :catchall_86

    throw p1
.end method

.method public declared-synchronized getCreditCardById(J)Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;
    .registers 7

    monitor-enter p0

    .line 481
    :try_start_1
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getAllCreditCards()Ljava/util/List;

    move-result-object v0

    .line 482
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    .line 483
    iget-wide v2, v1, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->id:J
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_21

    cmp-long v2, v2, p1

    if-nez v2, :cond_1d

    monitor-exit p0

    return-object v1

    .line 484
    :cond_1d
    goto :goto_9

    .line 485
    :cond_1e
    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    .line 480
    :catchall_21
    move-exception p1

    :try_start_22
    monitor-exit p0
    :try_end_23
    .catchall {:try_start_22 .. :try_end_23} :catchall_21

    throw p1
.end method

.method public declared-synchronized getEmiLoanById(J)Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;
    .registers 7

    monitor-enter p0

    .line 245
    :try_start_1
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getAllEmiLoans()Ljava/util/List;

    move-result-object v0

    .line 246
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    .line 247
    iget-wide v2, v1, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->id:J
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_21

    cmp-long v2, v2, p1

    if-nez v2, :cond_1d

    monitor-exit p0

    return-object v1

    .line 248
    :cond_1d
    goto :goto_9

    .line 249
    :cond_1e
    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    .line 244
    :catchall_21
    move-exception p1

    :try_start_22
    monitor-exit p0
    :try_end_23
    .catchall {:try_start_22 .. :try_end_23} :catchall_21

    throw p1
.end method

.method public declared-synchronized getPaymentsForLoan(J)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 377
    :try_start_1
    const-string v0, "WHERE p.loan_id = ?"

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0xc8

    invoke-direct {p0, v0, p1, p2}, Lcom/khatapulse/app/pulse/PulseDatabase;->queryEmiPayments(Ljava/lang/String;[Ljava/lang/String;I)Ljava/util/List;

    move-result-object p1
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_13

    monitor-exit p0

    return-object p1

    .line 377
    :catchall_13
    move-exception p1

    :try_start_14
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_13

    throw p1
.end method

.method public declared-synchronized getPendingReasonCount()I
    .registers 4

    monitor-enter p0

    .line 624
    :try_start_1
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 625
    const-string v1, "SELECT COUNT(*) FROM card_spends WHERE reason IS NULL OR TRIM(reason) = \'\'"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_27

    .line 627
    :try_start_c
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1c

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v1
    :try_end_17
    .catchall {:try_start_c .. :try_end_17} :catchall_22

    .line 630
    :try_start_17
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_27

    .line 627
    monitor-exit p0

    return v1

    .line 628
    :cond_1c
    nop

    .line 630
    :try_start_1d
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_27

    .line 628
    monitor-exit p0

    return v2

    .line 630
    :catchall_22
    move-exception v1

    :try_start_23
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 631
    throw v1

    .line 623
    :catchall_27
    move-exception v0

    monitor-exit p0
    :try_end_29
    .catchall {:try_start_23 .. :try_end_29} :catchall_27

    throw v0
.end method

.method public declared-synchronized getPendingReasonCountForCard(JLjava/lang/String;JJ)I
    .registers 10

    monitor-enter p0

    .line 525
    :try_start_1
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 526
    const-string v1, "SELECT COUNT(*) FROM card_spends WHERE (card_id = ? OR (card_last4 != \'\' AND card_last4 = ?)) AND spent_at >= ? AND spent_at < ? AND (reason IS NULL OR TRIM(reason) = \'\')"

    .line 528
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    if-nez p3, :cond_f

    const-string p3, ""

    :cond_f
    invoke-static {p4, p5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-static {p6, p7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p4

    filled-new-array {p1, p3, p2, p4}, [Ljava/lang/String;

    move-result-object p1

    .line 526
    invoke-virtual {v0, v1, p1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_1f
    .catchall {:try_start_1 .. :try_end_1f} :catchall_3a

    .line 530
    :try_start_1f
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p2

    const/4 p3, 0x0

    if-eqz p2, :cond_2f

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getInt(I)I

    move-result p2
    :try_end_2a
    .catchall {:try_start_1f .. :try_end_2a} :catchall_35

    .line 533
    :try_start_2a
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_3a

    .line 530
    monitor-exit p0

    return p2

    .line 531
    :cond_2f
    nop

    .line 533
    :try_start_30
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_3a

    .line 531
    monitor-exit p0

    return p3

    .line 533
    :catchall_35
    move-exception p2

    :try_start_36
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 534
    throw p2

    .line 524
    :catchall_3a
    move-exception p1

    monitor-exit p0
    :try_end_3c
    .catchall {:try_start_36 .. :try_end_3c} :catchall_3a

    throw p1
.end method

.method public declared-synchronized getRecentEmiPayments(I)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 381
    :try_start_1
    const-string v0, ""

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, p1}, Lcom/khatapulse/app/pulse/PulseDatabase;->queryEmiPayments(Ljava/lang/String;[Ljava/lang/String;I)Ljava/util/List;

    move-result-object p1
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    monitor-exit p0

    return-object p1

    .line 381
    :catchall_a
    move-exception p1

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw p1
.end method

.method public declared-synchronized hasEmiPaymentForMonth(JLjava/lang/String;)Z
    .registers 6

    monitor-enter p0

    .line 300
    :try_start_1
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 301
    const-string v1, "SELECT 1 FROM emi_payments WHERE loan_id = ? AND year_month = ? LIMIT 1"

    .line 303
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1, p3}, [Ljava/lang/String;

    move-result-object p1

    .line 301
    invoke-virtual {v0, v1, p1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_21

    .line 305
    :try_start_13
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p2
    :try_end_17
    .catchall {:try_start_13 .. :try_end_17} :catchall_1c

    .line 307
    :try_start_17
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_21

    .line 305
    monitor-exit p0

    return p2

    .line 307
    :catchall_1c
    move-exception p2

    :try_start_1d
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 308
    throw p2

    .line 299
    :catchall_21
    move-exception p1

    monitor-exit p0
    :try_end_23
    .catchall {:try_start_1d .. :try_end_23} :catchall_21

    throw p1
.end method

.method public declared-synchronized isSmsProcessed(Ljava/lang/String;)Z
    .registers 4

    monitor-enter p0

    .line 200
    if-eqz p1, :cond_29

    :try_start_3
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    goto :goto_29

    .line 201
    :cond_a
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 202
    const-string v1, "SELECT 1 FROM processed_sms WHERE sms_hash = ? LIMIT 1"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_26

    .line 204
    :try_start_18
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0
    :try_end_1c
    .catchall {:try_start_18 .. :try_end_1c} :catchall_21

    .line 206
    :try_start_1c
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_1f
    .catchall {:try_start_1c .. :try_end_1f} :catchall_26

    .line 204
    monitor-exit p0

    return v0

    .line 206
    :catchall_21
    move-exception v0

    :try_start_22
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 207
    throw v0

    .line 199
    :catchall_26
    move-exception p1

    monitor-exit p0
    :try_end_28
    .catchall {:try_start_22 .. :try_end_28} :catchall_26

    throw p1

    .line 200
    :cond_29
    :goto_29
    monitor-exit p0

    const/4 p1, 0x0

    return p1
.end method

.method public declared-synchronized markSmsProcessed(Ljava/lang/String;)V
    .registers 6

    monitor-enter p0

    .line 211
    if-eqz p1, :cond_31

    :try_start_3
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    goto :goto_31

    .line 212
    :cond_a
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 213
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 214
    const-string v2, "sms_hash"

    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    const-string p1, "processed_at"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 216
    const-string p1, "processed_sms"

    const/4 v2, 0x0

    const/4 v3, 0x4

    invoke-virtual {v0, p1, v2, v1, v3}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_2e

    .line 217
    monitor-exit p0

    return-void

    .line 210
    :catchall_2e
    move-exception p1

    :try_start_2f
    monitor-exit p0
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_2e

    throw p1

    .line 211
    :cond_31
    :goto_31
    monitor-exit p0

    return-void
.end method

.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 3

    .line 94
    const-string v0, "CREATE TABLE emi_loans (id INTEGER PRIMARY KEY AUTOINCREMENT,loan_name TEXT NOT NULL,loan_number TEXT NOT NULL,expected_amount REAL NOT NULL DEFAULT 0,due_day INTEGER NOT NULL DEFAULT 5,active INTEGER NOT NULL DEFAULT 1,created_at INTEGER NOT NULL)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 103
    const-string v0, "CREATE TABLE emi_payments (id INTEGER PRIMARY KEY AUTOINCREMENT,loan_id INTEGER NOT NULL,amount REAL NOT NULL,paid_at INTEGER NOT NULL,year_month TEXT NOT NULL,sms_hash TEXT DEFAULT \'\',sms_snippet TEXT DEFAULT \'\',reason TEXT DEFAULT \'\',source TEXT NOT NULL DEFAULT \'MANUAL\',created_at INTEGER NOT NULL,FOREIGN KEY(loan_id) REFERENCES emi_loans(id) ON DELETE CASCADE)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 116
    const-string v0, "CREATE INDEX idx_emi_pay_loan_ym ON emi_payments(loan_id, year_month)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 118
    const-string v0, "CREATE TABLE credit_cards (id INTEGER PRIMARY KEY AUTOINCREMENT,card_name TEXT NOT NULL,last4 TEXT NOT NULL,bill_day INTEGER NOT NULL DEFAULT 1,active INTEGER NOT NULL DEFAULT 1,created_at INTEGER NOT NULL)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 126
    const-string v0, "CREATE TABLE card_spends (id INTEGER PRIMARY KEY AUTOINCREMENT,card_id INTEGER NOT NULL DEFAULT 0,card_last4 TEXT NOT NULL DEFAULT \'\',amount REAL NOT NULL,merchant TEXT DEFAULT \'\',reason TEXT DEFAULT \'\',spent_at INTEGER NOT NULL,sms_hash TEXT DEFAULT \'\',sms_snippet TEXT DEFAULT \'\',source TEXT NOT NULL DEFAULT \'MANUAL\',created_at INTEGER NOT NULL)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 139
    const-string v0, "CREATE INDEX idx_card_spends_time ON card_spends(spent_at DESC)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 141
    const-string v0, "CREATE TABLE processed_sms (sms_hash TEXT PRIMARY KEY,processed_at INTEGER NOT NULL)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 144
    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .registers 4

    .line 148
    const/4 p3, 0x2

    if-ge p2, p3, :cond_13

    .line 150
    :try_start_3
    const-string p2, "ALTER TABLE credit_cards ADD COLUMN bill_day INTEGER NOT NULL DEFAULT 1"

    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_8} :catch_9

    goto :goto_a

    .line 151
    :catch_9
    move-exception p2

    :goto_a
    nop

    .line 153
    :try_start_b
    const-string p2, "ALTER TABLE emi_payments ADD COLUMN reason TEXT DEFAULT \'\'"

    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_10} :catch_11

    goto :goto_12

    .line 154
    :catch_11
    move-exception p1

    :goto_12
    nop

    .line 156
    :cond_13
    return-void
.end method

.method public declared-synchronized recordCardSpend(JLjava/lang/String;DLjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)J
    .registers 22

    monitor-enter p0

    .line 570
    if-eqz p11, :cond_6a

    :try_start_3
    invoke-virtual/range {p11 .. p11}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6a

    .line 571
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 572
    const-string v1, "SELECT id FROM card_spends WHERE sms_hash = ? LIMIT 1"

    filled-new-array/range {p11 .. p11}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_e3

    .line 574
    :try_start_17
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2
    :try_end_1b
    .catchall {:try_start_17 .. :try_end_1b} :catchall_64

    const-wide/16 v3, -0x1

    if-eqz v2, :cond_24

    .line 576
    :try_start_1f
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_e3

    .line 574
    monitor-exit p0

    return-wide v3

    .line 576
    :cond_24
    :try_start_24
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 577
    nop

    .line 579
    const-wide/32 v1, 0x493e0

    sub-long v5, p8, v1

    .line 580
    add-long v1, p8, v1

    .line 581
    const-string v7, "SELECT id FROM card_spends WHERE source = \'AUTO_SMS\' AND ABS(amount - ?) < 0.01 AND spent_at >= ? AND spent_at <= ? AND (card_id = ? OR (card_last4 != \'\' AND card_last4 = ?)) LIMIT 1"

    .line 583
    invoke-static {p4, p5}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    .line 584
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    if-nez p3, :cond_46

    const-string v6, ""

    goto :goto_47

    :cond_46
    move-object v6, p3

    :goto_47
    filled-new-array {v8, v5, v1, v2, v6}, [Ljava/lang/String;

    move-result-object v1

    .line 581
    invoke-virtual {v0, v7, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_4f
    .catchall {:try_start_24 .. :try_end_4f} :catchall_e3

    .line 586
    :try_start_4f
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0
    :try_end_53
    .catchall {:try_start_4f .. :try_end_53} :catchall_5e

    if-eqz v0, :cond_5a

    .line 588
    :try_start_55
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_58
    .catchall {:try_start_55 .. :try_end_58} :catchall_e3

    .line 586
    monitor-exit p0

    return-wide v3

    .line 588
    :cond_5a
    :try_start_5a
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 589
    goto :goto_6a

    .line 588
    :catchall_5e
    move-exception v0

    move-object p1, v0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 589
    throw p1

    .line 576
    :catchall_64
    move-exception v0

    move-object p1, v0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 577
    throw p1

    .line 591
    :cond_6a
    :goto_6a
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 592
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 593
    const-string v2, "card_id"

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 594
    const-string p1, "card_last4"

    if-nez p3, :cond_82

    const-string p3, ""

    :cond_82
    invoke-virtual {v1, p1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 595
    const-string p1, "amount"

    invoke-static {p4, p5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 596
    const-string p1, "merchant"

    if-nez p6, :cond_94

    const-string p6, ""

    :cond_94
    invoke-virtual {v1, p1, p6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 597
    const-string p1, "reason"

    if-nez p7, :cond_9e

    const-string p2, ""

    goto :goto_a2

    :cond_9e
    invoke-virtual/range {p7 .. p7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    :goto_a2
    invoke-virtual {v1, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 598
    const-string p1, "spent_at"

    invoke-static/range {p8 .. p9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 599
    const-string p1, "source"

    move-object/from16 p2, p10

    invoke-virtual {v1, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 600
    const-string p1, "sms_hash"

    if-nez p11, :cond_bc

    const-string p2, ""

    goto :goto_be

    :cond_bc
    move-object/from16 p2, p11

    :goto_be
    invoke-virtual {v1, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 601
    const-string p1, "sms_snippet"

    if-nez p12, :cond_c8

    const-string p2, ""

    goto :goto_ca

    :cond_c8
    move-object/from16 p2, p12

    :goto_ca
    invoke-virtual {v1, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 602
    const-string p1, "created_at"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 603
    const-string p1, "card_spends"

    const/4 p2, 0x0

    invoke-virtual {v0, p1, p2, v1}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p1
    :try_end_e1
    .catchall {:try_start_5a .. :try_end_e1} :catchall_e3

    monitor-exit p0

    return-wide p1

    .line 569
    :catchall_e3
    move-exception v0

    move-object p1, v0

    :try_start_e5
    monitor-exit p0
    :try_end_e6
    .catchall {:try_start_e5 .. :try_end_e6} :catchall_e3

    throw p1
.end method

.method public declared-synchronized recordEmiPayment(JDJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)J
    .registers 15

    monitor-enter p0

    .line 312
    :try_start_1
    invoke-static {p5, p6}, Lcom/khatapulse/app/pulse/PulseDatabase;->toYearMonth(J)Ljava/lang/String;

    move-result-object v0

    .line 313
    const-string v1, "AUTO_SMS"

    invoke-virtual {v1, p7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-virtual {p0, p1, p2, v0}, Lcom/khatapulse/app/pulse/PulseDatabase;->hasEmiPaymentForMonth(JLjava/lang/String;)Z

    move-result v1
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_7b

    if-eqz v1, :cond_17

    .line 314
    monitor-exit p0

    const-wide/16 p1, -0x1

    return-wide p1

    .line 316
    :cond_17
    :try_start_17
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 317
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 318
    const-string v3, "loan_id"

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v2, v3, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 319
    const-string p1, "amount"

    invoke-static {p3, p4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-virtual {v2, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 320
    const-string p1, "paid_at"

    invoke-static {p5, p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v2, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 321
    const-string p1, "year_month"

    invoke-virtual {v2, p1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 322
    const-string p1, "source"

    invoke-virtual {v2, p1, p7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 323
    const-string p1, "reason"

    if-nez p8, :cond_4c

    const-string p2, ""

    goto :goto_50

    :cond_4c
    invoke-virtual {p8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    :goto_50
    invoke-virtual {v2, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 324
    const-string p1, "sms_hash"

    if-nez p9, :cond_59

    const-string p9, ""

    :cond_59
    invoke-virtual {v2, p1, p9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 325
    const-string p1, "sms_snippet"

    if-nez p10, :cond_62

    const-string p10, ""

    :cond_62
    invoke-virtual {v2, p1, p10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 326
    const-string p1, "created_at"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v2, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 327
    const-string p1, "emi_payments"

    const/4 p2, 0x0

    invoke-virtual {v1, p1, p2, v2}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p1
    :try_end_79
    .catchall {:try_start_17 .. :try_end_79} :catchall_7b

    monitor-exit p0

    return-wide p1

    .line 311
    :catchall_7b
    move-exception p1

    :try_start_7c
    monitor-exit p0
    :try_end_7d
    .catchall {:try_start_7c .. :try_end_7d} :catchall_7b

    throw p1
.end method

.method public declared-synchronized updateCardSpend(JDLjava/lang/String;Ljava/lang/String;J)V
    .registers 12

    monitor-enter p0

    .line 614
    :try_start_1
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 615
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 616
    const-string v2, "amount"

    invoke-static {p3, p4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p3

    invoke-virtual {v1, v2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 617
    const-string p3, "merchant"

    if-nez p5, :cond_1a

    const-string p4, ""

    goto :goto_1e

    :cond_1a
    invoke-virtual {p5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p4

    :goto_1e
    invoke-virtual {v1, p3, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 618
    const-string p3, "reason"

    if-nez p6, :cond_28

    const-string p4, ""

    goto :goto_2c

    :cond_28
    invoke-virtual {p6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p4

    :goto_2c
    invoke-virtual {v1, p3, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 619
    const-string p3, "spent_at"

    invoke-static {p7, p8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-virtual {v1, p3, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 620
    const-string p3, "card_spends"

    const-string p4, "id = ?"

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p3, v1, p4, p1}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_47
    .catchall {:try_start_1 .. :try_end_47} :catchall_49

    .line 621
    monitor-exit p0

    return-void

    .line 613
    :catchall_49
    move-exception p1

    :try_start_4a
    monitor-exit p0
    :try_end_4b
    .catchall {:try_start_4a .. :try_end_4b} :catchall_49

    throw p1
.end method

.method public declared-synchronized updateCreditCardBillDay(JI)V
    .registers 8

    monitor-enter p0

    .line 432
    :try_start_1
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 433
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 434
    const-string v2, "bill_day"

    const/16 v3, 0x1c

    invoke-static {v3, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/4 v3, 0x1

    invoke-static {v3, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {v1, v2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 435
    const-string p3, "credit_cards"

    const-string v2, "id = ?"

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p3, v1, v2, p1}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_2d
    .catchall {:try_start_1 .. :try_end_2d} :catchall_2f

    .line 436
    monitor-exit p0

    return-void

    .line 431
    :catchall_2f
    move-exception p1

    :try_start_30
    monitor-exit p0
    :try_end_31
    .catchall {:try_start_30 .. :try_end_31} :catchall_2f

    throw p1
.end method

.method public declared-synchronized updateEmiPayment(JDJLjava/lang/String;)V
    .registers 11

    monitor-enter p0

    .line 338
    :try_start_1
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 339
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 340
    const-string v2, "amount"

    invoke-static {p3, p4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p3

    invoke-virtual {v1, v2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 341
    const-string p3, "paid_at"

    invoke-static {p5, p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-virtual {v1, p3, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 342
    const-string p3, "year_month"

    invoke-static {p5, p6}, Lcom/khatapulse/app/pulse/PulseDatabase;->toYearMonth(J)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v1, p3, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 343
    const-string p3, "reason"

    if-nez p7, :cond_2c

    const-string p4, ""

    goto :goto_30

    :cond_2c
    invoke-virtual {p7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p4

    :goto_30
    invoke-virtual {v1, p3, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 344
    const-string p3, "emi_payments"

    const-string p4, "id = ?"

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p3, v1, p4, p1}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_42
    .catchall {:try_start_1 .. :try_end_42} :catchall_44

    .line 345
    monitor-exit p0

    return-void

    .line 337
    :catchall_44
    move-exception p1

    :try_start_45
    monitor-exit p0
    :try_end_46
    .catchall {:try_start_45 .. :try_end_46} :catchall_44

    throw p1
.end method

.method public declared-synchronized updateEmiPaymentReason(JLjava/lang/String;)V
    .registers 7

    monitor-enter p0

    .line 331
    :try_start_1
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 332
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 333
    const-string v2, "reason"

    if-nez p3, :cond_11

    const-string p3, ""

    goto :goto_15

    :cond_11
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    :goto_15
    invoke-virtual {v1, v2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 334
    const-string p3, "emi_payments"

    const-string v2, "id = ?"

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p3, v1, v2, p1}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_27
    .catchall {:try_start_1 .. :try_end_27} :catchall_29

    .line 335
    monitor-exit p0

    return-void

    .line 330
    :catchall_29
    move-exception p1

    :try_start_2a
    monitor-exit p0
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_29

    throw p1
.end method

.method public declared-synchronized updateSpendReason(JLjava/lang/String;)V
    .registers 7

    monitor-enter p0

    .line 607
    :try_start_1
    invoke-virtual {p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 608
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 609
    const-string v2, "reason"

    if-nez p3, :cond_11

    const-string p3, ""

    goto :goto_15

    :cond_11
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    :goto_15
    invoke-virtual {v1, v2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 610
    const-string p3, "card_spends"

    const-string v2, "id = ?"

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p3, v1, v2, p1}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_27
    .catchall {:try_start_1 .. :try_end_27} :catchall_29

    .line 611
    monitor-exit p0

    return-void

    .line 606
    :catchall_29
    move-exception p1

    :try_start_2a
    monitor-exit p0
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_29

    throw p1
.end method
