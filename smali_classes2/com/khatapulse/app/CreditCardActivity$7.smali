.class Lcom/khatapulse/app/CreditCardActivity$7;
.super Ljava/lang/Object;
.source "CreditCardActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CreditCardActivity;->refreshUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/CreditCardActivity;

.field final synthetic val$c:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CreditCardActivity;Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 288
    iput-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$7;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    iput-object p2, p0, Lcom/khatapulse/app/CreditCardActivity$7;->val$c:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 291
    iget-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$7;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CreditCardActivity;->-$$Nest$fgetselectMode(Lcom/khatapulse/app/CreditCardActivity;)Z

    move-result p1

    if-eqz p1, :cond_45

    .line 292
    iget-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$7;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CreditCardActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/CreditCardActivity;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lcom/khatapulse/app/CreditCardActivity$7;->val$c:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    iget-wide v0, v0, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->id:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2e

    iget-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$7;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CreditCardActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/CreditCardActivity;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lcom/khatapulse/app/CreditCardActivity$7;->val$c:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    iget-wide v0, v0, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->id:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_3f

    .line 293
    :cond_2e
    iget-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$7;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CreditCardActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/CreditCardActivity;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lcom/khatapulse/app/CreditCardActivity$7;->val$c:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    iget-wide v0, v0, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->id:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 294
    :goto_3f
    iget-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$7;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CreditCardActivity;->-$$Nest$mrefreshUi(Lcom/khatapulse/app/CreditCardActivity;)V

    goto :goto_5c

    .line 296
    :cond_45
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/khatapulse/app/CreditCardActivity$7;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    const-class v1, Lcom/khatapulse/app/CardDetailActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 297
    iget-object v0, p0, Lcom/khatapulse/app/CreditCardActivity$7;->val$c:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    iget-wide v0, v0, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->id:J

    const-string v2, "extra_card_id"

    invoke-virtual {p1, v2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 298
    iget-object v0, p0, Lcom/khatapulse/app/CreditCardActivity$7;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    invoke-virtual {v0, p1}, Lcom/khatapulse/app/CreditCardActivity;->startActivity(Landroid/content/Intent;)V

    .line 300
    :goto_5c
    return-void
.end method
