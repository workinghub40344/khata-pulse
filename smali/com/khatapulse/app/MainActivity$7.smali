.class Lcom/khatapulse/app/MainActivity$7;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/MainActivity;->setupListeners()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/MainActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 229
    iput-object p1, p0, Lcom/khatapulse/app/MainActivity$7;->this$0:Lcom/khatapulse/app/MainActivity;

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

    .line 232
    iget-object p1, p0, Lcom/khatapulse/app/MainActivity$7;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-static {p1}, Lcom/khatapulse/app/MainActivity;->access$1100(Lcom/khatapulse/app/MainActivity;)Lcom/khatapulse/app/ui/CustomerAdapter;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/khatapulse/app/ui/CustomerAdapter;->getItem(I)Lcom/khatapulse/app/model/Customer;

    move-result-object p1

    .line 233
    new-instance p2, Landroid/content/Intent;

    iget-object p3, p0, Lcom/khatapulse/app/MainActivity$7;->this$0:Lcom/khatapulse/app/MainActivity;

    const-class p4, Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-direct {p2, p3, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 234
    const-string p3, "customer_id"

    iget-wide p4, p1, Lcom/khatapulse/app/model/Customer;->id:J

    invoke-virtual {p2, p3, p4, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 235
    iget-object p1, p0, Lcom/khatapulse/app/MainActivity$7;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-virtual {p1, p2}, Lcom/khatapulse/app/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 236
    return-void
.end method
