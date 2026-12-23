.class Lcom/khatapulse/app/MainActivity$12;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/MainActivity;->startVoiceRecording()V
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

    .line 387
    iput-object p1, p0, Lcom/khatapulse/app/MainActivity$12;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAutoStop([B)V
    .locals 1

    .line 397
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$12;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-static {v0}, Lcom/khatapulse/app/MainActivity;->access$1300(Lcom/khatapulse/app/MainActivity;)V

    .line 398
    nop

    .line 401
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$12;->this$0:Lcom/khatapulse/app/MainActivity;

    .line 398
    if-eqz p1, :cond_0

    .line 399
    invoke-static {v0, p1}, Lcom/khatapulse/app/MainActivity;->access$1800(Lcom/khatapulse/app/MainActivity;[B)V

    goto :goto_0

    .line 401
    :cond_0
    invoke-static {v0}, Lcom/khatapulse/app/MainActivity;->access$500(Lcom/khatapulse/app/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 403
    :goto_0
    return-void
.end method

.method public onError(Ljava/lang/String;)V
    .locals 2

    .line 407
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$12;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-static {v0}, Lcom/khatapulse/app/MainActivity;->access$1300(Lcom/khatapulse/app/MainActivity;)V

    .line 408
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$12;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-static {v0}, Lcom/khatapulse/app/MainActivity;->access$500(Lcom/khatapulse/app/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 409
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$12;->this$0:Lcom/khatapulse/app/MainActivity;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 410
    return-void
.end method

.method public onProgress(II)V
    .locals 3

    .line 390
    const/16 v0, 0xf

    if-le p2, v0, :cond_0

    const-string p2, " \ud83c\udf99"

    goto :goto_0

    :cond_0
    const-string p2, " \u2022"

    .line 391
    :goto_0
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$12;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-static {v0}, Lcom/khatapulse/app/MainActivity;->access$600(Lcom/khatapulse/app/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Sun rahe hain... "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Lcom/khatapulse/app/MainActivity;->access$1700(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "  (Rukne ke liye Stop dabayein)"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 393
    return-void
.end method
