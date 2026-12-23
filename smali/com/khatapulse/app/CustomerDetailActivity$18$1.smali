.class Lcom/khatapulse/app/CustomerDetailActivity$18$1;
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

.field final synthetic val$result:Lcom/khatapulse/app/model/ParsedVoiceResult;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CustomerDetailActivity$18;Lcom/khatapulse/app/model/ParsedVoiceResult;)V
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

    .line 532
    iput-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$18$1;->this$1:Lcom/khatapulse/app/CustomerDetailActivity$18;

    iput-object p2, p0, Lcom/khatapulse/app/CustomerDetailActivity$18$1;->val$result:Lcom/khatapulse/app/model/ParsedVoiceResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 535
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$18$1;->this$1:Lcom/khatapulse/app/CustomerDetailActivity$18;

    iget-object v0, v0, Lcom/khatapulse/app/CustomerDetailActivity$18;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$402(Lcom/khatapulse/app/CustomerDetailActivity;Z)Z

    .line 536
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$18$1;->this$1:Lcom/khatapulse/app/CustomerDetailActivity$18;

    iget-object v0, v0, Lcom/khatapulse/app/CustomerDetailActivity$18;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$1900(Lcom/khatapulse/app/CustomerDetailActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    .line 537
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$18$1;->this$1:Lcom/khatapulse/app/CustomerDetailActivity$18;

    iget-object v0, v0, Lcom/khatapulse/app/CustomerDetailActivity$18;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$500(Lcom/khatapulse/app/CustomerDetailActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 538
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$18$1;->this$1:Lcom/khatapulse/app/CustomerDetailActivity$18;

    iget-object v0, v0, Lcom/khatapulse/app/CustomerDetailActivity$18;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    iget-object v1, p0, Lcom/khatapulse/app/CustomerDetailActivity$18$1;->val$result:Lcom/khatapulse/app/model/ParsedVoiceResult;

    invoke-static {v0, v1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$2000(Lcom/khatapulse/app/CustomerDetailActivity;Lcom/khatapulse/app/model/ParsedVoiceResult;)V

    .line 539
    return-void
.end method
