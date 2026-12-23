.class Lcom/khatapulse/app/ai/AudioRecorderHelper$1$1;
.super Ljava/lang/Object;
.source "AudioRecorderHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/ai/AudioRecorderHelper$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/khatapulse/app/ai/AudioRecorderHelper$1;

.field final synthetic val$amp:I

.field final synthetic val$secs:I


# direct methods
.method constructor <init>(Lcom/khatapulse/app/ai/AudioRecorderHelper$1;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 103
    iput-object p1, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1$1;->this$1:Lcom/khatapulse/app/ai/AudioRecorderHelper$1;

    iput p2, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1$1;->val$secs:I

    iput p3, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1$1;->val$amp:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 106
    iget-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1$1;->this$1:Lcom/khatapulse/app/ai/AudioRecorderHelper$1;

    iget-object v0, v0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1;->val$callback:Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1$1;->this$1:Lcom/khatapulse/app/ai/AudioRecorderHelper$1;

    iget-object v0, v0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1;->this$0:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    invoke-static {v0}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->access$000(Lcom/khatapulse/app/ai/AudioRecorderHelper;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 107
    iget-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1$1;->this$1:Lcom/khatapulse/app/ai/AudioRecorderHelper$1;

    iget-object v0, v0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1;->val$callback:Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;

    iget v1, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1$1;->val$secs:I

    iget v2, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1$1;->val$amp:I

    invoke-interface {v0, v1, v2}, Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;->onProgress(II)V

    .line 109
    :cond_0
    return-void
.end method
