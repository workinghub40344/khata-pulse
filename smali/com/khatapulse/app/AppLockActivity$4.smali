.class Lcom/khatapulse/app/AppLockActivity$4;
.super Ljava/lang/Object;
.source "AppLockActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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

    .line 101
    iput-object p1, p0, Lcom/khatapulse/app/AppLockActivity$4;->this$0:Lcom/khatapulse/app/AppLockActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 104
    iget-object p1, p0, Lcom/khatapulse/app/AppLockActivity$4;->this$0:Lcom/khatapulse/app/AppLockActivity;

    invoke-static {p1}, Lcom/khatapulse/app/AppLockActivity;->access$500(Lcom/khatapulse/app/AppLockActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 105
    return-void
.end method
