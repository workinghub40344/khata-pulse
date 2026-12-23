.class Lcom/khatapulse/app/SettingsActivity$14$2;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/SettingsActivity$14;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/khatapulse/app/SettingsActivity$14;

.field final synthetic val$e:Ljava/lang/Exception;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/SettingsActivity$14;Ljava/lang/Exception;)V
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

    .line 376
    iput-object p1, p0, Lcom/khatapulse/app/SettingsActivity$14$2;->this$1:Lcom/khatapulse/app/SettingsActivity$14;

    iput-object p2, p0, Lcom/khatapulse/app/SettingsActivity$14$2;->val$e:Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 379
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity$14$2;->this$1:Lcom/khatapulse/app/SettingsActivity$14;

    iget-object v0, v0, Lcom/khatapulse/app/SettingsActivity$14;->this$0:Lcom/khatapulse/app/SettingsActivity;

    invoke-static {v0}, Lcom/khatapulse/app/SettingsActivity;->access$800(Lcom/khatapulse/app/SettingsActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/khatapulse/app/SettingsActivity$14$2;->this$1:Lcom/khatapulse/app/SettingsActivity$14;

    iget-object v1, v1, Lcom/khatapulse/app/SettingsActivity$14;->this$0:Lcom/khatapulse/app/SettingsActivity;

    const v2, 0x7f01000c

    invoke-virtual {v1, v2}, Lcom/khatapulse/app/SettingsActivity;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 380
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity$14$2;->this$1:Lcom/khatapulse/app/SettingsActivity$14;

    iget-object v0, v0, Lcom/khatapulse/app/SettingsActivity$14;->this$0:Lcom/khatapulse/app/SettingsActivity;

    invoke-static {v0}, Lcom/khatapulse/app/SettingsActivity;->access$800(Lcom/khatapulse/app/SettingsActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u2715 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/khatapulse/app/SettingsActivity$14$2;->val$e:Ljava/lang/Exception;

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 381
    return-void
.end method
