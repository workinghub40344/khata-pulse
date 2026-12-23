.class Lcom/khatapulse/app/CreditCardActivity$3;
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

    .line 169
    iput-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$3;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 172
    iget-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$3;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/khatapulse/app/CreditCardActivity;->-$$Nest$fputselectMode(Lcom/khatapulse/app/CreditCardActivity;Z)V

    .line 173
    iget-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$3;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CreditCardActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/CreditCardActivity;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 174
    iget-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$3;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CreditCardActivity;->-$$Nest$mrefreshUi(Lcom/khatapulse/app/CreditCardActivity;)V

    .line 175
    return-void
.end method
