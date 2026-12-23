.class Lcom/khatapulse/app/tts/VoiceSpeaker$2;
.super Landroid/speech/tts/UtteranceProgressListener;
.source "VoiceSpeaker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/tts/VoiceSpeaker;->onInit(I)V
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

    .line 81
    iput-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$2;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-direct {p0}, Landroid/speech/tts/UtteranceProgressListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDone(Ljava/lang/String;)V
    .locals 0

    .line 88
    iget-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$2;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-static {p1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->access$000(Lcom/khatapulse/app/tts/VoiceSpeaker;)V

    .line 89
    return-void
.end method

.method public onError(Ljava/lang/String;)V
    .locals 0

    .line 99
    iget-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$2;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-static {p1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->access$000(Lcom/khatapulse/app/tts/VoiceSpeaker;)V

    .line 100
    return-void
.end method

.method public onError(Ljava/lang/String;I)V
    .locals 0

    .line 93
    iget-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$2;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-static {p1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->access$000(Lcom/khatapulse/app/tts/VoiceSpeaker;)V

    .line 94
    return-void
.end method

.method public onStart(Ljava/lang/String;)V
    .locals 0

    .line 84
    return-void
.end method
