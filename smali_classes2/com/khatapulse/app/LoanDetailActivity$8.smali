.class Lcom/khatapulse/app/LoanDetailActivity$8;
.super Ljava/lang/Object;
.source "LoanDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 333
    iput-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$8;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    iput-object p2, p0, Lcom/khatapulse/app/LoanDetailActivity$8;->val$p:Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 336
    iget-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$8;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$fgetselectMode(Lcom/khatapulse/app/LoanDetailActivity;)Z

    move-result p1

    if-eqz p1, :cond_45

    .line 337
    iget-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$8;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/LoanDetailActivity;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity$8;->val$p:Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;

    iget-wide v0, v0, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->id:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2e

    iget-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$8;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/LoanDetailActivity;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity$8;->val$p:Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;

    iget-wide v0, v0, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->id:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_3f

    .line 338
    :cond_2e
    iget-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$8;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/LoanDetailActivity;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity$8;->val$p:Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;

    iget-wide v0, v0, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->id:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 339
    :goto_3f
    iget-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$8;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$mrefreshUi(Lcom/khatapulse/app/LoanDetailActivity;)V

    goto :goto_4c

    .line 341
    :cond_45
    iget-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$8;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity$8;->val$p:Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;

    invoke-static {p1, v0}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$mshowEmiFormDialog(Lcom/khatapulse/app/LoanDetailActivity;Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;)V

    .line 343
    :goto_4c
    return-void
.end method
