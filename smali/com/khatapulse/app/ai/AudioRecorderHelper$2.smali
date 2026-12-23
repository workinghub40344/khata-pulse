.class Lcom/khatapulse/app/ai/AudioRecorderHelper$2;
.super Ljava/lang/Object;
.source "AudioRecorderHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/ai/AudioRecorderHelper;->postError(Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/ai/AudioRecorderHelper;

.field final synthetic val$callback:Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/ai/AudioRecorderHelper;Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;Ljava/lang/String;)V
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

    .line 197
    iput-object p1, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$2;->this$0:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    iput-object p2, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$2;->val$callback:Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;

    iput-object p3, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$2;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 200
    iget-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$2;->val$callback:Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;

    if-eqz v0, :cond_0

    .line 201
    iget-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$2;->val$callback:Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;

    iget-object v1, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$2;->val$msg:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;->onError(Ljava/lang/String;)V

    .line 203
    :cond_0
    return-void
.end method
