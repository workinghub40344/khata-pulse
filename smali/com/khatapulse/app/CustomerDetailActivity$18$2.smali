.class Lcom/khatapulse/app/CustomerDetailActivity$18$2;
.super Ljava/lang/Object;
.source "CustomerDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CustomerDetailActivity$18;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/khatapulse/app/CustomerDetailActivity$18;

.field final synthetic val$e:Ljava/lang/Exception;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CustomerDetailActivity$18;Ljava/lang/Exception;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 542
    iput-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$18$2;->this$1:Lcom/khatapulse/app/CustomerDetailActivity$18;

    iput-object p2, p0, Lcom/khatapulse/app/CustomerDetailActivity$18$2;->val$e:Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 545
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$18$2;->this$1:Lcom/khatapulse/app/CustomerDetailActivity$18;

    iget-object v0, v0, Lcom/khatapulse/app/CustomerDetailActivity$18;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$402(Lcom/khatapulse/app/CustomerDetailActivity;Z)Z

    .line 546
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$18$2;->this$1:Lcom/khatapulse/app/CustomerDetailActivity$18;

    iget-object v0, v0, Lcom/khatapulse/app/CustomerDetailActivity$18;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$1900(Lcom/khatapulse/app/CustomerDetailActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    .line 547
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$18$2;->this$1:Lcom/khatapulse/app/CustomerDetailActivity$18;

    iget-object v0, v0, Lcom/khatapulse/app/CustomerDetailActivity$18;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$500(Lcom/khatapulse/app/CustomerDetailActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 548
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$18$2;->this$1:Lcom/khatapulse/app/CustomerDetailActivity$18;

    iget-object v0, v0, Lcom/khatapulse/app/CustomerDetailActivity$18;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    iget-object v2, p0, Lcom/khatapulse/app/CustomerDetailActivity$18$2;->val$e:Ljava/lang/Exception;

    .line 549
    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    .line 548
    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 549
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 550
    return-void
.end method
