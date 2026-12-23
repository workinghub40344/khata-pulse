.class Lcom/khatapulse/app/LoanDetailActivity$4$1;
.super Ljava/lang/Object;
.source "LoanDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/LoanDetailActivity$4;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/khatapulse/app/LoanDetailActivity$4;

.field final synthetic val$toDelete:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/LoanDetailActivity$4;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 195
    iput-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$4$1;->this$1:Lcom/khatapulse/app/LoanDetailActivity$4;

    iput-object p2, p0, Lcom/khatapulse/app/LoanDetailActivity$4$1;->val$toDelete:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 198
    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity$4$1;->this$1:Lcom/khatapulse/app/LoanDetailActivity$4;

    iget-object v0, v0, Lcom/khatapulse/app/LoanDetailActivity$4;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$fgetdb(Lcom/khatapulse/app/LoanDetailActivity;)Lcom/khatapulse/app/pulse/PulseDatabase;

    move-result-object v0

    iget-object v1, p0, Lcom/khatapulse/app/LoanDetailActivity$4$1;->val$toDelete:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/khatapulse/app/pulse/PulseDatabase;->deleteEmiPayments(Ljava/util/List;)V

    .line 199
    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity$4$1;->this$1:Lcom/khatapulse/app/LoanDetailActivity$4;

    iget-object v0, v0, Lcom/khatapulse/app/LoanDetailActivity$4;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$fputselectMode(Lcom/khatapulse/app/LoanDetailActivity;Z)V

    .line 200
    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity$4$1;->this$1:Lcom/khatapulse/app/LoanDetailActivity$4;

    iget-object v0, v0, Lcom/khatapulse/app/LoanDetailActivity$4;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/LoanDetailActivity;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 201
    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity$4$1;->this$1:Lcom/khatapulse/app/LoanDetailActivity$4;

    iget-object v0, v0, Lcom/khatapulse/app/LoanDetailActivity$4;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$mrefreshUi(Lcom/khatapulse/app/LoanDetailActivity;)V

    .line 202
    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity$4$1;->this$1:Lcom/khatapulse/app/LoanDetailActivity$4;

    iget-object v0, v0, Lcom/khatapulse/app/LoanDetailActivity$4;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    iget-object v2, p0, Lcom/khatapulse/app/LoanDetailActivity$4$1;->val$toDelete:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Deleted "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " EMIs"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 203
    return-void
.end method
