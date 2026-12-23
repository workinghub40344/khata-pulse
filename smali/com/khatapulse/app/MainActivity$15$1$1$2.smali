.class Lcom/khatapulse/app/MainActivity$15$1$1$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/MainActivity$15$1$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/khatapulse/app/MainActivity$15$1$1;

.field final synthetic val$e:Ljava/lang/Exception;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/MainActivity$15$1$1;Ljava/lang/Exception;)V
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

    .line 640
    iput-object p1, p0, Lcom/khatapulse/app/MainActivity$15$1$1$2;->this$3:Lcom/khatapulse/app/MainActivity$15$1$1;

    iput-object p2, p0, Lcom/khatapulse/app/MainActivity$15$1$1$2;->val$e:Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 643
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$15$1$1$2;->this$3:Lcom/khatapulse/app/MainActivity$15$1$1;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$15$1$1;->this$2:Lcom/khatapulse/app/MainActivity$15$1;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$15$1;->this$1:Lcom/khatapulse/app/MainActivity$15;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$15;->val$dialog:Landroid/app/AlertDialog;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 644
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$15$1$1$2;->this$3:Lcom/khatapulse/app/MainActivity$15$1$1;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$15$1$1;->this$2:Lcom/khatapulse/app/MainActivity$15$1;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$15$1;->this$1:Lcom/khatapulse/app/MainActivity$15;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$15;->val$tvStatus:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/khatapulse/app/MainActivity$15$1$1$2;->this$3:Lcom/khatapulse/app/MainActivity$15$1$1;

    iget-object v1, v1, Lcom/khatapulse/app/MainActivity$15$1$1;->this$2:Lcom/khatapulse/app/MainActivity$15$1;

    iget-object v1, v1, Lcom/khatapulse/app/MainActivity$15$1;->this$1:Lcom/khatapulse/app/MainActivity$15;

    iget-object v1, v1, Lcom/khatapulse/app/MainActivity$15;->this$0:Lcom/khatapulse/app/MainActivity;

    const v2, 0x7f01000c

    invoke-virtual {v1, v2}, Lcom/khatapulse/app/MainActivity;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 645
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$15$1$1$2;->this$3:Lcom/khatapulse/app/MainActivity$15$1$1;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$15$1$1;->this$2:Lcom/khatapulse/app/MainActivity$15$1;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$15$1;->this$1:Lcom/khatapulse/app/MainActivity$15;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$15;->val$tvStatus:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u2715 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/khatapulse/app/MainActivity$15$1$1$2;->val$e:Ljava/lang/Exception;

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 646
    return-void
.end method
