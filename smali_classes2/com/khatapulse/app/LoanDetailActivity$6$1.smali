.class Lcom/khatapulse/app/LoanDetailActivity$6$1;
.super Ljava/lang/Object;
.source "LoanDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/LoanDetailActivity$6;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/khatapulse/app/LoanDetailActivity$6;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/LoanDetailActivity$6;)V
    .registers 2

    .line 224
    iput-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$6$1;->this$1:Lcom/khatapulse/app/LoanDetailActivity$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 227
    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity$6$1;->this$1:Lcom/khatapulse/app/LoanDetailActivity$6;

    iget-object v0, v0, Lcom/khatapulse/app/LoanDetailActivity$6;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$fgetdb(Lcom/khatapulse/app/LoanDetailActivity;)Lcom/khatapulse/app/pulse/PulseDatabase;

    move-result-object v0

    iget-object v1, p0, Lcom/khatapulse/app/LoanDetailActivity$6$1;->this$1:Lcom/khatapulse/app/LoanDetailActivity$6;

    iget-object v1, v1, Lcom/khatapulse/app/LoanDetailActivity$6;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {v1}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$fgetloan(Lcom/khatapulse/app/LoanDetailActivity;)Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    move-result-object v1

    iget-wide v1, v1, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->id:J

    invoke-virtual {v0, v1, v2}, Lcom/khatapulse/app/pulse/PulseDatabase;->deleteEmiLoan(J)V

    .line 228
    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity$6$1;->this$1:Lcom/khatapulse/app/LoanDetailActivity$6;

    iget-object v0, v0, Lcom/khatapulse/app/LoanDetailActivity$6;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    const-string v1, "Loan deleted"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 229
    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity$6$1;->this$1:Lcom/khatapulse/app/LoanDetailActivity$6;

    iget-object v0, v0, Lcom/khatapulse/app/LoanDetailActivity$6;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-virtual {v0}, Lcom/khatapulse/app/LoanDetailActivity;->finish()V

    .line 230
    return-void
.end method
