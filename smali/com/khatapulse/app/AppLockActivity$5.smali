.class Lcom/khatapulse/app/AppLockActivity$5;
.super Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;
.source "AppLockActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/AppLockActivity;->triggerBiometricPrompt()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/AppLockActivity;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/AppLockActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 110
    iput-object p1, p0, Lcom/khatapulse/app/AppLockActivity$5;->this$0:Lcom/khatapulse/app/AppLockActivity;

    invoke-direct {p0}, Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAuthenticationError(ILjava/lang/CharSequence;)V
    .locals 0

    .line 123
    iget-object p1, p0, Lcom/khatapulse/app/AppLockActivity$5;->this$0:Lcom/khatapulse/app/AppLockActivity;

    new-instance p2, Lcom/khatapulse/app/AppLockActivity$5$2;

    invoke-direct {p2, p0}, Lcom/khatapulse/app/AppLockActivity$5$2;-><init>(Lcom/khatapulse/app/AppLockActivity$5;)V

    invoke-virtual {p1, p2}, Lcom/khatapulse/app/AppLockActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 129
    return-void
.end method

.method public onAuthenticationSucceeded(Landroid/hardware/biometrics/BiometricPrompt$AuthenticationResult;)V
    .locals 1

    .line 113
    iget-object p1, p0, Lcom/khatapulse/app/AppLockActivity$5;->this$0:Lcom/khatapulse/app/AppLockActivity;

    new-instance v0, Lcom/khatapulse/app/AppLockActivity$5$1;

    invoke-direct {v0, p0}, Lcom/khatapulse/app/AppLockActivity$5$1;-><init>(Lcom/khatapulse/app/AppLockActivity$5;)V

    invoke-virtual {p1, v0}, Lcom/khatapulse/app/AppLockActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 119
    return-void
.end method
