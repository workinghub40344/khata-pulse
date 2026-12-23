.class Lcom/khatapulse/app/tts/VoiceSpeaker$3;
.super Ljava/lang/Object;
.source "VoiceSpeaker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/tts/VoiceSpeaker;->speakNatural(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

.field final synthetic val$seq:I

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/tts/VoiceSpeaker;ILjava/lang/String;)V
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

    .line 268
    iput-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$3;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    iput p2, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$3;->val$seq:I

    iput-object p3, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$3;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 271
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$3;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-static {v0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->access$100(Lcom/khatapulse/app/tts/VoiceSpeaker;)Lcom/khatapulse/app/tts/VoiceSpeaker$SpeechStateListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$3;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-static {v0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->access$200(Lcom/khatapulse/app/tts/VoiceSpeaker;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    iget v1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$3;->val$seq:I

    if-ne v0, v1, :cond_0

    .line 272
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$3;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-static {v0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->access$100(Lcom/khatapulse/app/tts/VoiceSpeaker;)Lcom/khatapulse/app/tts/VoiceSpeaker$SpeechStateListener;

    move-result-object v0

    iget-object v1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$3;->val$text:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/khatapulse/app/tts/VoiceSpeaker$SpeechStateListener;->onSpeakingLoading(Ljava/lang/String;)V

    .line 274
    :cond_0
    return-void
.end method
