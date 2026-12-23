.class Lcom/khatapulse/app/EmiTrackerActivity$11;
.super Ljava/lang/Object;
.source "EmiTrackerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/EmiTrackerActivity;->renderRecentPayments()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/EmiTrackerActivity;

.field final synthetic val$p:Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/EmiTrackerActivity;Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 422
    iput-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$11;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    iput-object p2, p0, Lcom/khatapulse/app/EmiTrackerActivity$11;->val$p:Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 425
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/khatapulse/app/EmiTrackerActivity$11;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    const-class v1, Lcom/khatapulse/app/LoanDetailActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 426
    iget-object v0, p0, Lcom/khatapulse/app/EmiTrackerActivity$11;->val$p:Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;

    iget-wide v0, v0, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->loanId:J

    const-string v2, "extra_loan_id"

    invoke-virtual {p1, v2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 427
    iget-object v0, p0, Lcom/khatapulse/app/EmiTrackerActivity$11;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-virtual {v0, p1}, Lcom/khatapulse/app/EmiTrackerActivity;->startActivity(Landroid/content/Intent;)V

    .line 428
    return-void
.end method
