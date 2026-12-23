.class Lcom/khatapulse/app/tts/VoiceSpeaker$5;
.super Ljava/lang/Object;
.source "VoiceSpeaker.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/tts/VoiceSpeaker;->playWavBytes(ILjava/lang/String;[B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

.field final synthetic val$seq:I


# direct methods
.method constructor <init>(Lcom/khatapulse/app/tts/VoiceSpeaker;I)V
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

    .line 329
    iput-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$5;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    iput p2, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$5;->val$seq:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 1

    .line 332
    iget-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$5;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-static {p1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->access$700(Lcom/khatapulse/app/tts/VoiceSpeaker;)V

    .line 333
    iget-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$5;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-static {p1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->access$200(Lcom/khatapulse/app/tts/VoiceSpeaker;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p1

    iget v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$5;->val$seq:I

    if-ne p1, v0, :cond_0

    .line 334
    iget-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$5;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-static {p1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->access$000(Lcom/khatapulse/app/tts/VoiceSpeaker;)V

    .line 336
    :cond_0
    return-void
.end method
