.class Lcom/khatapulse/app/tts/VoiceSpeaker$8;
.super Ljava/lang/Object;
.source "VoiceSpeaker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/tts/VoiceSpeaker;->notifyFinished()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/tts/VoiceSpeaker;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 425
    iput-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$8;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 428
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$8;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-static {v0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->access$100(Lcom/khatapulse/app/tts/VoiceSpeaker;)Lcom/khatapulse/app/tts/VoiceSpeaker$SpeechStateListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 429
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$8;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-static {v0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->access$100(Lcom/khatapulse/app/tts/VoiceSpeaker;)Lcom/khatapulse/app/tts/VoiceSpeaker$SpeechStateListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/khatapulse/app/tts/VoiceSpeaker$SpeechStateListener;->onSpeakingFinished()V

    .line 431
    :cond_0
    return-void
.end method
