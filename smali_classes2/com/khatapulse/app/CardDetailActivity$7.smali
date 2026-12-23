.class Lcom/khatapulse/app/CardDetailActivity$7;
.super Ljava/lang/Object;
.source "CardDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CardDetailActivity;->updateBottomBar()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/CardDetailActivity;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CardDetailActivity;)V
    .registers 2

    .line 253
    iput-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$7;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 256
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$7;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    iget-object v0, p0, Lcom/khatapulse/app/CardDetailActivity$7;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fgetcard(Lcom/khatapulse/app/CardDetailActivity;)Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    move-result-object v0

    iget-object v0, v0, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->cardName:Ljava/lang/String;

    new-instance v1, Lcom/khatapulse/app/CardDetailActivity$7$1;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/CardDetailActivity$7$1;-><init>(Lcom/khatapulse/app/CardDetailActivity$7;)V

    invoke-static {p1, v0, v1}, Lcom/khatapulse/app/pulse/PulseSecurityGate;->confirmDelete(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 264
    return-void
.end method
