.class public final Lcom/khatapulse/app/LockSecurityHelper;
.super Ljava/lang/Object;
.source "LockSecurityHelper.java"


# static fields
.field private static final HASH_PREFIX:Ljava/lang/String; = "sha256$"

.field public static volatile isLockActive:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 19
    const/4 v0, 0x0

    sput-boolean v0, Lcom/khatapulse/app/LockSecurityHelper;->isLockActive:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyAppLockInsets(Landroid/app/Activity;Landroid/view/View;)V
    .registers 10

    .line 51
    if-eqz p0, :cond_47

    if-nez p1, :cond_5

    goto :goto_47

    .line 52
    :cond_5
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_20

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_20

    .line 53
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    .line 54
    if-eqz v0, :cond_20

    .line 55
    const/16 v1, 0x18

    invoke-interface {v0, v1, v1}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    .line 58
    :cond_20
    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v4

    .line 59
    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result v5

    .line 60
    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result v6

    .line 61
    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    move-result v7

    .line 62
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 63
    if-eqz p0, :cond_46

    .line 64
    new-instance v0, Lcom/khatapulse/app/LockSecurityHelper$1;

    move-object v2, v0

    move-object v3, p1

    invoke-direct/range {v2 .. v7}, Lcom/khatapulse/app/LockSecurityHelper$1;-><init>(Landroid/view/View;IIII)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 85
    invoke-virtual {p0}, Landroid/view/View;->requestApplyInsets()V

    .line 87
    :cond_46
    return-void

    .line 51
    :cond_47
    :goto_47
    return-void
.end method

.method public static applyFlagSecure(Landroid/app/Activity;)V
    .registers 3

    .line 41
    if-eqz p0, :cond_30

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_30

    .line 42
    :cond_9
    instance-of v0, p0, Lcom/khatapulse/app/AppLockActivity;

    if-nez v0, :cond_1b

    new-instance v0, Lcom/khatapulse/app/PrefsManager;

    invoke-direct {v0, p0}, Lcom/khatapulse/app/PrefsManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/khatapulse/app/PrefsManager;->isAppLockEnabled()Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 v0, 0x0

    goto :goto_1c

    :cond_1b
    :goto_1b
    const/4 v0, 0x1

    .line 43
    :goto_1c
    const/16 v1, 0x2000

    if-eqz v0, :cond_28

    .line 44
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/view/Window;->addFlags(I)V

    goto :goto_2f

    .line 46
    :cond_28
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 48
    :goto_2f
    return-void

    .line 41
    :cond_30
    :goto_30
    return-void
.end method

.method public static hashPinIfNeeded(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 90
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 91
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 92
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_62

    const-string v0, "sha256$"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_18

    goto :goto_62

    .line 96
    :cond_18
    const/16 v1, 0x10

    :try_start_1a
    new-array v1, v1, [B

    .line 97
    new-instance v2, Ljava/security/SecureRandom;

    invoke-direct {v2}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v2, v1}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 98
    const/4 v2, 0x2

    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    .line 99
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/khatapulse/app/LockSecurityHelper;->sha256Hex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 100
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "$"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_5f} :catch_60

    return-object p0

    .line 101
    :catch_60
    move-exception v0

    .line 102
    return-object p0

    .line 93
    :cond_62
    :goto_62
    return-object p0
.end method

.method public static launchLockIfNeeded(Landroid/app/Activity;)Z
    .registers 4

    .line 30
    const/4 v0, 0x0

    if-eqz p0, :cond_27

    instance-of v1, p0, Lcom/khatapulse/app/AppLockActivity;

    if-eqz v1, :cond_8

    goto :goto_27

    .line 31
    :cond_8
    invoke-static {p0}, Lcom/khatapulse/app/LockSecurityHelper;->shouldRequireLock(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_f

    return v0

    .line 32
    :cond_f
    sget-boolean v0, Lcom/khatapulse/app/LockSecurityHelper;->isLockActive:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_15

    return v1

    .line 33
    :cond_15
    sput-boolean v1, Lcom/khatapulse/app/LockSecurityHelper;->isLockActive:Z

    .line 34
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/khatapulse/app/AppLockActivity;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 35
    const/high16 v2, 0x20010000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 36
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 37
    return v1

    .line 30
    :cond_27
    :goto_27
    return v0
.end method

.method private static sha256Hex(Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 140
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 141
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 142
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 143
    array-length v1, p0

    const/4 v2, 0x0

    :goto_1a
    if-ge v2, v1, :cond_37

    aget-byte v3, p0, v2

    .line 144
    shr-int/lit8 v4, v3, 0x4

    and-int/lit8 v4, v4, 0xf

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 145
    and-int/lit8 v3, v3, 0xf

    invoke-static {v3, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 143
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    .line 147
    :cond_37
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static shouldRequireLock(Landroid/content/Context;)Z
    .registers 3

    .line 24
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 25
    :cond_4
    new-instance v1, Lcom/khatapulse/app/PrefsManager;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/PrefsManager;-><init>(Landroid/content/Context;)V

    .line 26
    invoke-virtual {v1}, Lcom/khatapulse/app/PrefsManager;->isAppLockEnabled()Z

    move-result p0

    if-eqz p0, :cond_14

    sget-boolean p0, Lcom/khatapulse/app/AppLockActivity;->isSessionUnlocked:Z

    if-nez p0, :cond_14

    const/4 v0, 0x1

    :cond_14
    return v0
.end method

.method public static verifyAndMigratePin(Lcom/khatapulse/app/PrefsManager;Ljava/lang/String;)Z
    .registers 6

    .line 107
    const/4 v0, 0x0

    if-eqz p0, :cond_98

    if-nez p1, :cond_7

    goto/16 :goto_98

    .line 108
    :cond_7
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 109
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    return v0

    .line 110
    :cond_12
    invoke-virtual {p0}, Lcom/khatapulse/app/PrefsManager;->getAppLockPin()Ljava/lang/String;

    move-result-object v1

    .line 111
    if-nez v1, :cond_19

    return v0

    .line 112
    :cond_19
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 113
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_24

    return v0

    .line 115
    :cond_24
    const-string v2, "sha256$"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_46

    .line 116
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 117
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 118
    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .line 116
    invoke-static {v0, v1}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result v0

    .line 119
    if-eqz v0, :cond_45

    .line 120
    invoke-static {p1}, Lcom/khatapulse/app/LockSecurityHelper;->hashPinIfNeeded(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/khatapulse/app/PrefsManager;->setAppLockPin(Ljava/lang/String;)V

    .line 122
    :cond_45
    return v0

    .line 124
    :cond_46
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 125
    const/16 v1, 0x24

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 126
    if-lez v1, :cond_97

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-lt v1, v2, :cond_5f

    goto :goto_97

    .line 127
    :cond_5f
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 128
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 130
    :try_start_69
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/khatapulse/app/LockSecurityHelper;->sha256Hex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 131
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 132
    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 133
    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 131
    invoke-static {p0, p1}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result p0
    :try_end_94
    .catch Ljava/lang/Exception; {:try_start_69 .. :try_end_94} :catch_95

    return p0

    .line 134
    :catch_95
    move-exception p0

    .line 135
    return v0

    .line 126
    :cond_97
    :goto_97
    return v0

    .line 107
    :cond_98
    :goto_98
    return v0
.end method
