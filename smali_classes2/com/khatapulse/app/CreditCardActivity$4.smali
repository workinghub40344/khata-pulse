.class Lcom/khatapulse/app/CreditCardActivity$4;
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

.field final synthetic val$cards:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CreditCardActivity;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 179
    iput-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$4;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    iput-object p2, p0, Lcom/khatapulse/app/CreditCardActivity$4;->val$cards:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 7

    .line 182
    iget-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$4;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CreditCardActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/CreditCardActivity;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_19

    .line 183
    iget-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$4;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    const-string v0, "Pehle cards select karein"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 184
    return-void

    .line 186
    :cond_19
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 187
    iget-object v0, p0, Lcom/khatapulse/app/CreditCardActivity$4;->val$cards:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_24
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_46

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    .line 188
    iget-object v2, p0, Lcom/khatapulse/app/CreditCardActivity$4;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    invoke-static {v2}, Lcom/khatapulse/app/CreditCardActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/CreditCardActivity;)Ljava/util/Set;

    move-result-object v2

    iget-wide v3, v1, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->id:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_45

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 189
    :cond_45
    goto :goto_24

    .line 190
    :cond_46
    iget-object v0, p0, Lcom/khatapulse/app/CreditCardActivity$4;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " cards"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/khatapulse/app/CreditCardActivity$4$1;

    invoke-direct {v2, p0, p1}, Lcom/khatapulse/app/CreditCardActivity$4$1;-><init>(Lcom/khatapulse/app/CreditCardActivity$4;Ljava/util/List;)V

    invoke-static {v0, v1, v2}, Lcom/khatapulse/app/pulse/PulseSecurityGate;->confirmDelete(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 199
    return-void
.end method
