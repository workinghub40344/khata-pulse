.class Lcom/khatapulse/app/MainActivity$15$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/MainActivity$15;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/khatapulse/app/MainActivity$15;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/MainActivity$15;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 611
    iput-object p1, p0, Lcom/khatapulse/app/MainActivity$15$1;->this$1:Lcom/khatapulse/app/MainActivity$15;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 614
    iget-object p1, p0, Lcom/khatapulse/app/MainActivity$15$1;->this$1:Lcom/khatapulse/app/MainActivity$15;

    iget-object p1, p1, Lcom/khatapulse/app/MainActivity$15;->val$etKey:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 615
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    .line 619
    iget-object v1, p0, Lcom/khatapulse/app/MainActivity$15$1;->this$1:Lcom/khatapulse/app/MainActivity$15;

    .line 615
    if-eqz v0, :cond_0

    .line 616
    iget-object p1, v1, Lcom/khatapulse/app/MainActivity$15;->val$etKey:Landroid/widget/EditText;

    const-string v0, "API Key daalein"

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    .line 617
    return-void

    .line 619
    :cond_0
    iget-object v0, v1, Lcom/khatapulse/app/MainActivity$15;->val$tvStatus:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 620
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$15$1;->this$1:Lcom/khatapulse/app/MainActivity$15;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$15;->val$tvStatus:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/khatapulse/app/MainActivity$15$1;->this$1:Lcom/khatapulse/app/MainActivity$15;

    iget-object v2, v2, Lcom/khatapulse/app/MainActivity$15;->this$0:Lcom/khatapulse/app/MainActivity;

    const v3, 0x7f010010

    invoke-virtual {v2, v3}, Lcom/khatapulse/app/MainActivity;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 621
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$15$1;->this$1:Lcom/khatapulse/app/MainActivity$15;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$15;->val$tvStatus:Landroid/widget/TextView;

    const-string v2, "\u23f3 Key check ho rahi hai..."

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 622
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$15$1;->this$1:Lcom/khatapulse/app/MainActivity$15;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$15;->val$dialog:Landroid/app/AlertDialog;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 624
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$15$1;->this$1:Lcom/khatapulse/app/MainActivity$15;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$15;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-static {v0}, Lcom/khatapulse/app/MainActivity;->access$2400(Lcom/khatapulse/app/MainActivity;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/khatapulse/app/MainActivity$15$1$1;

    invoke-direct {v1, p0, p1}, Lcom/khatapulse/app/MainActivity$15$1$1;-><init>(Lcom/khatapulse/app/MainActivity$15$1;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 651
    return-void
.end method
