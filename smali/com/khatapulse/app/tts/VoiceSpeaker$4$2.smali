.class Lcom/khatapulse/app/tts/VoiceSpeaker$4$2;
.super Ljava/lang/Object;
.source "VoiceSpeaker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/tts/VoiceSpeaker$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/khatapulse/app/tts/VoiceSpeaker$4;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/tts/VoiceSpeaker$4;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 301
    iput-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4$2;->this$1:Lcom/khatapulse/app/tts/VoiceSpeaker$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 304
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4$2;->this$1:Lcom/khatapulse/app/tts/VoiceSpeaker$4;

    iget-object v0, v0, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-static {v0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->access$200(Lcom/khatapulse/app/tts/VoiceSpeaker;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    iget-object v1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4$2;->this$1:Lcom/khatapulse/app/tts/VoiceSpeaker$4;

    iget v1, v1, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->val$seq:I

    if-ne v0, v1, :cond_0

    .line 305
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4$2;->this$1:Lcom/khatapulse/app/tts/VoiceSpeaker$4;

    iget-object v0, v0, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    iget-object v1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4$2;->this$1:Lcom/khatapulse/app/tts/VoiceSpeaker$4;

    iget-object v1, v1, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->val$text:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->access$600(Lcom/khatapulse/app/tts/VoiceSpeaker;Ljava/lang/String;)V

    .line 307
    :cond_0
    return-void
.end method
