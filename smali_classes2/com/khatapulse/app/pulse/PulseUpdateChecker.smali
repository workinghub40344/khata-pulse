.class public final Lcom/khatapulse/app/pulse/PulseUpdateChecker;
.super Ljava/lang/Object;
.source "PulseUpdateChecker.java"


# static fields
.field private static final CHECK_INTERVAL_MS:J = 0x1499700L

.field private static final KEY_LAST_CHECK:Ljava/lang/String; = "last_check_ms"

.field private static final LATEST_RELEASE_API:Ljava/lang/String; = "https://api.github.com/repos/workinghub40344/khata-pulse/releases/latest"

.field private static final PREFS_NAME:Ljava/lang/String; = "khata_pulse_update"


# direct methods
.method static bridge synthetic -$$Nest$smisNewerVersion(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    invoke-static {p0, p1}, Lcom/khatapulse/app/pulse/PulseUpdateChecker;->isNewerVersion(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smshowUpdateDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Lcom/khatapulse/app/pulse/PulseUpdateChecker;->showUpdateDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkForUpdate(Landroid/app/Activity;Z)V
    .registers 10

    .line 34
    if-nez p0, :cond_3

    return-void

    .line 35
    :cond_3
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 36
    const-string v1, "khata_pulse_update"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 37
    const-wide/16 v1, 0x0

    const-string v3, "last_check_ms"

    invoke-interface {v0, v3, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    .line 38
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 39
    if-nez p1, :cond_26

    sub-long v1, v4, v1

    const-wide/32 v6, 0x1499700

    cmp-long p1, v1, v6

    if-gez p1, :cond_26

    .line 40
    return-void

    .line 42
    :cond_26
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 44
    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseUpdateChecker;->getCurrentVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 45
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/khatapulse/app/pulse/PulseUpdateChecker$1;

    invoke-direct {v1, p1, p0}, Lcom/khatapulse/app/pulse/PulseUpdateChecker$1;-><init>(Ljava/lang/String;Landroid/app/Activity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 106
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 107
    return-void
.end method

.method private static getCurrentVersionName(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .line 145
    const-string v0, "0.0.0"

    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 146
    iget-object v1, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-nez v1, :cond_14

    goto :goto_16

    :cond_14
    iget-object v0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_16
    .catchall {:try_start_2 .. :try_end_16} :catchall_17

    :goto_16
    return-object v0

    .line 147
    :catchall_17
    move-exception p0

    .line 148
    return-object v0
.end method

.method private static isNewerVersion(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 153
    const-string v0, "^[vV]"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "-"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v3, 0x0

    aget-object p0, p0, v3

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 154
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    aget-object p1, p1, v3

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 155
    const-string v0, "\\."

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 156
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 157
    array-length v0, p0

    array-length v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 158
    move v1, v3

    :goto_34
    if-ge v1, v0, :cond_5e

    .line 159
    nop

    .line 160
    nop

    .line 161
    :try_start_38
    array-length v2, p0

    if-ge v1, v2, :cond_42

    aget-object v2, p0, v1

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_41
    .catch Ljava/lang/NumberFormatException; {:try_start_38 .. :try_end_41} :catch_44

    goto :goto_46

    :cond_42
    move v2, v3

    goto :goto_46

    :catch_44
    move-exception v2

    move v2, v3

    .line 162
    :goto_46
    :try_start_46
    array-length v4, p1

    if-ge v1, v4, :cond_50

    aget-object v4, p1, v1

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4
    :try_end_4f
    .catch Ljava/lang/NumberFormatException; {:try_start_46 .. :try_end_4f} :catch_52

    goto :goto_54

    :cond_50
    move v4, v3

    goto :goto_54

    :catch_52
    move-exception v4

    move v4, v3

    .line 163
    :goto_54
    if-le v2, v4, :cond_58

    const/4 p0, 0x1

    return p0

    .line 164
    :cond_58
    if-ge v2, v4, :cond_5b

    return v3

    .line 158
    :cond_5b
    add-int/lit8 v1, v1, 0x1

    goto :goto_34

    .line 166
    :cond_5e
    return v3
.end method

.method private static showUpdateDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 14

    .line 116
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Current: v"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "  \u2192  Latest: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 117
    const/4 v0, 0x0

    if-eqz p3, :cond_5e

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5e

    .line 118
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xdc

    if-le v1, v2, :cond_45

    invoke-virtual {p3, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, "..."

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 119
    :cond_45
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "\n\n"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    move-object v3, p2

    goto :goto_5f

    .line 122
    :cond_5e
    move-object v3, p2

    :goto_5f
    const/4 p2, 0x1

    new-array p2, p2, [Landroid/app/AlertDialog;

    .line 123
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Update Available ("

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, ")"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 129
    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object p1

    iget-object v6, p1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    new-instance v8, Lcom/khatapulse/app/pulse/PulseUpdateChecker$2;

    invoke-direct {v8, p2, p4, p0}, Lcom/khatapulse/app/pulse/PulseUpdateChecker$2;-><init>([Landroid/app/AlertDialog;Ljava/lang/String;Landroid/app/Activity;)V

    .line 123
    const/4 v4, 0x0

    const-string v5, "Download Update"

    const/4 v7, 0x1

    move-object v1, p0

    invoke-static/range {v1 .. v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->showCardDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/app/AlertDialog;

    move-result-object p0

    aput-object p0, p2, v0

    .line 141
    return-void
.end method
