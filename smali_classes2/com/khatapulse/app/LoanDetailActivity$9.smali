.class Lcom/khatapulse/app/LoanDetailActivity$9;
.super Ljava/lang/Object;
.source "LoanDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/LoanDetailActivity;->refreshUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/LoanDetailActivity;

.field final synthetic val$p:Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/LoanDetailActivity;Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 345
    iput-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$9;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    iput-object p2, p0, Lcom/khatapulse/app/LoanDetailActivity$9;->val$p:Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .registers 5

    .line 348
    iget-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$9;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$fputselectMode(Lcom/khatapulse/app/LoanDetailActivity;Z)V

    .line 349
    iget-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$9;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/LoanDetailActivity;)Ljava/util/Set;

    move-result-object p1

    iget-object v1, p0, Lcom/khatapulse/app/LoanDetailActivity$9;->val$p:Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;

    iget-wide v1, v1, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->id:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 350
    iget-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$9;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$mrefreshUi(Lcom/khatapulse/app/LoanDetailActivity;)V

    .line 351
    return v0
.end method
