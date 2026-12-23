.class Lcom/khatapulse/app/tts/VoiceSpeaker$4$1;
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

.field final synthetic val$wav:[B


# direct methods
.method constructor <init>(Lcom/khatapulse/app/tts/VoiceSpeaker$4;[B)V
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

    .line 291
    iput-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4$1;->this$1:Lcom/khatapulse/app/tts/VoiceSpeaker$4;

    iput-object p2, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4$1;->val$wav:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 294
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4$1;->this$1:Lcom/khatapulse/app/tts/VoiceSpeaker$4;

    iget-object v0, v0, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-static {v0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->access$200(Lcom/khatapulse/app/tts/VoiceSpeaker;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    iget-object v1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4$1;->this$1:Lcom/khatapulse/app/tts/VoiceSpeaker$4;

    iget v1, v1, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->val$seq:I

    if-ne v0, v1, :cond_0

    .line 295
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4$1;->this$1:Lcom/khatapulse/app/tts/VoiceSpeaker$4;

    iget-object v0, v0, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    iget-object v1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4$1;->this$1:Lcom/khatapulse/app/tts/VoiceSpeaker$4;

    iget v1, v1, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->val$seq:I

    iget-object v2, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4$1;->this$1:Lcom/khatapulse/app/tts/VoiceSpeaker$4;

    iget-object v2, v2, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->val$text:Ljava/lang/String;

    iget-object v3, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4$1;->val$wav:[B

    invoke-static {v0, v1, v2, v3}, Lcom/khatapulse/app/tts/VoiceSpeaker;->access$400(Lcom/khatapulse/app/tts/VoiceSpeaker;ILjava/lang/String;[B)V

    .line 297
    :cond_0
    return-void
.end method
