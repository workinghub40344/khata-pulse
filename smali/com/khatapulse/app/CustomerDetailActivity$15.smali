.class Lcom/khatapulse/app/CustomerDetailActivity$15;
.super Ljava/lang/Object;
.source "CustomerDetailActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CustomerDetailActivity;->showEditCustomerDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/CustomerDetailActivity;

.field final synthetic val$etName:Landroid/widget/EditText;

.field final synthetic val$etPhone:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CustomerDetailActivity;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 400
    iput-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$15;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    iput-object p2, p0, Lcom/khatapulse/app/CustomerDetailActivity$15;->val$etName:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/khatapulse/app/CustomerDetailActivity$15;->val$etPhone:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 403
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$15;->val$etName:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 404
    iget-object p2, p0, Lcom/khatapulse/app/CustomerDetailActivity$15;->val$etPhone:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 405
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$15;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$1500(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/db/DatabaseHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/khatapulse/app/CustomerDetailActivity$15;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$1700(Lcom/khatapulse/app/CustomerDetailActivity;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/khatapulse/app/db/DatabaseHelper;->updateCustomer(JLjava/lang/String;Ljava/lang/String;)Z

    move-result p1

    .line 410
    iget-object p2, p0, Lcom/khatapulse/app/CustomerDetailActivity$15;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    .line 405
    if-nez p1, :cond_0

    .line 406
    const-string p1, "Naam khaali hai ya pehle se maujood hai."

    const/4 v0, 0x1

    invoke-static {p2, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 408
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 410
    :cond_0
    invoke-static {p2}, Lcom/khatapulse/app/CustomerDetailActivity;->access$1600(Lcom/khatapulse/app/CustomerDetailActivity;)V

    .line 412
    :goto_0
    return-void
.end method
