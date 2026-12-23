.class Lcom/khatapulse/app/CustomerDetailActivity$4;
.super Ljava/lang/Object;
.source "CustomerDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 161
    iput-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$4;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 164
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$4;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$000(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/model/Customer;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 165
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$4;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$4;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    .line 166
    invoke-static {v0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$000(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/model/Customer;

    move-result-object v0

    iget-object v1, p0, Lcom/khatapulse/app/CustomerDetailActivity$4;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$200(Lcom/khatapulse/app/CustomerDetailActivity;)Ljava/util/List;

    move-result-object v1

    .line 165
    invoke-static {p1, v0, v1}, Lcom/khatapulse/app/ui/WhatsAppShareHelper;->shareCustomerLedger(Landroid/content/Context;Lcom/khatapulse/app/model/Customer;Ljava/util/List;)V

    .line 168
    :cond_0
    return-void
.end method
