.class Lcom/khatapulse/app/EmiTrackerActivity$9;
.super Ljava/lang/Object;
.source "EmiTrackerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/EmiTrackerActivity;->renderRegisteredLoans(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/EmiTrackerActivity;

.field final synthetic val$loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/EmiTrackerActivity;Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 353
    iput-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$9;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    iput-object p2, p0, Lcom/khatapulse/app/EmiTrackerActivity$9;->val$loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 356
    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$9;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-static {p1}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$fgetselectMode(Lcom/khatapulse/app/EmiTrackerActivity;)Z

    move-result p1

    if-eqz p1, :cond_45

    .line 357
    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$9;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-static {p1}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/EmiTrackerActivity;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lcom/khatapulse/app/EmiTrackerActivity$9;->val$loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    iget-wide v0, v0, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->id:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2e

    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$9;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-static {p1}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/EmiTrackerActivity;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lcom/khatapulse/app/EmiTrackerActivity$9;->val$loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    iget-wide v0, v0, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->id:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_3f

    .line 358
    :cond_2e
    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$9;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-static {p1}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/EmiTrackerActivity;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lcom/khatapulse/app/EmiTrackerActivity$9;->val$loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    iget-wide v0, v0, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->id:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 359
    :goto_3f
    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$9;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-static {p1}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$mrefreshUi(Lcom/khatapulse/app/EmiTrackerActivity;)V

    goto :goto_5c

    .line 361
    :cond_45
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/khatapulse/app/EmiTrackerActivity$9;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    const-class v1, Lcom/khatapulse/app/LoanDetailActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 362
    iget-object v0, p0, Lcom/khatapulse/app/EmiTrackerActivity$9;->val$loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    iget-wide v0, v0, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->id:J

    const-string v2, "extra_loan_id"

    invoke-virtual {p1, v2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 363
    iget-object v0, p0, Lcom/khatapulse/app/EmiTrackerActivity$9;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-virtual {v0, p1}, Lcom/khatapulse/app/EmiTrackerActivity;->startActivity(Landroid/content/Intent;)V

    .line 365
    :goto_5c
    return-void
.end method
