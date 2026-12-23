.class Lcom/khatapulse/app/CustomerDetailActivity$11;
.super Ljava/lang/Object;
.source "CustomerDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 237
    iput-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$11;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 240
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$11;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$300(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/ai/AudioRecorderHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->isRecording()Z

    move-result p1

    .line 245
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$11;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    .line 240
    const/16 v1, 0x8

    if-eqz p1, :cond_0

    .line 241
    invoke-static {v0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$300(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/ai/AudioRecorderHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->cancel()V

    .line 242
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$11;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$1200(Lcom/khatapulse/app/CustomerDetailActivity;)V

    .line 243
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$11;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$500(Lcom/khatapulse/app/CustomerDetailActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 245
    :cond_0
    invoke-static {v0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$100(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/tts/VoiceSpeaker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->stop()V

    .line 246
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$11;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$500(Lcom/khatapulse/app/CustomerDetailActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 248
    :goto_0
    return-void
.end method
