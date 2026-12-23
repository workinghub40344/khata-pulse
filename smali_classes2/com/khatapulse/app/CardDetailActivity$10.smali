.class Lcom/khatapulse/app/CardDetailActivity$10;
.super Ljava/lang/Object;
.source "CardDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CardDetailActivity;->refreshUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/CardDetailActivity;

.field final synthetic val$s:Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CardDetailActivity;Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 412
    iput-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$10;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    iput-object p2, p0, Lcom/khatapulse/app/CardDetailActivity$10;->val$s:Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 415
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$10;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fgetselectMode(Lcom/khatapulse/app/CardDetailActivity;)Z

    move-result p1

    if-eqz p1, :cond_45

    .line 416
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$10;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/CardDetailActivity;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lcom/khatapulse/app/CardDetailActivity$10;->val$s:Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;

    iget-wide v0, v0, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->id:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2e

    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$10;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/CardDetailActivity;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lcom/khatapulse/app/CardDetailActivity$10;->val$s:Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;

    iget-wide v0, v0, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->id:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_3f

    .line 417
    :cond_2e
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$10;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/CardDetailActivity;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lcom/khatapulse/app/CardDetailActivity$10;->val$s:Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;

    iget-wide v0, v0, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->id:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 418
    :goto_3f
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$10;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$mrefreshUi(Lcom/khatapulse/app/CardDetailActivity;)V

    goto :goto_4c

    .line 420
    :cond_45
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$10;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    iget-object v0, p0, Lcom/khatapulse/app/CardDetailActivity$10;->val$s:Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;

    invoke-static {p1, v0}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$mshowSpendFormDialog(Lcom/khatapulse/app/CardDetailActivity;Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;)V

    .line 422
    :goto_4c
    return-void
.end method
