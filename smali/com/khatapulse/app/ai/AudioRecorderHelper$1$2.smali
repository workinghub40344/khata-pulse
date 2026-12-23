.class Lcom/khatapulse/app/ai/AudioRecorderHelper$1$2;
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

.field final synthetic val$wav:[B


# direct methods
.method constructor <init>(Lcom/khatapulse/app/ai/AudioRecorderHelper$1;[B)V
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

    .line 124
    iput-object p1, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1$2;->this$1:Lcom/khatapulse/app/ai/AudioRecorderHelper$1;

    iput-object p2, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1$2;->val$wav:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 127
    iget-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1$2;->this$1:Lcom/khatapulse/app/ai/AudioRecorderHelper$1;

    iget-object v0, v0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1;->val$callback:Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;

    if-eqz v0, :cond_0

    .line 128
    iget-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1$2;->this$1:Lcom/khatapulse/app/ai/AudioRecorderHelper$1;

    iget-object v0, v0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1;->val$callback:Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;

    iget-object v1, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1$2;->val$wav:[B

    invoke-interface {v0, v1}, Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;->onAutoStop([B)V

    .line 130
    :cond_0
    return-void
.end method
