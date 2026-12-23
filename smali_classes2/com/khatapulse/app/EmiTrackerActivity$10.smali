.class Lcom/khatapulse/app/EmiTrackerActivity$10;
.super Ljava/lang/Object;
.source "EmiTrackerActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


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

    .line 367
    iput-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$10;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    iput-object p2, p0, Lcom/khatapulse/app/EmiTrackerActivity$10;->val$loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .registers 5

    .line 370
    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$10;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$fputselectMode(Lcom/khatapulse/app/EmiTrackerActivity;Z)V

    .line 371
    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$10;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-static {p1}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/EmiTrackerActivity;)Ljava/util/Set;

    move-result-object p1

    iget-object v1, p0, Lcom/khatapulse/app/EmiTrackerActivity$10;->val$loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    iget-wide v1, v1, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->id:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 372
    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$10;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-static {p1}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$mrefreshUi(Lcom/khatapulse/app/EmiTrackerActivity;)V

    .line 373
    return v0
.end method
