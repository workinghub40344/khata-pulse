.class Lcom/khatapulse/app/tts/VoiceSpeaker$6;
.super Ljava/lang/Object;
.source "VoiceSpeaker.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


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

.field final synthetic val$displayText:Ljava/lang/String;

.field final synthetic val$seq:I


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

    .line 338
    iput-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$6;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    iput p2, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$6;->val$seq:I

    iput-object p3, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$6;->val$displayText:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaPlayer;II)Z
    .locals 0

    .line 341
    iget-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$6;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-static {p1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->access$700(Lcom/khatapulse/app/tts/VoiceSpeaker;)V

    .line 342
    iget-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$6;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-static {p1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->access$200(Lcom/khatapulse/app/tts/VoiceSpeaker;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p1

    iget p2, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$6;->val$seq:I

    if-ne p1, p2, :cond_0

    .line 343
    iget-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$6;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    iget-object p2, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$6;->val$displayText:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/khatapulse/app/tts/VoiceSpeaker;->access$600(Lcom/khatapulse/app/tts/VoiceSpeaker;Ljava/lang/String;)V

    .line 345
    :cond_0
    const/4 p1, 0x1

    return p1
.end method
