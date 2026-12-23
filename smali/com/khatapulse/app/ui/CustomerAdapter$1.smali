.class Lcom/khatapulse/app/ui/CustomerAdapter$1;
.super Ljava/lang/Object;
.source "CustomerAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/ui/CustomerAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/ui/CustomerAdapter;

.field final synthetic val$c:Lcom/khatapulse/app/model/Customer;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/ui/CustomerAdapter;Lcom/khatapulse/app/model/Customer;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 106
    iput-object p1, p0, Lcom/khatapulse/app/ui/CustomerAdapter$1;->this$0:Lcom/khatapulse/app/ui/CustomerAdapter;

    iput-object p2, p0, Lcom/khatapulse/app/ui/CustomerAdapter$1;->val$c:Lcom/khatapulse/app/model/Customer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 109
    iget-object p1, p0, Lcom/khatapulse/app/ui/CustomerAdapter$1;->this$0:Lcom/khatapulse/app/ui/CustomerAdapter;

    invoke-static {p1}, Lcom/khatapulse/app/ui/CustomerAdapter;->access$100(Lcom/khatapulse/app/ui/CustomerAdapter;)Lcom/khatapulse/app/ui/CustomerAdapter$OnSpeakClickListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 110
    iget-object p1, p0, Lcom/khatapulse/app/ui/CustomerAdapter$1;->this$0:Lcom/khatapulse/app/ui/CustomerAdapter;

    invoke-static {p1}, Lcom/khatapulse/app/ui/CustomerAdapter;->access$100(Lcom/khatapulse/app/ui/CustomerAdapter;)Lcom/khatapulse/app/ui/CustomerAdapter$OnSpeakClickListener;

    move-result-object p1

    iget-object v0, p0, Lcom/khatapulse/app/ui/CustomerAdapter$1;->val$c:Lcom/khatapulse/app/model/Customer;

    invoke-interface {p1, v0}, Lcom/khatapulse/app/ui/CustomerAdapter$OnSpeakClickListener;->onSpeakCustomer(Lcom/khatapulse/app/model/Customer;)V

    .line 112
    :cond_0
    return-void
.end method
