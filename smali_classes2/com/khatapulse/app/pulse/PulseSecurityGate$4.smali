.class Lcom/khatapulse/app/pulse/PulseSecurityGate$4;
.super Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;
.source "PulseSecurityGate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/pulse/PulseSecurityGate;->verifyIdentity(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$accentHex:Ljava/lang/String;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$hasPin:Z

.field final synthetic val$onVerified:Ljava/lang/Runnable;

.field final synthetic val$prefs:Lcom/khatapulse/app/PrefsManager;

.field final synthetic val$subtitle:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/Runnable;ZLcom/khatapulse/app/PrefsManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 182
    iput-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4;->val$onVerified:Ljava/lang/Runnable;

    iput-boolean p3, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4;->val$hasPin:Z

    iput-object p4, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4;->val$prefs:Lcom/khatapulse/app/PrefsManager;

    iput-object p5, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4;->val$title:Ljava/lang/String;

    iput-object p6, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4;->val$subtitle:Ljava/lang/String;

    iput-object p7, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4;->val$accentHex:Ljava/lang/String;

    invoke-direct {p0}, Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAuthenticationError(ILjava/lang/CharSequence;)V
    .registers 3

    .line 190
    iget-boolean p2, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4;->val$hasPin:Z

    if-eqz p2, :cond_15

    const/16 p2, 0xa

    if-eq p1, p2, :cond_15

    const/4 p2, 0x5

    if-eq p1, p2, :cond_15

    .line 193
    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4;->val$activity:Landroid/app/Activity;

    new-instance p2, Lcom/khatapulse/app/pulse/PulseSecurityGate$4$1;

    invoke-direct {p2, p0}, Lcom/khatapulse/app/pulse/PulseSecurityGate$4$1;-><init>(Lcom/khatapulse/app/pulse/PulseSecurityGate$4;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 200
    :cond_15
    return-void
.end method

.method public onAuthenticationSucceeded(Landroid/hardware/biometrics/BiometricPrompt$AuthenticationResult;)V
    .registers 3

    .line 185
    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4;->val$onVerified:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 186
    return-void
.end method
