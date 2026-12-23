.class Lcom/khatapulse/app/CardDetailActivity$11;
.super Ljava/lang/Object;
.source "CardDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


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

    .line 424
    iput-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$11;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    iput-object p2, p0, Lcom/khatapulse/app/CardDetailActivity$11;->val$s:Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .registers 5

    .line 427
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$11;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fputselectMode(Lcom/khatapulse/app/CardDetailActivity;Z)V

    .line 428
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$11;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/CardDetailActivity;)Ljava/util/Set;

    move-result-object p1

    iget-object v1, p0, Lcom/khatapulse/app/CardDetailActivity$11;->val$s:Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;

    iget-wide v1, v1, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->id:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 429
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$11;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$mrefreshUi(Lcom/khatapulse/app/CardDetailActivity;)V

    .line 430
    return v0
.end method
