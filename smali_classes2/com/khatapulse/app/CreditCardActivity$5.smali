.class Lcom/khatapulse/app/CreditCardActivity$5;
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


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CreditCardActivity;)V
    .registers 2

    .line 205
    iput-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$5;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 208
    iget-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$5;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CreditCardActivity;->-$$Nest$mshowAddCardDialog(Lcom/khatapulse/app/CreditCardActivity;)V

    .line 209
    return-void
.end method
