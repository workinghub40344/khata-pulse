.class Lcom/khatapulse/app/AppLockActivity$5$2;
.super Ljava/lang/Object;
.source "AppLockActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/AppLockActivity$5;->onAuthenticationError(ILjava/lang/CharSequence;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/khatapulse/app/AppLockActivity$5;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/AppLockActivity$5;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 123
    iput-object p1, p0, Lcom/khatapulse/app/AppLockActivity$5$2;->this$1:Lcom/khatapulse/app/AppLockActivity$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 126
    iget-object v0, p0, Lcom/khatapulse/app/AppLockActivity$5$2;->this$1:Lcom/khatapulse/app/AppLockActivity$5;

    iget-object v0, v0, Lcom/khatapulse/app/AppLockActivity$5;->this$0:Lcom/khatapulse/app/AppLockActivity;

    invoke-static {v0}, Lcom/khatapulse/app/AppLockActivity;->access$500(Lcom/khatapulse/app/AppLockActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 127
    return-void
.end method
