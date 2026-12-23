.class public Lcom/khatapulse/app/AppLockActivity;
.super Landroid/app/Activity;
.source "AppLockActivity.java"


# static fields
.field public static isSessionUnlocked:Z


# instance fields
.field private btnFingerprint:Landroid/widget/TextView;

.field private etPin:Landroid/widget/EditText;

.field private prefs:Lcom/khatapulse/app/PrefsManager;

.field private tvError:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    const/4 v0, 0x0

    sput-boolean v0, Lcom/khatapulse/app/AppLockActivity;->isSessionUnlocked:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/khatapulse/app/AppLockActivity;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/khatapulse/app/AppLockActivity;->verifyPin()V

    return-void
.end method

.method static synthetic access$100(Lcom/khatapulse/app/AppLockActivity;)Landroid/widget/TextView;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/khatapulse/app/AppLockActivity;->tvError:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/khatapulse/app/AppLockActivity;)Lcom/khatapulse/app/PrefsManager;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/khatapulse/app/AppLockActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    return-object p0
.end method

.method static synthetic access$300(Lcom/khatapulse/app/AppLockActivity;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/khatapulse/app/AppLockActivity;->unlockAndFinish()V

    return-void
.end method

.method static synthetic access$400(Lcom/khatapulse/app/AppLockActivity;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/khatapulse/app/AppLockActivity;->triggerBiometricPrompt()V

    return-void
.end method

.method static synthetic access$500(Lcom/khatapulse/app/AppLockActivity;)Landroid/widget/EditText;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/khatapulse/app/AppLockActivity;->etPin:Landroid/widget/EditText;

    return-object p0
.end method

.method private triggerBiometricPrompt()V
    .locals 5

    .line 92
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-ge v0, v1, :cond_0

    .line 93
    return-void

    .line 96
    :cond_0
    :try_start_0
    new-instance v0, Landroid/os/CancellationSignal;

    invoke-direct {v0}, Landroid/os/CancellationSignal;-><init>()V

    .line 97
    new-instance v1, Landroid/hardware/biometrics/BiometricPrompt$Builder;

    invoke-direct {v1, p0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "KhataPulse Unlock"

    .line 98
    invoke-virtual {v1, v2}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    move-result-object v1

    const-string v2, "Apna Fingerprint lagayein"

    .line 99
    invoke-virtual {v1, v2}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setSubtitle(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    move-result-object v1

    const-string v2, "PIN Use Karein"

    .line 100
    invoke-virtual {p0}, Lcom/khatapulse/app/AppLockActivity;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    new-instance v4, Lcom/khatapulse/app/AppLockActivity$4;

    invoke-direct {v4, p0}, Lcom/khatapulse/app/AppLockActivity$4;-><init>(Lcom/khatapulse/app/AppLockActivity;)V

    invoke-virtual {v1, v2, v3, v4}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setNegativeButton(Ljava/lang/CharSequence;Ljava/util/concurrent/Executor;Landroid/content/DialogInterface$OnClickListener;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    move-result-object v1

    .line 107
    invoke-virtual {v1}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->build()Landroid/hardware/biometrics/BiometricPrompt;

    move-result-object v1

    .line 109
    invoke-virtual {p0}, Lcom/khatapulse/app/AppLockActivity;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v3, Lcom/khatapulse/app/AppLockActivity$5;

    invoke-direct {v3, p0}, Lcom/khatapulse/app/AppLockActivity$5;-><init>(Lcom/khatapulse/app/AppLockActivity;)V

    invoke-virtual {v1, v0, v2, v3}, Landroid/hardware/biometrics/BiometricPrompt;->authenticate(Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 133
    goto :goto_0

    .line 131
    :catch_0
    move-exception v0

    .line 132
    iget-object v0, p0, Lcom/khatapulse/app/AppLockActivity;->btnFingerprint:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 134
    :goto_0
    return-void
.end method

.method private unlockAndFinish()V
    .locals 1

    .line 137
    const/4 v0, 0x1

    sput-boolean v0, Lcom/khatapulse/app/AppLockActivity;->isSessionUnlocked:Z

    const/4 v0, 0x0

    sput-boolean v0, Lcom/khatapulse/app/LockSecurityHelper;->isLockActive:Z

    .line 138
    invoke-virtual {p0}, Lcom/khatapulse/app/AppLockActivity;->finish()V

    .line 139
    return-void
.end method

.method private verifyPin()V
    .locals 3

    .line 80
    iget-object v0, p0, Lcom/khatapulse/app/AppLockActivity;->etPin:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 81
    iget-object v1, p0, Lcom/khatapulse/app/AppLockActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-static {v1, v0}, Lcom/khatapulse/app/LockSecurityHelper;->verifyAndMigratePin(Lcom/khatapulse/app/PrefsManager;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 85
    :cond_0
    iget-object v0, p0, Lcom/khatapulse/app/AppLockActivity;->tvError:Landroid/widget/TextView;

    const-string v1, "Galat PIN! Dobara koshish karein."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 86
    iget-object v0, p0, Lcom/khatapulse/app/AppLockActivity;->tvError:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 87
    iget-object v0, p0, Lcom/khatapulse/app/AppLockActivity;->etPin:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 83
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/khatapulse/app/AppLockActivity;->unlockAndFinish()V

    .line 89
    :goto_1
    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 1

    .line 143
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/AppLockActivity;->moveTaskToBack(Z)Z

    .line 144
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 29
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 30
    const/4 p1, 0x1

    sput-boolean p1, Lcom/khatapulse/app/LockSecurityHelper;->isLockActive:Z

    const/high16 p1, 0x7f040000

    invoke-virtual {p0, p1}, Lcom/khatapulse/app/AppLockActivity;->setContentView(I)V

    const p1, 0x1020002

    invoke-virtual {p0, p1}, Lcom/khatapulse/app/AppLockActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_skip_insets

    invoke-static {p0, p1}, Lcom/khatapulse/app/LockSecurityHelper;->applyAppLockInsets(Landroid/app/Activity;Landroid/view/View;)V

    :cond_skip_insets

    .line 32
    new-instance p1, Lcom/khatapulse/app/PrefsManager;

    invoke-direct {p1, p0}, Lcom/khatapulse/app/PrefsManager;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/khatapulse/app/AppLockActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    .line 33
    const p1, 0x7f03002c

    invoke-virtual {p0, p1}, Lcom/khatapulse/app/AppLockActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/khatapulse/app/AppLockActivity;->etPin:Landroid/widget/EditText;

    .line 34
    const p1, 0x7f03004a

    invoke-virtual {p0, p1}, Lcom/khatapulse/app/AppLockActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/khatapulse/app/AppLockActivity;->tvError:Landroid/widget/TextView;

    .line 35
    const p1, 0x7f03001c

    invoke-virtual {p0, p1}, Lcom/khatapulse/app/AppLockActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 36
    const v0, 0x7f03001d

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/AppLockActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/khatapulse/app/AppLockActivity;->btnFingerprint:Landroid/widget/TextView;

    .line 38
    new-instance v0, Lcom/khatapulse/app/AppLockActivity$1;

    invoke-direct {v0, p0}, Lcom/khatapulse/app/AppLockActivity$1;-><init>(Lcom/khatapulse/app/AppLockActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 45
    iget-object p1, p0, Lcom/khatapulse/app/AppLockActivity;->etPin:Landroid/widget/EditText;

    new-instance v0, Lcom/khatapulse/app/AppLockActivity$2;

    invoke-direct {v0, p0}, Lcom/khatapulse/app/AppLockActivity$2;-><init>(Lcom/khatapulse/app/AppLockActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 66
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1c

    const/4 v1, 0x0

    if-lt p1, v0, :cond_0

    iget-object p1, p0, Lcom/khatapulse/app/AppLockActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-virtual {p1}, Lcom/khatapulse/app/PrefsManager;->isBiometricEnabled()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v1

    .line 67
    :goto_0
    iget-object v0, p0, Lcom/khatapulse/app/AppLockActivity;->btnFingerprint:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    const/16 v1, 0x8

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 68
    if-eqz p1, :cond_2

    .line 69
    iget-object p1, p0, Lcom/khatapulse/app/AppLockActivity;->btnFingerprint:Landroid/widget/TextView;

    new-instance v0, Lcom/khatapulse/app/AppLockActivity$3;

    invoke-direct {v0, p0}, Lcom/khatapulse/app/AppLockActivity$3;-><init>(Lcom/khatapulse/app/AppLockActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 75
    invoke-direct {p0}, Lcom/khatapulse/app/AppLockActivity;->triggerBiometricPrompt()V

    .line 77
    :cond_2
    return-void
.end method
