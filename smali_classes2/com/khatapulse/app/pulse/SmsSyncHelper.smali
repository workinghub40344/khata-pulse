.class public final Lcom/khatapulse/app/pulse/SmsSyncHelper;
.super Ljava/lang/Object;
.source "SmsSyncHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/khatapulse/app/pulse/SmsSyncHelper$SyncResult;
    }
.end annotation


# static fields
.field private static final AMOUNT_PATTERN:Ljava/util/regex/Pattern;

.field private static final BANK_TOKENS:[Ljava/lang/String;

.field private static final CARD_LAST4_PATTERN:Ljava/util/regex/Pattern;

.field private static final MERCHANT_PATTERN:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .registers 12

    .line 21
    const-string v0, "(?:rs\\.?|inr|\u20b9)\\s*([0-9,]+(?:\\.[0-9]{1,2})?)"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/khatapulse/app/pulse/SmsSyncHelper;->AMOUNT_PATTERN:Ljava/util/regex/Pattern;

    .line 24
    const-string v0, "(?:card(?:\\s+no\\.?)?|cc|ending(?:\\s+with)?|xx+)\\s*[-#*xX]*([0-9]{4})"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/khatapulse/app/pulse/SmsSyncHelper;->CARD_LAST4_PATTERN:Ljava/util/regex/Pattern;

    .line 27
    const-string v0, "(?:\\bat|\\btowards)\\s+([A-Za-z0-9 &._*:/-]{2,45})"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/khatapulse/app/pulse/SmsSyncHelper;->MERCHANT_PATTERN:Ljava/util/regex/Pattern;

    .line 31
    const-string v10, "amex"

    const-string v11, "au bank"

    const-string v1, "kotak"

    const-string v2, "axis"

    const-string v3, "hdfc"

    const-string v4, "icici"

    const-string v5, "sbi"

    const-string v6, "idfc"

    const-string v7, "indusind"

    const-string v8, "rbl"

    const-string v9, "yes bank"

    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/khatapulse/app/pulse/SmsSyncHelper;->BANK_TOKENS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static extractAmount(Ljava/lang/String;)D
    .registers 3

    .line 266
    sget-object v0, Lcom/khatapulse/app/pulse/SmsSyncHelper;->AMOUNT_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 267
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 269
    const/4 v0, 0x1

    :try_start_d
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, ","

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0
    :try_end_1d
    .catch Ljava/lang/NumberFormatException; {:try_start_d .. :try_end_1d} :catch_1e

    return-wide v0

    .line 270
    :catch_1e
    move-exception p0

    .line 272
    :cond_1f
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private static extractCardLast4(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 276
    sget-object v0, Lcom/khatapulse/app/pulse/SmsSyncHelper;->CARD_LAST4_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 277
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 278
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 280
    :cond_12
    const-string p0, ""

    return-object p0
.end method

.method private static extractMerchant(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 284
    sget-object v0, Lcom/khatapulse/app/pulse/SmsSyncHelper;->MERCHANT_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 285
    :goto_6
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_69

    .line 286
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 288
    const-string v3, "(?i)\\s+(?:avl|not you|on\\s+\\d{2}[-/]\\d{2}|on\\s+20\\d{2}).*$"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 289
    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_37

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v0

    const/4 v0, 0x0

    invoke-virtual {v1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 290
    :cond_37
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_68

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "kotak"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_68

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 291
    invoke-virtual {v1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "axis"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_68

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 292
    invoke-virtual {v1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "hdfc card"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_68

    .line 293
    return-object v1

    .line 295
    :cond_68
    goto :goto_6

    .line 296
    :cond_69
    return-object v1
.end method

.method private static findUniqueCardByBank(Ljava/util/List;Ljava/lang/String;)Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;"
        }
    .end annotation

    .line 204
    nop

    .line 205
    nop

    .line 206
    sget-object v0, Lcom/khatapulse/app/pulse/SmsSyncHelper;->BANK_TOKENS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v5, v2

    move v4, v3

    :goto_9
    if-ge v3, v1, :cond_42

    aget-object v6, v0, v3

    .line 207
    invoke-virtual {p1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_14

    goto :goto_3f

    .line 208
    :cond_14
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_18
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3f

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    .line 209
    iget-boolean v9, v8, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->active:Z

    if-eqz v9, :cond_3e

    iget-object v9, v8, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->cardName:Ljava/lang/String;

    if-eqz v9, :cond_3e

    iget-object v9, v8, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->cardName:Ljava/lang/String;

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_3e

    .line 210
    nop

    .line 211
    add-int/lit8 v4, v4, 0x1

    move-object v5, v8

    .line 213
    :cond_3e
    goto :goto_18

    .line 206
    :cond_3f
    :goto_3f
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 215
    :cond_42
    const/4 p0, 0x1

    if-ne v4, p0, :cond_46

    move-object v2, v5

    :cond_46
    return-object v2
.end method

.method public static hasReadSmsPermission(Landroid/content/Context;)Z
    .registers 2

    .line 43
    nop

    .line 44
    const-string v0, "android.permission.READ_SMS"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_b

    const/4 p0, 0x1

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return p0
.end method

.method private static isActualEmiDebit(Ljava/lang/String;)Z
    .registers 5

    .line 219
    const-string v0, "reminder"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_82

    const-string v0, "upcoming"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_82

    const-string v0, "please pay"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1b

    goto/16 :goto_82

    .line 222
    :cond_1b
    const-string v0, "debited"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_47

    .line 223
    const-string v0, "deducted"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_47

    .line 224
    const-string v0, "paid"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_47

    .line 225
    const-string v0, "received"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_47

    .line 226
    const-string v0, "successful"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_45

    goto :goto_47

    :cond_45
    move v0, v1

    goto :goto_48

    :cond_47
    :goto_47
    move v0, v2

    .line 227
    :goto_48
    const-string v3, "emi"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7b

    .line 228
    const-string v3, "loan"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7b

    .line 229
    const-string v3, "nach"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7b

    .line 230
    const-string v3, "ecs"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7b

    .line 231
    const-string v3, "auto-debit"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7b

    .line 232
    const-string v3, "autodebit"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_79

    goto :goto_7b

    :cond_79
    move p0, v1

    goto :goto_7c

    :cond_7b
    :goto_7b
    move p0, v2

    .line 233
    :goto_7c
    if-eqz v0, :cond_81

    if-eqz p0, :cond_81

    move v1, v2

    :cond_81
    return v1

    .line 220
    :cond_82
    :goto_82
    return v1
.end method

.method private static isCardSpendContext(Ljava/lang/String;)Z
    .registers 5

    .line 237
    const-string v0, "debit card"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_ca

    .line 238
    const-string v0, "payment received"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ca

    .line 239
    const-string v0, "thank you for payment"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ca

    .line 240
    const-string v0, "credited to your"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ca

    .line 241
    const-string v0, "declined"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ca

    .line 242
    const-string v0, "reversed"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ca

    .line 243
    const-string v0, "refund"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ca

    .line 244
    const-string v0, "cashback"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ca

    .line 245
    const-string v0, "statement for"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ca

    .line 246
    const-string v0, "total due"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ca

    .line 247
    const-string v0, "min due"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ca

    .line 248
    const-string v0, "limit options"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ca

    .line 249
    const-string v0, "has been generated"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6b

    goto/16 :goto_ca

    .line 252
    :cond_6b
    const-string v0, "credit card"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_9f

    .line 253
    const-string v0, "bank card"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9f

    .line 254
    const-string v0, "card xx"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9f

    .line 255
    const-string v0, "card no"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9f

    .line 256
    const-string v0, "card ending"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9f

    .line 257
    const-string v0, "cc "

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9d

    goto :goto_9f

    :cond_9d
    move v0, v1

    goto :goto_a0

    :cond_9f
    :goto_9f
    move v0, v2

    .line 258
    :goto_a0
    const-string v3, "spent"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c3

    .line 259
    const-string v3, "debited"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c3

    .line 260
    const-string v3, "txn"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c3

    .line 261
    const-string v3, "purchase"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_c1

    goto :goto_c3

    :cond_c1
    move p0, v1

    goto :goto_c4

    :cond_c3
    :goto_c3
    move p0, v2

    .line 262
    :goto_c4
    if-eqz v0, :cond_c9

    if-eqz p0, :cond_c9

    move v1, v2

    :cond_c9
    return v1

    .line 250
    :cond_ca
    :goto_ca
    return v1
.end method

.method public static processSmsText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JZ)I
    .registers 35

    .line 86
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const/4 v2, 0x0

    if-eqz v1, :cond_34b

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_15

    move/from16 v25, v2

    goto/16 :goto_34d

    .line 89
    :cond_15
    const-string v3, "\\s+"

    const-string v4, " "

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 90
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 91
    const-string v5, ""

    if-nez v0, :cond_2d

    move-object v0, v5

    goto :goto_33

    :cond_2d
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 94
    :goto_33
    const-string v6, "otp"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_348

    .line 95
    const-string v6, "one time password"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_345

    .line 96
    const-string v6, "verification code"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_342

    .line 97
    const-string v6, "emi reminder"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_33f

    .line 98
    const-string v6, "maintain balance"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_33c

    .line 99
    const-string v6, "click & pay"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_339

    .line 100
    const-string v6, "is due on"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_336

    .line 101
    const-string v6, "due in "

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_77

    move/from16 v25, v2

    goto/16 :goto_34a

    .line 105
    :cond_77
    const-wide/32 v6, 0xea60

    div-long v6, p3, v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "|"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/khatapulse/app/pulse/SmsSyncHelper;->sha256(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    .line 106
    invoke-static/range {p0 .. p0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getInstance(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseDatabase;

    move-result-object v7

    .line 108
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v8, 0x8c

    if-le v6, v8, :cond_c5

    invoke-virtual {v1, v2, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "..."

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object/from16 v17, v6

    goto :goto_c7

    :cond_c5
    move-object/from16 v17, v1

    .line 109
    :goto_c7
    invoke-static {v1}, Lcom/khatapulse/app/pulse/SmsSyncHelper;->extractAmount(Ljava/lang/String;)D

    move-result-wide v18

    .line 112
    invoke-virtual {v7}, Lcom/khatapulse/app/pulse/PulseDatabase;->getAllEmiLoans()Ljava/util/List;

    move-result-object v6

    .line 113
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v8

    const/16 v20, 0x1

    const-wide/16 v21, 0x0

    const-wide/16 v23, 0x0

    if-nez v8, :cond_1fa

    invoke-static {v3}, Lcom/khatapulse/app/pulse/SmsSyncHelper;->isActualEmiDebit(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1fa

    .line 114
    const-string v8, "[^A-Za-z0-9]"

    invoke-virtual {v1, v8, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    .line 115
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_f1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_1f2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    .line 116
    iget-boolean v11, v10, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->active:Z

    if-eqz v11, :cond_1e2

    iget-object v11, v10, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->loanNumber:Ljava/lang/String;

    if-nez v11, :cond_106

    goto :goto_f1

    .line 117
    :cond_106
    iget-object v11, v10, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->loanNumber:Ljava/lang/String;

    invoke-virtual {v11, v8, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v11, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    .line 118
    nop

    .line 119
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    const/4 v13, 0x4

    if-lt v12, v13, :cond_135

    .line 120
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    sub-int/2addr v12, v13

    invoke-virtual {v11, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    .line 121
    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_132

    invoke-virtual {v3, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_130

    goto :goto_132

    :cond_130
    move v11, v2

    goto :goto_136

    :cond_132
    :goto_132
    move/from16 v11, v20

    goto :goto_136

    .line 119
    :cond_135
    move v11, v2

    .line 124
    :goto_136
    nop

    .line 125
    if-nez v11, :cond_183

    const-string v12, "nach"

    invoke-virtual {v3, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_157

    const-string v12, "ecs"

    invoke-virtual {v3, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_157

    const-string v12, "emi"

    invoke-virtual {v3, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_152

    goto :goto_157

    :cond_152
    move/from16 v25, v2

    move-object/from16 p2, v3

    goto :goto_187

    :cond_157
    :goto_157
    cmpl-double v12, v18, v23

    if-lez v12, :cond_183

    iget-wide v12, v10, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->expectedAmount:D

    cmpl-double v12, v12, v23

    if-lez v12, :cond_183

    .line 127
    iget-wide v12, v10, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->expectedAmount:D

    sub-double v12, v18, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->abs(D)D

    move-result-wide v12

    .line 128
    iget-wide v14, v10, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->expectedAmount:D

    const-wide v25, 0x3fa999999999999aL    # 0.05

    mul-double v14, v14, v25

    move/from16 v25, v2

    move-object/from16 p2, v3

    const-wide/high16 v2, 0x4049000000000000L    # 50.0

    invoke-static {v2, v3, v14, v15}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    cmpg-double v2, v12, v2

    if-gtz v2, :cond_187

    .line 129
    move/from16 v2, v20

    goto :goto_189

    .line 125
    :cond_183
    move/from16 v25, v2

    move-object/from16 p2, v3

    .line 133
    :cond_187
    :goto_187
    move/from16 v2, v25

    :goto_189
    if-nez v11, :cond_194

    if-eqz v2, :cond_18e

    goto :goto_194

    :cond_18e
    move-object v10, v7

    move-object v3, v8

    move-object v2, v9

    move-object/from16 v7, v16

    goto :goto_1d7

    .line 134
    :cond_194
    :goto_194
    cmpl-double v2, v18, v23

    if-lez v2, :cond_19b

    move-wide/from16 v2, v18

    goto :goto_19d

    :cond_19b
    iget-wide v2, v10, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->expectedAmount:D

    .line 135
    :goto_19d
    cmpl-double v11, v2, v23

    if-lez v11, :cond_1d2

    .line 136
    iget-object v11, v10, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->loanName:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " Monthly EMI"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    .line 137
    iget-wide v10, v10, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->id:J

    const-string v14, "AUTO_SMS"

    move-wide/from16 v12, p3

    move-wide/from16 v27, v2

    move-object v3, v8

    move-object v2, v9

    move-wide v8, v10

    move-wide/from16 v10, v27

    invoke-virtual/range {v7 .. v17}, Lcom/khatapulse/app/pulse/PulseDatabase;->recordEmiPayment(JDJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v8

    .line 138
    move-object v10, v7

    move-object/from16 v7, v16

    invoke-virtual {v10, v7}, Lcom/khatapulse/app/pulse/PulseDatabase;->markSmsProcessed(Ljava/lang/String;)V

    .line 139
    cmp-long v8, v8, v21

    if-lez v8, :cond_1d7

    return v20

    .line 135
    :cond_1d2
    move-object v10, v7

    move-object v3, v8

    move-object v2, v9

    move-object/from16 v7, v16

    .line 142
    :cond_1d7
    :goto_1d7
    move-object v9, v2

    move-object v8, v3

    move-object/from16 v16, v7

    move-object v7, v10

    move/from16 v2, v25

    move-object/from16 v3, p2

    goto/16 :goto_f1

    .line 116
    :cond_1e2
    move/from16 v25, v2

    move-object/from16 p2, v3

    move-object v10, v7

    move-object v3, v8

    move-object v2, v9

    move-object/from16 v7, v16

    move-object v7, v10

    move/from16 v2, v25

    move-object/from16 v3, p2

    goto/16 :goto_f1

    .line 115
    :cond_1f2
    move/from16 v25, v2

    move-object/from16 p2, v3

    move-object v10, v7

    move-object/from16 v7, v16

    goto :goto_201

    .line 113
    :cond_1fa
    move/from16 v25, v2

    move-object/from16 p2, v3

    move-object v10, v7

    move-object/from16 v7, v16

    .line 146
    :goto_201
    const-string v2, "processed payment of"

    move-object/from16 v3, p2

    invoke-virtual {v3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_21c

    const-string v2, "axis bank"

    invoke-virtual {v3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_21b

    const-string v2, "axis"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_21c

    :cond_21b
    goto :goto_21e

    :cond_21c
    move/from16 v20, v25

    .line 147
    :goto_21e
    cmpl-double v2, v18, v23

    if-lez v2, :cond_335

    invoke-static {v3}, Lcom/khatapulse/app/pulse/SmsSyncHelper;->isCardSpendContext(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_22a

    if-eqz v20, :cond_335

    .line 148
    :cond_22a
    invoke-static {v1}, Lcom/khatapulse/app/pulse/SmsSyncHelper;->extractCardLast4(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 149
    invoke-virtual {v10}, Lcom/khatapulse/app/pulse/PulseDatabase;->getAllCreditCards()Ljava/util/List;

    move-result-object v5

    .line 150
    nop

    .line 151
    nop

    .line 152
    nop

    .line 155
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_239
    :goto_239
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const-string v9, ")"

    const-string v11, " ("

    if-eqz v8, :cond_293

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    .line 156
    iget-boolean v12, v8, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->active:Z

    if-eqz v12, :cond_239

    iget-object v12, v8, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->last4:Ljava/lang/String;

    if-eqz v12, :cond_239

    iget-object v12, v8, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->last4:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_25a

    goto :goto_239

    .line 157
    :cond_25a
    iget-object v12, v8, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->last4:Ljava/lang/String;

    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_26c

    iget-object v12, v8, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->last4:Ljava/lang/String;

    invoke-virtual {v1, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_26b

    goto :goto_26c

    .line 163
    :cond_26b
    goto :goto_239

    .line 158
    :cond_26c
    :goto_26c
    iget-wide v12, v8, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->id:J

    .line 159
    iget-object v2, v8, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->cardName:Ljava/lang/String;

    iget-object v6, v8, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->last4:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 160
    iget-object v6, v8, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->last4:Ljava/lang/String;

    .line 161
    move-object/from16 v27, v6

    move-object v6, v2

    move-object/from16 v2, v27

    goto :goto_297

    .line 155
    :cond_293
    const-string v6, "Credit Card"

    move-wide/from16 v12, v21

    .line 166
    :goto_297
    cmp-long v8, v12, v21

    if-nez v8, :cond_2d9

    .line 167
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/khatapulse/app/pulse/SmsSyncHelper;->findUniqueCardByBank(Ljava/util/List;Ljava/lang/String;)Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    move-result-object v0

    .line 168
    if-eqz v0, :cond_2d9

    .line 169
    iget-wide v12, v0, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->id:J

    .line 170
    iget-object v2, v0, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->cardName:Ljava/lang/String;

    iget-object v4, v0, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->last4:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 171
    iget-object v2, v0, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->last4:Ljava/lang/String;

    move-wide v8, v12

    goto :goto_2da

    .line 175
    :cond_2d9
    move-wide v8, v12

    :goto_2da
    cmp-long v0, v8, v21

    if-gtz v0, :cond_2e8

    if-nez v20, :cond_335

    const-string v4, "credit card"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_335

    .line 176
    :cond_2e8
    if-nez v0, :cond_303

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_303

    .line 177
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Card XX"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 179
    :cond_303
    if-eqz v20, :cond_308

    const-string v0, "Axis Bill Pay"

    goto :goto_30c

    :cond_308
    invoke-static {v1}, Lcom/khatapulse/app/pulse/SmsSyncHelper;->extractMerchant(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_30c
    move-object v13, v0

    .line 180
    const-string v14, ""

    move-wide/from16 v11, v18

    move-object/from16 v19, v17

    const-string v17, "AUTO_SMS"

    move-wide/from16 v15, p3

    move-object/from16 v18, v7

    move-object v7, v10

    move-object v10, v2

    invoke-virtual/range {v7 .. v19}, Lcom/khatapulse/app/pulse/PulseDatabase;->recordCardSpend(JLjava/lang/String;DLjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v9

    .line 190
    move-object v0, v7

    move-object/from16 v7, v18

    invoke-virtual {v0, v7}, Lcom/khatapulse/app/pulse/PulseDatabase;->markSmsProcessed(Ljava/lang/String;)V

    .line 191
    cmp-long v0, v9, v21

    if-lez v0, :cond_335

    .line 192
    if-eqz p5, :cond_333

    .line 193
    move-object/from16 v8, p0

    move-object v14, v13

    move-wide v12, v11

    move-object v11, v6

    invoke-static/range {v8 .. v14}, Lcom/khatapulse/app/pulse/PulseNotifier;->showCardReasonPrompt(Landroid/content/Context;JLjava/lang/String;DLjava/lang/String;)V

    .line 195
    :cond_333
    const/4 v0, 0x2

    return v0

    .line 200
    :cond_335
    return v25

    .line 100
    :cond_336
    move/from16 v25, v2

    goto :goto_34a

    .line 99
    :cond_339
    move/from16 v25, v2

    goto :goto_34a

    .line 98
    :cond_33c
    move/from16 v25, v2

    goto :goto_34a

    .line 97
    :cond_33f
    move/from16 v25, v2

    goto :goto_34a

    .line 96
    :cond_342
    move/from16 v25, v2

    goto :goto_34a

    .line 95
    :cond_345
    move/from16 v25, v2

    goto :goto_34a

    .line 94
    :cond_348
    move/from16 v25, v2

    .line 102
    :goto_34a
    return v25

    .line 86
    :cond_34b
    move/from16 v25, v2

    :goto_34d
    return v25
.end method

.method private static sha256(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 301
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 302
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    .line 303
    new-instance v1, Ljava/lang/StringBuilder;

    array-length v2, v0

    mul-int/lit8 v2, v2, 0x2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 304
    array-length v2, v0

    const/4 v3, 0x0

    :goto_1a
    if-ge v3, v2, :cond_34

    aget-byte v4, v0, v3

    .line 305
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v6, "%02x"

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5, v6, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 304
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    .line 307
    :cond_34
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_38} :catch_39

    return-object p0

    .line 308
    :catch_39
    move-exception v0

    .line 309
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static syncInbox(Landroid/content/Context;)Lcom/khatapulse/app/pulse/SmsSyncHelper$SyncResult;
    .registers 11

    .line 54
    new-instance v1, Lcom/khatapulse/app/pulse/SmsSyncHelper$SyncResult;

    invoke-direct {v1}, Lcom/khatapulse/app/pulse/SmsSyncHelper$SyncResult;-><init>()V

    .line 55
    invoke-static {p0}, Lcom/khatapulse/app/pulse/SmsSyncHelper;->hasReadSmsPermission(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_c

    return-object v1

    .line 57
    :cond_c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide v4, 0x39ef8b000L

    sub-long/2addr v2, v4

    .line 58
    const-string v0, "content://sms/inbox"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    .line 59
    const-string v0, "body"

    const-string v4, "date"

    const-string v6, "address"

    filled-new-array {v6, v0, v4}, [Ljava/lang/String;

    move-result-object v6

    .line 60
    const-string v7, "date >= ?"

    .line 61
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v8

    .line 63
    nop

    .line 65
    const/4 v2, 0x0

    :try_start_32
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v9, "date DESC"

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_3c
    .catchall {:try_start_32 .. :try_end_3c} :catchall_73

    .line 66
    if-nez v2, :cond_44

    .line 77
    if-eqz v2, :cond_43

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 66
    :cond_43
    return-object v1

    .line 67
    :cond_44
    :goto_44
    :try_start_44
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_70

    .line 68
    const/4 v0, 0x0

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 69
    const/4 v0, 0x1

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 70
    const/4 v9, 0x2

    invoke-interface {v2, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 71
    const/4 v8, 0x0

    move-object v3, p0

    invoke-static/range {v3 .. v8}, Lcom/khatapulse/app/pulse/SmsSyncHelper;->processSmsText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JZ)I

    move-result p0

    .line 72
    if-ne p0, v0, :cond_67

    iget p0, v1, Lcom/khatapulse/app/pulse/SmsSyncHelper$SyncResult;->emiMatched:I

    add-int/2addr p0, v0

    iput p0, v1, Lcom/khatapulse/app/pulse/SmsSyncHelper$SyncResult;->emiMatched:I

    goto :goto_6e

    .line 73
    :cond_67
    if-ne p0, v9, :cond_6e

    iget p0, v1, Lcom/khatapulse/app/pulse/SmsSyncHelper$SyncResult;->cardMatched:I

    add-int/2addr p0, v0

    iput p0, v1, Lcom/khatapulse/app/pulse/SmsSyncHelper$SyncResult;->cardMatched:I
    :try_end_6e
    .catchall {:try_start_44 .. :try_end_6e} :catchall_73

    .line 74
    :cond_6e
    :goto_6e
    move-object p0, v3

    goto :goto_44

    .line 77
    :cond_70
    if-eqz v2, :cond_79

    goto :goto_76

    .line 75
    :catchall_73
    move-exception v0

    .line 77
    if-eqz v2, :cond_79

    :goto_76
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 79
    :cond_79
    return-object v1
.end method
