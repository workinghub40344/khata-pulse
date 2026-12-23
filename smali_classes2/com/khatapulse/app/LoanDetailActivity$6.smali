.class Lcom/khatapulse/app/LoanDetailActivity$6;
.super Ljava/lang/Object;
.source "LoanDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/LoanDetailActivity;->updateBottomBar()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/LoanDetailActivity;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/LoanDetailActivity;)V
    .registers 2

    .line 221
    iput-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$6;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 224
    iget-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$6;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity$6;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$fgetloan(Lcom/khatapulse/app/LoanDetailActivity;)Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    move-result-object v0

    iget-object v0, v0, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->loanName:Ljava/lang/String;

    new-instance v1, Lcom/khatapulse/app/LoanDetailActivity$6$1;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/LoanDetailActivity$6$1;-><init>(Lcom/khatapulse/app/LoanDetailActivity$6;)V

    invoke-static {p1, v0, v1}, Lcom/khatapulse/app/pulse/PulseSecurityGate;->confirmDelete(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 232
    return-void
.end method
