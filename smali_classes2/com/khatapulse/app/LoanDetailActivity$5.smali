.class Lcom/khatapulse/app/LoanDetailActivity$5;
.super Ljava/lang/Object;
.source "LoanDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/LoanDetailActivity;->updateBottomBar()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/LoanDetailActivity;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/LoanDetailActivity;)V
    .registers 2

    .line 211
    iput-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$5;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 214
    iget-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$5;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$mshowEmiFormDialog(Lcom/khatapulse/app/LoanDetailActivity;Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;)V

    .line 215
    return-void
.end method
