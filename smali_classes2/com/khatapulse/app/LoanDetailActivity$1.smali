.class Lcom/khatapulse/app/LoanDetailActivity$1;
.super Ljava/lang/Object;
.source "LoanDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/LoanDetailActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 73
    iput-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$1;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 76
    iget-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$1;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$msyncSmsNow(Lcom/khatapulse/app/LoanDetailActivity;)V

    .line 77
    return-void
.end method
