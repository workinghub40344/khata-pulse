.class Lcom/khatapulse/app/CardDetailActivity$15$1;
.super Ljava/lang/Object;
.source "CardDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CardDetailActivity$15;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/khatapulse/app/CardDetailActivity$15;

.field final synthetic val$finalAmt:D

.field final synthetic val$finalMerchant:Ljava/lang/String;

.field final synthetic val$finalReason:Ljava/lang/String;

.field final synthetic val$spentAt:J


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CardDetailActivity$15;DLjava/lang/String;Ljava/lang/String;J)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 602
    iput-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$15$1;->this$1:Lcom/khatapulse/app/CardDetailActivity$15;

    iput-wide p2, p0, Lcom/khatapulse/app/CardDetailActivity$15$1;->val$finalAmt:D

    iput-object p4, p0, Lcom/khatapulse/app/CardDetailActivity$15$1;->val$finalMerchant:Ljava/lang/String;

    iput-object p5, p0, Lcom/khatapulse/app/CardDetailActivity$15$1;->val$finalReason:Ljava/lang/String;

    iput-wide p6, p0, Lcom/khatapulse/app/CardDetailActivity$15$1;->val$spentAt:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .line 605
    iget-object v0, p0, Lcom/khatapulse/app/CardDetailActivity$15$1;->this$1:Lcom/khatapulse/app/CardDetailActivity$15;

    iget-object v0, v0, Lcom/khatapulse/app/CardDetailActivity$15;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fgetdb(Lcom/khatapulse/app/CardDetailActivity;)Lcom/khatapulse/app/pulse/PulseDatabase;

    move-result-object v1

    iget-object v0, p0, Lcom/khatapulse/app/CardDetailActivity$15$1;->this$1:Lcom/khatapulse/app/CardDetailActivity$15;

    iget-object v0, v0, Lcom/khatapulse/app/CardDetailActivity$15;->val$existingSpend:Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;

    iget-wide v2, v0, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->id:J

    iget-wide v4, p0, Lcom/khatapulse/app/CardDetailActivity$15$1;->val$finalAmt:D

    iget-object v6, p0, Lcom/khatapulse/app/CardDetailActivity$15$1;->val$finalMerchant:Ljava/lang/String;

    iget-object v7, p0, Lcom/khatapulse/app/CardDetailActivity$15$1;->val$finalReason:Ljava/lang/String;

    iget-wide v8, p0, Lcom/khatapulse/app/CardDetailActivity$15$1;->val$spentAt:J

    invoke-virtual/range {v1 .. v9}, Lcom/khatapulse/app/pulse/PulseDatabase;->updateCardSpend(JDLjava/lang/String;Ljava/lang/String;J)V

    .line 606
    iget-object v0, p0, Lcom/khatapulse/app/CardDetailActivity$15$1;->this$1:Lcom/khatapulse/app/CardDetailActivity$15;

    iget-object v0, v0, Lcom/khatapulse/app/CardDetailActivity$15;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    iget-wide v1, p0, Lcom/khatapulse/app/CardDetailActivity$15$1;->val$spentAt:J

    invoke-static {v0, v1, v2}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$mselectCycleForTimestamp(Lcom/khatapulse/app/CardDetailActivity;J)V

    .line 607
    iget-object v0, p0, Lcom/khatapulse/app/CardDetailActivity$15$1;->this$1:Lcom/khatapulse/app/CardDetailActivity$15;

    iget-object v0, v0, Lcom/khatapulse/app/CardDetailActivity$15;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$mrefreshUi(Lcom/khatapulse/app/CardDetailActivity;)V

    .line 608
    iget-object v0, p0, Lcom/khatapulse/app/CardDetailActivity$15$1;->this$1:Lcom/khatapulse/app/CardDetailActivity$15;

    iget-object v0, v0, Lcom/khatapulse/app/CardDetailActivity$15;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    const-string v1, "Spend updated"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 609
    return-void
.end method
