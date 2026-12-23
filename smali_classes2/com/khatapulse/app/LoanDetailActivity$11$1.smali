.class Lcom/khatapulse/app/LoanDetailActivity$11$1;
.super Ljava/lang/Object;
.source "LoanDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/LoanDetailActivity$11;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/khatapulse/app/LoanDetailActivity$11;

.field final synthetic val$finalAmt:D

.field final synthetic val$finalReason:Ljava/lang/String;

.field final synthetic val$paidAt:J


# direct methods
.method constructor <init>(Lcom/khatapulse/app/LoanDetailActivity$11;DJLjava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 450
    iput-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$11$1;->this$1:Lcom/khatapulse/app/LoanDetailActivity$11;

    iput-wide p2, p0, Lcom/khatapulse/app/LoanDetailActivity$11$1;->val$finalAmt:D

    iput-wide p4, p0, Lcom/khatapulse/app/LoanDetailActivity$11$1;->val$paidAt:J

    iput-object p6, p0, Lcom/khatapulse/app/LoanDetailActivity$11$1;->val$finalReason:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 453
    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity$11$1;->this$1:Lcom/khatapulse/app/LoanDetailActivity$11;

    iget-object v0, v0, Lcom/khatapulse/app/LoanDetailActivity$11;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$fgetdb(Lcom/khatapulse/app/LoanDetailActivity;)Lcom/khatapulse/app/pulse/PulseDatabase;

    move-result-object v1

    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity$11$1;->this$1:Lcom/khatapulse/app/LoanDetailActivity$11;

    iget-object v0, v0, Lcom/khatapulse/app/LoanDetailActivity$11;->val$existing:Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;

    iget-wide v2, v0, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->id:J

    iget-wide v4, p0, Lcom/khatapulse/app/LoanDetailActivity$11$1;->val$finalAmt:D

    iget-wide v6, p0, Lcom/khatapulse/app/LoanDetailActivity$11$1;->val$paidAt:J

    iget-object v8, p0, Lcom/khatapulse/app/LoanDetailActivity$11$1;->val$finalReason:Ljava/lang/String;

    invoke-virtual/range {v1 .. v8}, Lcom/khatapulse/app/pulse/PulseDatabase;->updateEmiPayment(JDJLjava/lang/String;)V

    .line 454
    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity$11$1;->this$1:Lcom/khatapulse/app/LoanDetailActivity$11;

    iget-object v0, v0, Lcom/khatapulse/app/LoanDetailActivity$11;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$mrefreshUi(Lcom/khatapulse/app/LoanDetailActivity;)V

    .line 455
    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity$11$1;->this$1:Lcom/khatapulse/app/LoanDetailActivity$11;

    iget-object v0, v0, Lcom/khatapulse/app/LoanDetailActivity$11;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    const-string v1, "EMI updated"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 456
    return-void
.end method
