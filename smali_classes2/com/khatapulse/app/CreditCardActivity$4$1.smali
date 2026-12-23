.class Lcom/khatapulse/app/CreditCardActivity$4$1;
.super Ljava/lang/Object;
.source "CreditCardActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CreditCardActivity$4;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/khatapulse/app/CreditCardActivity$4;

.field final synthetic val$toDelete:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CreditCardActivity$4;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 190
    iput-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$4$1;->this$1:Lcom/khatapulse/app/CreditCardActivity$4;

    iput-object p2, p0, Lcom/khatapulse/app/CreditCardActivity$4$1;->val$toDelete:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 193
    iget-object v0, p0, Lcom/khatapulse/app/CreditCardActivity$4$1;->this$1:Lcom/khatapulse/app/CreditCardActivity$4;

    iget-object v0, v0, Lcom/khatapulse/app/CreditCardActivity$4;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CreditCardActivity;->-$$Nest$fgetdb(Lcom/khatapulse/app/CreditCardActivity;)Lcom/khatapulse/app/pulse/PulseDatabase;

    move-result-object v0

    iget-object v1, p0, Lcom/khatapulse/app/CreditCardActivity$4$1;->val$toDelete:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/khatapulse/app/pulse/PulseDatabase;->deleteCreditCards(Ljava/util/List;)V

    .line 194
    iget-object v0, p0, Lcom/khatapulse/app/CreditCardActivity$4$1;->this$1:Lcom/khatapulse/app/CreditCardActivity$4;

    iget-object v0, v0, Lcom/khatapulse/app/CreditCardActivity$4;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/khatapulse/app/CreditCardActivity;->-$$Nest$fputselectMode(Lcom/khatapulse/app/CreditCardActivity;Z)V

    .line 195
    iget-object v0, p0, Lcom/khatapulse/app/CreditCardActivity$4$1;->this$1:Lcom/khatapulse/app/CreditCardActivity$4;

    iget-object v0, v0, Lcom/khatapulse/app/CreditCardActivity$4;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CreditCardActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/CreditCardActivity;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 196
    iget-object v0, p0, Lcom/khatapulse/app/CreditCardActivity$4$1;->this$1:Lcom/khatapulse/app/CreditCardActivity$4;

    iget-object v0, v0, Lcom/khatapulse/app/CreditCardActivity$4;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CreditCardActivity;->-$$Nest$mrefreshUi(Lcom/khatapulse/app/CreditCardActivity;)V

    .line 197
    return-void
.end method
