.class Lcom/khatapulse/app/MainActivity$9;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/MainActivity;->setupListeners()V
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

    .line 246
    iput-object p1, p0, Lcom/khatapulse/app/MainActivity$9;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 249
    iget-object p1, p0, Lcom/khatapulse/app/MainActivity$9;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-static {p1}, Lcom/khatapulse/app/MainActivity;->access$300(Lcom/khatapulse/app/MainActivity;)Lcom/khatapulse/app/ai/AudioRecorderHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->isRecording()Z

    move-result p1

    .line 254
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$9;->this$0:Lcom/khatapulse/app/MainActivity;

    .line 249
    const/16 v1, 0x8

    if-eqz p1, :cond_0

    .line 250
    invoke-static {v0}, Lcom/khatapulse/app/MainActivity;->access$300(Lcom/khatapulse/app/MainActivity;)Lcom/khatapulse/app/ai/AudioRecorderHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->cancel()V

    .line 251
    iget-object p1, p0, Lcom/khatapulse/app/MainActivity$9;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-static {p1}, Lcom/khatapulse/app/MainActivity;->access$1300(Lcom/khatapulse/app/MainActivity;)V

    .line 252
    iget-object p1, p0, Lcom/khatapulse/app/MainActivity$9;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-static {p1}, Lcom/khatapulse/app/MainActivity;->access$500(Lcom/khatapulse/app/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 254
    :cond_0
    invoke-static {v0}, Lcom/khatapulse/app/MainActivity;->access$200(Lcom/khatapulse/app/MainActivity;)Lcom/khatapulse/app/tts/VoiceSpeaker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->stop()V

    .line 255
    iget-object p1, p0, Lcom/khatapulse/app/MainActivity$9;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-static {p1}, Lcom/khatapulse/app/MainActivity;->access$500(Lcom/khatapulse/app/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 257
    :goto_0
    return-void
.end method
