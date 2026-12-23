.class Lcom/khatapulse/app/AppLockActivity$2;
.super Ljava/lang/Object;
.source "AppLockActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/AppLockActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 45
    iput-object p1, p0, Lcom/khatapulse/app/AppLockActivity$2;->this$0:Lcom/khatapulse/app/AppLockActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 63
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 48
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 52
    iget-object p2, p0, Lcom/khatapulse/app/AppLockActivity$2;->this$0:Lcom/khatapulse/app/AppLockActivity;

    invoke-static {p2}, Lcom/khatapulse/app/AppLockActivity;->access$100(Lcom/khatapulse/app/AppLockActivity;)Landroid/widget/TextView;

    move-result-object p2

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 53
    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p2

    const/4 p3, 0x4

    if-ne p2, p3, :cond_0

    .line 54
    iget-object p2, p0, Lcom/khatapulse/app/AppLockActivity$2;->this$0:Lcom/khatapulse/app/AppLockActivity;

    invoke-static {p2}, Lcom/khatapulse/app/AppLockActivity;->access$200(Lcom/khatapulse/app/AppLockActivity;)Lcom/khatapulse/app/PrefsManager;

    move-result-object p2

    invoke-virtual {p2}, Lcom/khatapulse/app/PrefsManager;->getAppLockPin()Ljava/lang/String;

    move-result-object p2

    .line 55
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 56
    iget-object p1, p0, Lcom/khatapulse/app/AppLockActivity$2;->this$0:Lcom/khatapulse/app/AppLockActivity;

    invoke-static {p1}, Lcom/khatapulse/app/AppLockActivity;->access$300(Lcom/khatapulse/app/AppLockActivity;)V

    .line 59
    :cond_0
    return-void
.end method
