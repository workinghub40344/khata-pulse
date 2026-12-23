.class public final Lcom/khatapulse/app/pulse/PulseSecurityGate;
.super Ljava/lang/Object;
.source "PulseSecurityGate.java"


# static fields
.field private static mandatoryPromptShowing:Z


# direct methods
.method static bridge synthetic -$$Nest$sfputmandatoryPromptShowing(Z)V
    .registers 1

    sput-boolean p0, Lcom/khatapulse/app/pulse/PulseSecurityGate;->mandatoryPromptShowing:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$smshowPinVerifyDialog(Landroid/app/Activity;Lcom/khatapulse/app/PrefsManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 6

    invoke-static/range {p0 .. p5}, Lcom/khatapulse/app/pulse/PulseSecurityGate;->showPinVerifyDialog(Landroid/app/Activity;Lcom/khatapulse/app/PrefsManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 26
    const/4 v0, 0x0

    sput-boolean v0, Lcom/khatapulse/app/pulse/PulseSecurityGate;->mandatoryPromptShowing:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static confirmDelete(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 12

    .line 117
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 118
    const/4 v0, 0x1

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 120
    const-string v1, "Type: deleteit"

    const/16 v2, 0x91

    invoke-static {p0, v1, v2}, Lcom/khatapulse/app/pulse/PulseUiUtils;->styledInput(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v1

    .line 123
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 125
    new-array v8, v0, [Landroid/app/AlertDialog;

    .line 126
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Delete "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "?"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v7, Lcom/khatapulse/app/pulse/PulseSecurityGate$2;

    invoke-direct {v7, v1, p0, v8, p2}, Lcom/khatapulse/app/pulse/PulseSecurityGate$2;-><init>(Landroid/widget/EditText;Landroid/app/Activity;[Landroid/app/AlertDialog;Ljava/lang/Runnable;)V

    const-string v2, "Confirm karne ke liye neeche \'deleteit\' likhein. Iske baad Fingerprint/PIN verify hoga."

    const-string v4, "Verify & Delete"

    const-string v5, "#dc2626"

    const/4 v6, 0x1

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->showCardDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/app/AlertDialog;

    move-result-object p0

    const/4 p1, 0x0

    aput-object p0, v8, p1

    .line 146
    return-void
.end method

.method public static ensureMandatoryAppLock(Landroid/app/Activity;)V
    .registers 13

    .line 45
    if-eqz p0, :cond_8a

    sget-boolean v1, Lcom/khatapulse/app/pulse/PulseSecurityGate;->mandatoryPromptShowing:Z

    if-eqz v1, :cond_8

    goto/16 :goto_8a

    .line 46
    :cond_8
    new-instance v4, Lcom/khatapulse/app/PrefsManager;

    invoke-direct {v4, p0}, Lcom/khatapulse/app/PrefsManager;-><init>(Landroid/content/Context;)V

    .line 47
    invoke-virtual {v4}, Lcom/khatapulse/app/PrefsManager;->getAppLockPin()Ljava/lang/String;

    move-result-object v1

    .line 48
    const/4 v8, 0x0

    const/4 v2, 0x1

    if-eqz v1, :cond_21

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_21

    move v1, v2

    goto :goto_22

    :cond_21
    move v1, v8

    .line 50
    :goto_22
    if-eqz v1, :cond_3d

    .line 51
    invoke-virtual {v4}, Lcom/khatapulse/app/PrefsManager;->isAppLockEnabled()Z

    move-result v1

    if-nez v1, :cond_2d

    .line 52
    invoke-virtual {v4, v2}, Lcom/khatapulse/app/PrefsManager;->setAppLockEnabled(Z)V

    .line 54
    :cond_2d
    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseSecurityGate;->isFingerprintAvailable(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_3c

    invoke-virtual {v4}, Lcom/khatapulse/app/PrefsManager;->isBiometricEnabled()Z

    move-result v0

    if-nez v0, :cond_3c

    .line 55
    invoke-virtual {v4, v2}, Lcom/khatapulse/app/PrefsManager;->setBiometricEnabled(Z)V

    .line 57
    :cond_3c
    return-void

    .line 60
    :cond_3d
    sput-boolean v2, Lcom/khatapulse/app/pulse/PulseSecurityGate;->mandatoryPromptShowing:Z

    .line 61
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 62
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 64
    const-string v1, "Enter 4+ digit PIN"

    const/16 v3, 0x12

    invoke-static {p0, v1, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->styledInput(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v1

    .line 67
    const-string v5, "Confirm PIN"

    invoke-static {p0, v5, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->styledInput(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v3

    .line 70
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 71
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 73
    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseSecurityGate;->isFingerprintAvailable(Landroid/app/Activity;)Z

    move-result v5

    .line 74
    if-eqz v5, :cond_65

    .line 75
    const-string v6, "App security mandatory hai. PIN set karein \u2014 Fingerprint automatically enable ho jayega."

    move-object v9, v6

    goto :goto_68

    .line 76
    :cond_65
    const-string v6, "App security mandatory hai. KhataPulse ke liye 4+ digit PIN set karein."

    move-object v9, v6

    .line 78
    :goto_68
    new-array v6, v2, [Landroid/app/AlertDialog;

    .line 79
    nop

    .line 85
    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v2

    iget-object v10, v2, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    new-instance v0, Lcom/khatapulse/app/pulse/PulseSecurityGate$1;

    move-object v2, v3

    move-object v3, p0

    invoke-direct/range {v0 .. v6}, Lcom/khatapulse/app/pulse/PulseSecurityGate$1;-><init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/Activity;Lcom/khatapulse/app/PrefsManager;Z[Landroid/app/AlertDialog;)V

    .line 79
    move-object v11, v6

    const-string v1, "Set App Lock PIN"

    const-string v4, "Enable Security"

    const/4 v6, 0x0

    move-object v3, v7

    move-object v2, v9

    move-object v5, v10

    move-object v7, v0

    move-object v0, p0

    invoke-static/range {v0 .. v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->showCardDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/app/AlertDialog;

    move-result-object v0

    aput-object v0, v11, v8

    .line 111
    return-void

    .line 45
    :cond_8a
    :goto_8a
    return-void
.end method

.method public static isFingerprintAvailable(Landroid/app/Activity;)Z
    .registers 5

    .line 31
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 32
    :cond_4
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "android.hardware.fingerprint"

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_11

    .line 33
    return v0

    .line 35
    :cond_11
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    const/4 v3, 0x1

    if-lt v1, v2, :cond_2a

    .line 36
    const-class v1, Landroid/hardware/biometrics/BiometricManager;

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/biometrics/BiometricManager;

    .line 37
    if-eqz p0, :cond_2a

    .line 38
    invoke-virtual {p0}, Landroid/hardware/biometrics/BiometricManager;->canAuthenticate()I

    move-result p0

    if-nez p0, :cond_29

    move v0, v3

    :cond_29
    return v0

    .line 41
    :cond_2a
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt p0, v1, :cond_31

    move v0, v3

    :cond_31
    return v0
.end method

.method private static showPinVerifyDialog(Landroid/app/Activity;Lcom/khatapulse/app/PrefsManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 16

    .line 221
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 222
    const/4 v0, 0x1

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 224
    const-string v1, "Enter App PIN"

    const/16 v2, 0x12

    invoke-static {p0, v1, v2}, Lcom/khatapulse/app/pulse/PulseUiUtils;->styledInput(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v5

    .line 227
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 229
    new-array v7, v0, [Landroid/app/AlertDialog;

    .line 230
    new-instance v4, Lcom/khatapulse/app/pulse/PulseSecurityGate$5;

    move-object v9, p0

    move-object v6, p1

    move-object v8, p5

    invoke-direct/range {v4 .. v9}, Lcom/khatapulse/app/pulse/PulseSecurityGate$5;-><init>(Landroid/widget/EditText;Lcom/khatapulse/app/PrefsManager;[Landroid/app/AlertDialog;Ljava/lang/Runnable;Landroid/app/Activity;)V

    move-object p0, v7

    move-object v0, v9

    const-string p1, "Verify"

    const/4 v6, 0x1

    move-object v1, p2

    move-object v2, p3

    move-object v5, p4

    move-object v7, v4

    move-object v4, p1

    invoke-static/range {v0 .. v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->showCardDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/app/AlertDialog;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, p0, p2

    .line 250
    return-void
.end method

.method public static verifyIdentity(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 16

    .line 158
    new-instance v2, Lcom/khatapulse/app/PrefsManager;

    invoke-direct {v2, p0}, Lcom/khatapulse/app/PrefsManager;-><init>(Landroid/content/Context;)V

    .line 159
    invoke-virtual {v2}, Lcom/khatapulse/app/PrefsManager;->getAppLockPin()Ljava/lang/String;

    move-result-object v0

    .line 160
    invoke-virtual {v2}, Lcom/khatapulse/app/PrefsManager;->isAppLockEnabled()Z

    move-result v1

    if-eqz v1, :cond_1d

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1d

    const/4 v0, 0x1

    goto :goto_1e

    :cond_1d
    const/4 v0, 0x0

    :goto_1e
    move v1, v0

    .line 162
    if-nez v1, :cond_2b

    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseSecurityGate;->isFingerprintAvailable(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_2b

    .line 163
    invoke-interface {p4}, Ljava/lang/Runnable;->run()V

    .line 164
    return-void

    .line 167
    :cond_2b
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1c

    if-lt v0, v3, :cond_b1

    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseSecurityGate;->isFingerprintAvailable(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_b1

    invoke-virtual {v2}, Lcom/khatapulse/app/PrefsManager;->isBiometricEnabled()Z

    move-result v0

    if-nez v0, :cond_49

    if-nez v1, :cond_40

    goto :goto_49

    :cond_40
    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move p1, v1

    move-object v1, p0

    move-object p0, v2

    move-object v2, p4

    goto/16 :goto_b8

    .line 169
    :cond_49
    :goto_49
    :try_start_49
    new-instance v0, Landroid/hardware/biometrics/BiometricPrompt$Builder;

    invoke-direct {v0, p0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;-><init>(Landroid/content/Context;)V

    .line 170
    invoke-virtual {v0, p1}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    move-result-object v0

    .line 171
    invoke-virtual {v0, p2}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setSubtitle(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    move-result-object v8

    .line 172
    if-eqz v1, :cond_5b

    const-string v0, "Use PIN"

    goto :goto_5d

    :cond_5b
    const-string v0, "Cancel"

    :goto_5d
    move-object v9, v0

    invoke-virtual {p0}, Landroid/app/Activity;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v10

    new-instance v0, Lcom/khatapulse/app/pulse/PulseSecurityGate$3;
    :try_end_64
    .catchall {:try_start_49 .. :try_end_64} :catchall_a8

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    move-object v3, v2

    move-object v2, p0

    :try_start_6a
    invoke-direct/range {v0 .. v7}, Lcom/khatapulse/app/pulse/PulseSecurityGate$3;-><init>(ZLandroid/app/Activity;Lcom/khatapulse/app/PrefsManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    :try_end_6d
    .catchall {:try_start_6a .. :try_end_6d} :catchall_9f

    move p1, v1

    move-object v1, v2

    move-object p0, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v2, v7

    :try_start_74
    invoke-virtual {v8, v9, v10, v0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setNegativeButton(Ljava/lang/CharSequence;Ljava/util/concurrent/Executor;Landroid/content/DialogInterface$OnClickListener;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    move-result-object p2

    .line 180
    invoke-virtual {p2}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->build()Landroid/hardware/biometrics/BiometricPrompt;

    move-result-object p2

    .line 181
    new-instance p3, Landroid/os/CancellationSignal;

    invoke-direct {p3}, Landroid/os/CancellationSignal;-><init>()V

    invoke-virtual {v1}, Landroid/app/Activity;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object p4

    new-instance v0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4;
    :try_end_87
    .catchall {:try_start_74 .. :try_end_87} :catchall_9d

    move-object v6, v4

    move-object v7, v5

    move-object v4, p0

    move-object v5, v3

    move v3, p1

    :try_start_8c
    invoke-direct/range {v0 .. v7}, Lcom/khatapulse/app/pulse/PulseSecurityGate$4;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;ZLcom/khatapulse/app/PrefsManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8f
    .catchall {:try_start_8c .. :try_end_8f} :catchall_96

    move-object v3, v5

    move-object v4, v6

    move-object v5, v7

    :try_start_92
    invoke-virtual {p2, p3, p4, v0}, Landroid/hardware/biometrics/BiometricPrompt;->authenticate(Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;)V
    :try_end_95
    .catchall {:try_start_92 .. :try_end_95} :catchall_9d

    .line 202
    return-void

    .line 203
    :catchall_96
    move-exception v0

    move p1, v3

    move-object p0, v4

    move-object v3, v5

    move-object v4, v6

    move-object v5, v7

    goto :goto_b8

    :catchall_9d
    move-exception v0

    goto :goto_b8

    :catchall_9f
    move-exception v0

    move p1, v1

    move-object v1, v2

    move-object p0, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v2, v7

    goto :goto_b8

    :catchall_a8
    move-exception v0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move p1, v1

    move-object v1, p0

    move-object p0, v2

    move-object v2, p4

    goto :goto_b8

    .line 167
    :cond_b1
    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move p1, v1

    move-object v1, p0

    move-object p0, v2

    move-object v2, p4

    .line 206
    :goto_b8
    if-eqz p1, :cond_c0

    .line 207
    move-object v6, v2

    move-object v2, p0

    invoke-static/range {v1 .. v6}, Lcom/khatapulse/app/pulse/PulseSecurityGate;->showPinVerifyDialog(Landroid/app/Activity;Lcom/khatapulse/app/PrefsManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_c3

    .line 209
    :cond_c0
    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    .line 211
    :goto_c3
    return-void
.end method
