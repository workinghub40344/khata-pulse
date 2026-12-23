.class Lcom/khatapulse/app/CustomerDetailActivity$12;
.super Ljava/lang/Object;
.source "CustomerDetailActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CustomerDetailActivity;->setupListeners()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/CustomerDetailActivity;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CustomerDetailActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 251
    iput-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$12;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 254
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$12;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$1300(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/ui/TransactionAdapter;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/khatapulse/app/ui/TransactionAdapter;->getItem(I)Lcom/khatapulse/app/model/Transaction;

    move-result-object p1

    .line 255
    iget-object p2, p0, Lcom/khatapulse/app/CustomerDetailActivity$12;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {p2, p1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$1400(Lcom/khatapulse/app/CustomerDetailActivity;Lcom/khatapulse/app/model/Transaction;)V

    .line 256
    return-void
.end method
