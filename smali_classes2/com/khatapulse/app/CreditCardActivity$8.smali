.class Lcom/khatapulse/app/CreditCardActivity$8;
.super Ljava/lang/Object;
.source "CreditCardActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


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

    .line 302
    iput-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$8;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    iput-object p2, p0, Lcom/khatapulse/app/CreditCardActivity$8;->val$c:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .registers 5

    .line 305
    iget-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$8;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/khatapulse/app/CreditCardActivity;->-$$Nest$fputselectMode(Lcom/khatapulse/app/CreditCardActivity;Z)V

    .line 306
    iget-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$8;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CreditCardActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/CreditCardActivity;)Ljava/util/Set;

    move-result-object p1

    iget-object v1, p0, Lcom/khatapulse/app/CreditCardActivity$8;->val$c:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    iget-wide v1, v1, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->id:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 307
    iget-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$8;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CreditCardActivity;->-$$Nest$mrefreshUi(Lcom/khatapulse/app/CreditCardActivity;)V

    .line 308
    return v0
.end method
