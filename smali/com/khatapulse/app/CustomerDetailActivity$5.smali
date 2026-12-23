.class Lcom/khatapulse/app/CustomerDetailActivity$5;
.super Ljava/lang/Object;
.source "CustomerDetailActivity.java"

# interfaces
.implements Lcom/khatapulse/app/tts/VoiceSpeaker$SpeechStateListener;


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

    .line 173
    iput-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$5;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSpeakingFinished()V
    .locals 2

    .line 196
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$5;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$300(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/ai/AudioRecorderHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->isRecording()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$5;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$400(Lcom/khatapulse/app/CustomerDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 197
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$5;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$500(Lcom/khatapulse/app/CustomerDetailActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 199
    :cond_0
    return-void
.end method

.method public onSpeakingLoading(Ljava/lang/String;)V
    .locals 2

    .line 176
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$5;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$300(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/ai/AudioRecorderHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->isRecording()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$5;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$400(Lcom/khatapulse/app/CustomerDetailActivity;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 177
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$5;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$500(Lcom/khatapulse/app/CustomerDetailActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 178
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$5;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$600(Lcom/khatapulse/app/CustomerDetailActivity;)Landroid/widget/TextView;

    move-result-object p1

    const-string v1, "\u23f3 \u092a\u094d\u0930\u093e\u0915\u0943\u0924\u093f\u0915 \u0939\u093f\u0902\u0926\u0940 \u0906\u0935\u093e\u091c\u093c \u0924\u0948\u092f\u093e\u0930 \u0939\u094b \u0930\u0939\u0940 \u0939\u0948..."

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 179
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$5;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$700(Lcom/khatapulse/app/CustomerDetailActivity;)Landroid/widget/TextView;

    move-result-object p1

    const-string v1, "Stop"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 180
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$5;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$700(Lcom/khatapulse/app/CustomerDetailActivity;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 182
    :cond_0
    return-void
.end method

.method public onSpeakingStarted(Ljava/lang/String;)V
    .locals 4

    .line 186
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$5;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$300(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/ai/AudioRecorderHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->isRecording()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$5;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$400(Lcom/khatapulse/app/CustomerDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 187
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$5;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$500(Lcom/khatapulse/app/CustomerDetailActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 188
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$5;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$600(Lcom/khatapulse/app/CustomerDetailActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\ud83d\udd0a "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 189
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$5;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$700(Lcom/khatapulse/app/CustomerDetailActivity;)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, "Stop"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 190
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$5;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$700(Lcom/khatapulse/app/CustomerDetailActivity;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 192
    :cond_0
    return-void
.end method
