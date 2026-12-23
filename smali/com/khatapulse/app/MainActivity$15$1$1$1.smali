.class Lcom/khatapulse/app/MainActivity$15$1$1$1;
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


# direct methods
.method constructor <init>(Lcom/khatapulse/app/MainActivity$15$1$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 629
    iput-object p1, p0, Lcom/khatapulse/app/MainActivity$15$1$1$1;->this$3:Lcom/khatapulse/app/MainActivity$15$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 632
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$15$1$1$1;->this$3:Lcom/khatapulse/app/MainActivity$15$1$1;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$15$1$1;->this$2:Lcom/khatapulse/app/MainActivity$15$1;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$15$1;->this$1:Lcom/khatapulse/app/MainActivity$15;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$15;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-static {v0}, Lcom/khatapulse/app/MainActivity;->access$2300(Lcom/khatapulse/app/MainActivity;)Lcom/khatapulse/app/PrefsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/khatapulse/app/MainActivity$15$1$1$1;->this$3:Lcom/khatapulse/app/MainActivity$15$1$1;

    iget-object v1, v1, Lcom/khatapulse/app/MainActivity$15$1$1;->val$key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/khatapulse/app/PrefsManager;->setApiKey(Ljava/lang/String;)V

    .line 633
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$15$1$1$1;->this$3:Lcom/khatapulse/app/MainActivity$15$1$1;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$15$1$1;->this$2:Lcom/khatapulse/app/MainActivity$15$1;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$15$1;->this$1:Lcom/khatapulse/app/MainActivity$15;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$15;->val$dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 634
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$15$1$1$1;->this$3:Lcom/khatapulse/app/MainActivity$15$1$1;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$15$1$1;->this$2:Lcom/khatapulse/app/MainActivity$15$1;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$15$1;->this$1:Lcom/khatapulse/app/MainActivity$15;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$15;->this$0:Lcom/khatapulse/app/MainActivity;

    const-string v1, "\u2713 API Key save aur verify ho gayi!"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 636
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 637
    return-void
.end method
