.class Lcom/khatapulse/app/CustomerDetailActivity$17;
.super Ljava/lang/Object;
.source "CustomerDetailActivity.java"

# interfaces
.implements Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CustomerDetailActivity;->startVoiceRecording()V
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

    .line 474
    iput-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$17;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAutoStop([B)V
    .locals 1

    .line 483
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$17;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$1200(Lcom/khatapulse/app/CustomerDetailActivity;)V

    .line 484
    nop

    .line 487
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$17;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    .line 484
    if-eqz p1, :cond_0

    .line 485
    invoke-static {v0, p1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$1800(Lcom/khatapulse/app/CustomerDetailActivity;[B)V

    goto :goto_0

    .line 487
    :cond_0
    invoke-static {v0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$500(Lcom/khatapulse/app/CustomerDetailActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 489
    :goto_0
    return-void
.end method

.method public onError(Ljava/lang/String;)V
    .locals 2

    .line 493
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$17;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$1200(Lcom/khatapulse/app/CustomerDetailActivity;)V

    .line 494
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$17;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$500(Lcom/khatapulse/app/CustomerDetailActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 495
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$17;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 496
    return-void
.end method

.method public onProgress(II)V
    .locals 2

    .line 477
    iget-object p2, p0, Lcom/khatapulse/app/CustomerDetailActivity$17;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {p2}, Lcom/khatapulse/app/CustomerDetailActivity;->access$600(Lcom/khatapulse/app/CustomerDetailActivity;)Landroid/widget/TextView;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Sun rahe hain ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/khatapulse/app/CustomerDetailActivity$17;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$000(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/model/Customer;

    move-result-object v1

    iget-object v1, v1, Lcom/khatapulse/app/model/Customer;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")... "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "s (Stop dabayein)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 479
    return-void
.end method
