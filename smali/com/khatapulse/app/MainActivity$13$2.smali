.class Lcom/khatapulse/app/MainActivity$13$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/MainActivity$13;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/khatapulse/app/MainActivity$13;

.field final synthetic val$e:Ljava/lang/Exception;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/MainActivity$13;Ljava/lang/Exception;)V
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

    .line 452
    iput-object p1, p0, Lcom/khatapulse/app/MainActivity$13$2;->this$1:Lcom/khatapulse/app/MainActivity$13;

    iput-object p2, p0, Lcom/khatapulse/app/MainActivity$13$2;->val$e:Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 455
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$13$2;->this$1:Lcom/khatapulse/app/MainActivity$13;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$13;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-static {v0}, Lcom/khatapulse/app/MainActivity;->access$2100(Lcom/khatapulse/app/MainActivity;)V

    .line 456
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/khatapulse/app/MainActivity$13$2;->this$1:Lcom/khatapulse/app/MainActivity$13;

    iget-object v1, v1, Lcom/khatapulse/app/MainActivity$13;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 457
    const-string v1, "AI Error"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/khatapulse/app/MainActivity$13$2;->val$e:Ljava/lang/Exception;

    .line 458
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 459
    const-string v1, "Theek hai"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 460
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 461
    return-void
.end method
