.class public final Lcom/khatapulse/app/ui/WhatsAppShareHelper;
.super Ljava/lang/Object;
.source "WhatsAppShareHelper.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    return-void
.end method

.method private static buildShareMessage(Lcom/khatapulse/app/model/Customer;Ljava/util/List;)Ljava/lang/String;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/khatapulse/app/model/Customer;",
            "Ljava/util/List<",
            "Lcom/khatapulse/app/model/Transaction;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 46
    const-string v1, "*\u0909\u0927\u093e\u0930 \u0916\u093e\u0924\u093e \u0939\u093f\u0938\u093e\u092c - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/khatapulse/app/model/Customer;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "*\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    iget-wide v3, p0, Lcom/khatapulse/app/model/Customer;->netBalance:D

    .line 49
    const-wide v5, 0x3f747ae147ae147bL    # 0.005

    cmpl-double p0, v3, v5

    if-lez p0, :cond_0

    .line 50
    const-string p0, "\u0915\u0941\u0932 \u092c\u0915\u093e\u092f\u093e (\u0932\u0947\u0928\u0947 \u0939\u0948\u0902): *"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 51
    invoke-static {v3, v4}, Lcom/khatapulse/app/ui/FormatUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 52
    :cond_0
    const-wide v5, -0x408b851eb851eb85L    # -0.005

    cmpg-double p0, v3, v5

    if-gez p0, :cond_1

    .line 53
    const-string p0, "\u0915\u0941\u0932 \u092c\u0915\u093e\u092f\u093e (\u0926\u0947\u0928\u0947 \u0939\u0948\u0902): *"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 54
    invoke-static {v3, v4}, Lcom/khatapulse/app/ui/FormatUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 56
    :cond_1
    const-string p0, "\u0939\u093f\u0938\u093e\u092c \u0915\u094d\u0932\u093f\u092f\u0930 \u0939\u0948 (\u20b90)\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    :goto_0
    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_4

    .line 60
    const-string p0, "\n*\u0906\u0916\u093f\u0930\u0940 \u090f\u0902\u091f\u094d\u0930\u0940\u091c:*\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    const/4 v1, 0x5

    invoke-static {p0, v1}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 62
    const/4 v1, 0x0

    :goto_1
    if-ge v1, p0, :cond_4

    .line 63
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/khatapulse/app/model/Transaction;

    .line 64
    const-string v3, "GAVE"

    iget-object v4, v2, Lcom/khatapulse/app/model/Transaction;->type:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "\u0926\u093f\u090f"

    goto :goto_2

    :cond_2
    const-string v3, "\u092e\u093f\u0932\u0947"

    .line 65
    :goto_2
    const-string v4, "\u2022 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v5, v2, Lcom/khatapulse/app/model/Transaction;->entryTimestamp:J

    invoke-static {v5, v6}, Lcom/khatapulse/app/ui/FormatUtils;->formatDateTime(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 66
    const-string v5, " - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v6, v2, Lcom/khatapulse/app/model/Transaction;->amount:D

    invoke-static {v6, v7}, Lcom/khatapulse/app/ui/FormatUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 67
    const-string v6, " ("

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    iget-object v3, v2, Lcom/khatapulse/app/model/Transaction;->reason:Ljava/lang/String;

    if-eqz v3, :cond_3

    iget-object v3, v2, Lcom/khatapulse/app/model/Transaction;->reason:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    .line 69
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v2, v2, Lcom/khatapulse/app/model/Transaction;->reason:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    :cond_3
    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 74
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z
    .locals 1

    .line 79
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 80
    const/4 p0, 0x1

    return p0

    .line 81
    :catch_0
    move-exception p0

    .line 82
    return v0
.end method

.method public static shareCustomerLedger(Landroid/content/Context;Lcom/khatapulse/app/model/Customer;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/khatapulse/app/model/Customer;",
            "Ljava/util/List<",
            "Lcom/khatapulse/app/model/Transaction;",
            ">;)V"
        }
    .end annotation

    .line 22
    if-nez p1, :cond_0

    .line 23
    return-void

    .line 25
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/khatapulse/app/UdhaarApp;->suppressNextBackgroundLock:Z

    invoke-static {p1, p2}, Lcom/khatapulse/app/ui/WhatsAppShareHelper;->buildShareMessage(Lcom/khatapulse/app/model/Customer;Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    .line 27
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.SEND"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 28
    const-string v0, "text/plain"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 29
    const-string v0, "android.intent.extra.TEXT"

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 31
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    .line 32
    const-string v0, "com.whatsapp"

    invoke-static {p1, v0}, Lcom/khatapulse/app/ui/WhatsAppShareHelper;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 33
    invoke-virtual {p2, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 34
    invoke-virtual {p0, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 35
    :cond_1
    const-string v0, "com.whatsapp.w4b"

    invoke-static {p1, v0}, Lcom/khatapulse/app/ui/WhatsAppShareHelper;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 36
    invoke-virtual {p2, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 37
    invoke-virtual {p0, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 39
    :cond_2
    const-string p1, "WhatsApp nahi mila, Share menu khol rahe hain..."

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 40
    const-string p1, "Hisaab Share Karein"

    invoke-static {p2, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 42
    :goto_0
    return-void
.end method
