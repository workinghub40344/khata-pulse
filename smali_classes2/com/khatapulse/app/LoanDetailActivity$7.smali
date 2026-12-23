.class Lcom/khatapulse/app/LoanDetailActivity$7;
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

.field final synthetic val$payments:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/LoanDetailActivity;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 269
    iput-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$7;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    iput-object p2, p0, Lcom/khatapulse/app/LoanDetailActivity$7;->val$payments:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .line 272
    iget-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$7;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$fgetselectMode(Lcom/khatapulse/app/LoanDetailActivity;)Z

    move-result p1

    if-nez p1, :cond_f

    .line 273
    iget-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$7;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$fputselectMode(Lcom/khatapulse/app/LoanDetailActivity;Z)V

    goto :goto_4d

    .line 274
    :cond_f
    iget-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$7;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/LoanDetailActivity;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result p1

    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity$7;->val$payments:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne p1, v0, :cond_2b

    .line 275
    iget-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$7;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/LoanDetailActivity;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    goto :goto_4d

    .line 277
    :cond_2b
    iget-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$7;->val$payments:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_31
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;

    iget-object v1, p0, Lcom/khatapulse/app/LoanDetailActivity$7;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {v1}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/LoanDetailActivity;)Ljava/util/Set;

    move-result-object v1

    iget-wide v2, v0, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->id:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_31

    .line 279
    :cond_4d
    :goto_4d
    iget-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$7;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$mrefreshUi(Lcom/khatapulse/app/LoanDetailActivity;)V

    .line 280
    return-void
.end method
