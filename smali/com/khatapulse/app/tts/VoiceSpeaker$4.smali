.class Lcom/khatapulse/app/tts/VoiceSpeaker$4;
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

.field final synthetic val$apiKey:Ljava/lang/String;

.field final synthetic val$cacheKey:Ljava/lang/String;

.field final synthetic val$seq:I

.field final synthetic val$text:Ljava/lang/String;

.field final synthetic val$voiceName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/tts/VoiceSpeaker;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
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

    .line 277
    iput-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    iput p2, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->val$seq:I

    iput-object p3, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->val$apiKey:Ljava/lang/String;

    iput-object p4, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->val$voiceName:Ljava/lang/String;

    iput-object p5, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->val$text:Ljava/lang/String;

    iput-object p6, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->val$cacheKey:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 280
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-static {v0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->access$200(Lcom/khatapulse/app/tts/VoiceSpeaker;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    iget v1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->val$seq:I

    if-eq v0, v1, :cond_0

    .line 281
    return-void

    .line 284
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->val$apiKey:Ljava/lang/String;

    iget-object v1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->val$voiceName:Ljava/lang/String;

    iget-object v2, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->val$text:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/khatapulse/app/ai/GeminiClient;->synthesizeHindiSpeech(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v0

    .line 285
    iget-object v1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-static {v1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->access$200(Lcom/khatapulse/app/tts/VoiceSpeaker;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    iget v2, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->val$seq:I

    if-eq v1, v2, :cond_1

    .line 286
    return-void

    .line 288
    :cond_1
    iget-object v1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-static {v1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->access$300(Lcom/khatapulse/app/tts/VoiceSpeaker;)Ljava/util/Map;

    move-result-object v1

    monitor-enter v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 289
    :try_start_1
    iget-object v2, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-static {v2}, Lcom/khatapulse/app/tts/VoiceSpeaker;->access$300(Lcom/khatapulse/app/tts/VoiceSpeaker;)Ljava/util/Map;

    move-result-object v2

    iget-object v3, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->val$cacheKey:Ljava/lang/String;

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 290
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 291
    :try_start_2
    iget-object v1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-static {v1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->access$500(Lcom/khatapulse/app/tts/VoiceSpeaker;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/khatapulse/app/tts/VoiceSpeaker$4$1;

    invoke-direct {v2, p0, v0}, Lcom/khatapulse/app/tts/VoiceSpeaker$4$1;-><init>(Lcom/khatapulse/app/tts/VoiceSpeaker$4;[B)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 309
    goto :goto_0

    .line 290
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 299
    :catch_0
    move-exception v0

    .line 301
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker$4;->this$0:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-static {v0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->access$500(Lcom/khatapulse/app/tts/VoiceSpeaker;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/khatapulse/app/tts/VoiceSpeaker$4$2;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/tts/VoiceSpeaker$4$2;-><init>(Lcom/khatapulse/app/tts/VoiceSpeaker$4;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 310
    :goto_0
    return-void
.end method
