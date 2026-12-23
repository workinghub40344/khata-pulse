.class Lcom/khatapulse/app/CardDetailActivity$7$1;
.super Ljava/lang/Object;
.source "CardDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CardDetailActivity$7;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/khatapulse/app/CardDetailActivity$7;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CardDetailActivity$7;)V
    .registers 2

    .line 256
    iput-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$7$1;->this$1:Lcom/khatapulse/app/CardDetailActivity$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 259
    iget-object v0, p0, Lcom/khatapulse/app/CardDetailActivity$7$1;->this$1:Lcom/khatapulse/app/CardDetailActivity$7;

    iget-object v0, v0, Lcom/khatapulse/app/CardDetailActivity$7;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fgetdb(Lcom/khatapulse/app/CardDetailActivity;)Lcom/khatapulse/app/pulse/PulseDatabase;

    move-result-object v0

    iget-object v1, p0, Lcom/khatapulse/app/CardDetailActivity$7$1;->this$1:Lcom/khatapulse/app/CardDetailActivity$7;

    iget-object v1, v1, Lcom/khatapulse/app/CardDetailActivity$7;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {v1}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fgetcard(Lcom/khatapulse/app/CardDetailActivity;)Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    move-result-object v1

    iget-wide v1, v1, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->id:J

    iget-object v3, p0, Lcom/khatapulse/app/CardDetailActivity$7$1;->this$1:Lcom/khatapulse/app/CardDetailActivity$7;

    iget-object v3, v3, Lcom/khatapulse/app/CardDetailActivity$7;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {v3}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fgetcard(Lcom/khatapulse/app/CardDetailActivity;)Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    move-result-object v3

    iget-object v3, v3, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->last4:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lcom/khatapulse/app/pulse/PulseDatabase;->deleteCreditCard(JLjava/lang/String;)V

    .line 260
    iget-object v0, p0, Lcom/khatapulse/app/CardDetailActivity$7$1;->this$1:Lcom/khatapulse/app/CardDetailActivity$7;

    iget-object v0, v0, Lcom/khatapulse/app/CardDetailActivity$7;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    const-string v1, "Card deleted"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 261
    iget-object v0, p0, Lcom/khatapulse/app/CardDetailActivity$7$1;->this$1:Lcom/khatapulse/app/CardDetailActivity$7;

    iget-object v0, v0, Lcom/khatapulse/app/CardDetailActivity$7;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-virtual {v0}, Lcom/khatapulse/app/CardDetailActivity;->finish()V

    .line 262
    return-void
.end method
