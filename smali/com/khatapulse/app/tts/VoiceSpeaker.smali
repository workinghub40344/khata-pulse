.class public Lcom/khatapulse/app/tts/VoiceSpeaker;
.super Ljava/lang/Object;
.source "VoiceSpeaker.java"

# interfaces
.implements Landroid/speech/tts/TextToSpeech$OnInitListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/khatapulse/app/tts/VoiceSpeaker$SpeechStateListener;
    }
.end annotation


# static fields
.field private static final EPSILON:D = 0.005

.field private static final MAX_CACHE_ITEMS:I = 0x10


# instance fields
.field private final appContext:Landroid/content/Context;

.field private final audioCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[B>;"
        }
    .end annotation
.end field

.field private listener:Lcom/khatapulse/app/tts/VoiceSpeaker$SpeechStateListener;

.field private final mainHandler:Landroid/os/Handler;

.field private mediaPlayer:Landroid/media/MediaPlayer;

.field private offlineInitialized:Z

.field private offlineTts:Landroid/speech/tts/TextToSpeech;

.field private pendingOfflineSpeech:Ljava/lang/String;

.field private final prefs:Lcom/khatapulse/app/PrefsManager;

.field private final requestSeq:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final ttsExecutor:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 5

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->mainHandler:Landroid/os/Handler;

    .line 48
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->ttsExecutor:Ljava/util/concurrent/ExecutorService;

    .line 49
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->requestSeq:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 51
    new-instance v0, Lcom/khatapulse/app/tts/VoiceSpeaker$1;

    const/high16 v2, 0x3f400000    # 0.75f

    const/4 v3, 0x1

    const/16 v4, 0x10

    invoke-direct {v0, p0, v4, v2, v3}, Lcom/khatapulse/app/tts/VoiceSpeaker$1;-><init>(Lcom/khatapulse/app/tts/VoiceSpeaker;IFZ)V

    iput-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->audioCache:Ljava/util/Map;

    .line 60
    iput-boolean v1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->offlineInitialized:Z

    .line 61
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->pendingOfflineSpeech:Ljava/lang/String;

    .line 65
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->appContext:Landroid/content/Context;

    .line 66
    new-instance p1, Lcom/khatapulse/app/PrefsManager;

    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->appContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/khatapulse/app/PrefsManager;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->prefs:Lcom/khatapulse/app/PrefsManager;

    .line 67
    new-instance p1, Landroid/speech/tts/TextToSpeech;

    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->appContext:Landroid/content/Context;

    invoke-direct {p1, v0, p0}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;)V

    iput-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->offlineTts:Landroid/speech/tts/TextToSpeech;

    .line 68
    return-void
.end method

.method static synthetic access$000(Lcom/khatapulse/app/tts/VoiceSpeaker;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->notifyFinished()V

    return-void
.end method

.method static synthetic access$100(Lcom/khatapulse/app/tts/VoiceSpeaker;)Lcom/khatapulse/app/tts/VoiceSpeaker$SpeechStateListener;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->listener:Lcom/khatapulse/app/tts/VoiceSpeaker$SpeechStateListener;

    return-object p0
.end method

.method static synthetic access$200(Lcom/khatapulse/app/tts/VoiceSpeaker;)Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->requestSeq:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method static synthetic access$300(Lcom/khatapulse/app/tts/VoiceSpeaker;)Ljava/util/Map;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->audioCache:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$400(Lcom/khatapulse/app/tts/VoiceSpeaker;ILjava/lang/String;[B)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2, p3}, Lcom/khatapulse/app/tts/VoiceSpeaker;->playWavBytes(ILjava/lang/String;[B)V

    return-void
.end method

.method static synthetic access$500(Lcom/khatapulse/app/tts/VoiceSpeaker;)Landroid/os/Handler;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->mainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$600(Lcom/khatapulse/app/tts/VoiceSpeaker;Ljava/lang/String;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->speakOffline(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Lcom/khatapulse/app/tts/VoiceSpeaker;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->releaseMediaPlayer()V

    return-void
.end method

.method private notifyFinished()V
    .locals 2

    .line 425
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/khatapulse/app/tts/VoiceSpeaker$8;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/tts/VoiceSpeaker$8;-><init>(Lcom/khatapulse/app/tts/VoiceSpeaker;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 433
    return-void
.end method

.method private playWavBytes(ILjava/lang/String;[B)V
    .locals 3

    .line 316
    :try_start_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->appContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "tts_voice.wav"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 317
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 318
    invoke-virtual {v1, p3}, Ljava/io/FileOutputStream;->write([B)V

    .line 319
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V

    .line 320
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 322
    invoke-direct {p0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->releaseMediaPlayer()V

    .line 323
    new-instance p3, Landroid/media/MediaPlayer;

    invoke-direct {p3}, Landroid/media/MediaPlayer;-><init>()V

    iput-object p3, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 324
    iget-object p3, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->mediaPlayer:Landroid/media/MediaPlayer;

    new-instance v1, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v1}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 325
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    .line 326
    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    .line 327
    invoke-virtual {v1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v1

    .line 324
    invoke-virtual {p3, v1}, Landroid/media/MediaPlayer;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    .line 328
    iget-object p3, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 329
    iget-object p3, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->mediaPlayer:Landroid/media/MediaPlayer;

    new-instance v0, Lcom/khatapulse/app/tts/VoiceSpeaker$5;

    invoke-direct {v0, p0, p1}, Lcom/khatapulse/app/tts/VoiceSpeaker$5;-><init>(Lcom/khatapulse/app/tts/VoiceSpeaker;I)V

    invoke-virtual {p3, v0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 338
    iget-object p3, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->mediaPlayer:Landroid/media/MediaPlayer;

    new-instance v0, Lcom/khatapulse/app/tts/VoiceSpeaker$6;

    invoke-direct {v0, p0, p1, p2}, Lcom/khatapulse/app/tts/VoiceSpeaker$6;-><init>(Lcom/khatapulse/app/tts/VoiceSpeaker;ILjava/lang/String;)V

    invoke-virtual {p3, v0}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 348
    iget-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepare()V

    .line 349
    iget-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    .line 351
    iget-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->listener:Lcom/khatapulse/app/tts/VoiceSpeaker$SpeechStateListener;

    if-eqz p1, :cond_0

    .line 352
    iget-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->listener:Lcom/khatapulse/app/tts/VoiceSpeaker$SpeechStateListener;

    invoke-interface {p1, p2}, Lcom/khatapulse/app/tts/VoiceSpeaker$SpeechStateListener;->onSpeakingStarted(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 357
    :cond_0
    goto :goto_0

    .line 354
    :catch_0
    move-exception p1

    .line 355
    invoke-direct {p0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->releaseMediaPlayer()V

    .line 356
    invoke-direct {p0, p2}, Lcom/khatapulse/app/tts/VoiceSpeaker;->speakOffline(Ljava/lang/String;)V

    .line 358
    :goto_0
    return-void
.end method

.method private releaseMediaPlayer()V
    .locals 1

    .line 395
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    .line 397
    :try_start_0
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 398
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 401
    :cond_0
    goto :goto_0

    .line 400
    :catch_0
    move-exception v0

    .line 403
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 405
    goto :goto_1

    .line 404
    :catch_1
    move-exception v0

    .line 406
    :goto_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 408
    :cond_1
    return-void
.end method

.method private selectBestIndianVoice(Ljava/util/Locale;)V
    .locals 7

    .line 128
    :try_start_0
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->offlineTts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->getVoices()Ljava/util/Set;

    move-result-object v0

    .line 129
    if-eqz v0, :cond_c

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_3

    .line 132
    :cond_0
    nop

    .line 133
    nop

    .line 134
    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p1

    .line 135
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/speech/tts/Voice;

    .line 136
    invoke-virtual {v3}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v4

    if-nez v4, :cond_1

    .line 137
    goto :goto_0

    .line 139
    :cond_1
    invoke-virtual {v3}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 140
    goto :goto_0

    .line 142
    :cond_2
    nop

    .line 143
    const-string v4, "IN"

    invoke-virtual {v3}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 144
    const/16 v4, 0xa

    goto :goto_1

    .line 143
    :cond_3
    const/4 v4, 0x0

    .line 146
    :goto_1
    invoke-virtual {v3}, Landroid/speech/tts/Voice;->isNetworkConnectionRequired()Z

    move-result v5

    if-nez v5, :cond_4

    .line 147
    add-int/lit8 v4, v4, 0x5

    .line 149
    :cond_4
    invoke-virtual {v3}, Landroid/speech/tts/Voice;->getQuality()I

    move-result v5

    const/16 v6, 0x190

    if-lt v5, v6, :cond_5

    .line 150
    add-int/lit8 v4, v4, 0x4

    .line 152
    :cond_5
    invoke-virtual {v3}, Landroid/speech/tts/Voice;->getName()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_6

    const-string v5, ""

    goto :goto_2

    :cond_6
    invoke-virtual {v3}, Landroid/speech/tts/Voice;->getName()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 153
    :goto_2
    const-string v6, "neural"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_7

    const-string v6, "network"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_7

    const-string v6, "local"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 154
    :cond_7
    add-int/lit8 v4, v4, 0x2

    .line 156
    :cond_8
    if-le v4, v2, :cond_9

    .line 157
    nop

    .line 158
    move-object v1, v3

    move v2, v4

    .line 160
    :cond_9
    goto :goto_0

    .line 161
    :cond_a
    if-eqz v1, :cond_b

    .line 162
    iget-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->offlineTts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {p1, v1}, Landroid/speech/tts/TextToSpeech;->setVoice(Landroid/speech/tts/Voice;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 165
    :cond_b
    goto :goto_4

    .line 130
    :cond_c
    :goto_3
    return-void

    .line 164
    :catch_0
    move-exception p1

    .line 166
    :goto_4
    return-void
.end method

.method private speakNatural(Ljava/lang/String;)V
    .locals 8

    .line 242
    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 245
    :cond_0
    invoke-direct {p0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->stopPlaybackOnly()V

    .line 246
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->requestSeq:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v3

    .line 248
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-virtual {v0}, Lcom/khatapulse/app/PrefsManager;->getSpeakerMode()Ljava/lang/String;

    move-result-object v0

    .line 249
    iget-object v1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-virtual {v1}, Lcom/khatapulse/app/PrefsManager;->getApiKey()Ljava/lang/String;

    move-result-object v4

    .line 251
    const-string v1, "OFFLINE_TTS"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    move-object v6, p1

    goto :goto_1

    .line 256
    :cond_1
    const-string v1, "AI_PUCK"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "Puck"

    goto :goto_0

    :cond_2
    const-string v0, "Kore"

    :goto_0
    move-object v5, v0

    .line 257
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 260
    iget-object v1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->audioCache:Ljava/util/Map;

    monitor-enter v1

    .line 261
    :try_start_0
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->audioCache:Ljava/util/Map;

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 262
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 263
    if-eqz v0, :cond_3

    .line 264
    invoke-direct {p0, v3, p1, v0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->playWavBytes(ILjava/lang/String;[B)V

    .line 265
    return-void

    .line 268
    :cond_3
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/khatapulse/app/tts/VoiceSpeaker$3;

    invoke-direct {v1, p0, v3, p1}, Lcom/khatapulse/app/tts/VoiceSpeaker$3;-><init>(Lcom/khatapulse/app/tts/VoiceSpeaker;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 277
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->ttsExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/khatapulse/app/tts/VoiceSpeaker$4;

    move-object v2, p0

    move-object v6, p1

    invoke-direct/range {v1 .. v7}, Lcom/khatapulse/app/tts/VoiceSpeaker$4;-><init>(Lcom/khatapulse/app/tts/VoiceSpeaker;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 312
    return-void

    .line 262
    :catchall_0
    move-exception v0

    move-object p1, v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    .line 251
    :cond_4
    move-object v6, p1

    .line 252
    :goto_1
    invoke-direct {p0, v6}, Lcom/khatapulse/app/tts/VoiceSpeaker;->speakOffline(Ljava/lang/String;)V

    .line 253
    return-void

    .line 243
    :cond_5
    :goto_2
    return-void
.end method

.method private speakOffline(Ljava/lang/String;)V
    .locals 4

    .line 361
    iget-boolean v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->offlineInitialized:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->offlineTts:Landroid/speech/tts/TextToSpeech;

    if-nez v0, :cond_0

    goto :goto_0

    .line 365
    :cond_0
    invoke-virtual {p0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->applyLanguage()V

    .line 366
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/khatapulse/app/tts/VoiceSpeaker$7;

    invoke-direct {v1, p0, p1}, Lcom/khatapulse/app/tts/VoiceSpeaker$7;-><init>(Lcom/khatapulse/app/tts/VoiceSpeaker;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 374
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->offlineTts:Landroid/speech/tts/TextToSpeech;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "udhaar_utt_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, p1, v2, v3, v1}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/CharSequence;ILandroid/os/Bundle;Ljava/lang/String;)I

    .line 375
    return-void

    .line 362
    :cond_1
    :goto_0
    iput-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->pendingOfflineSpeech:Ljava/lang/String;

    .line 363
    return-void
.end method

.method private stopPlaybackOnly()V
    .locals 1

    .line 384
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->pendingOfflineSpeech:Ljava/lang/String;

    .line 385
    invoke-direct {p0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->releaseMediaPlayer()V

    .line 386
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->offlineTts:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_0

    .line 388
    :try_start_0
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->offlineTts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->stop()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 390
    goto :goto_0

    .line 389
    :catch_0
    move-exception v0

    .line 392
    :cond_0
    :goto_0
    return-void
.end method


# virtual methods
.method public applyLanguage()V
    .locals 3

    .line 111
    iget-boolean v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->offlineInitialized:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->offlineTts:Landroid/speech/tts/TextToSpeech;

    if-nez v0, :cond_0

    goto :goto_0

    .line 114
    :cond_0
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-virtual {v0}, Lcom/khatapulse/app/PrefsManager;->getTtsLang()Ljava/lang/String;

    move-result-object v0

    .line 115
    invoke-static {v0}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v0

    .line 116
    iget-object v1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->offlineTts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v1, v0}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    move-result v1

    .line 117
    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    const/4 v2, -0x2

    if-ne v1, v2, :cond_2

    .line 118
    :cond_1
    const-string v1, "hi-IN"

    invoke-static {v1}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v1

    .line 119
    iget-object v2, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->offlineTts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v2, v1}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    move-result v1

    if-gez v1, :cond_2

    .line 120
    iget-object v1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->offlineTts:Landroid/speech/tts/TextToSpeech;

    const-string v2, "en-IN"

    invoke-static {v2}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    .line 123
    :cond_2
    invoke-direct {p0, v0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->selectBestIndianVoice(Ljava/util/Locale;)V

    .line 124
    return-void

    .line 112
    :cond_3
    :goto_0
    return-void
.end method

.method public onInit(I)V
    .locals 1

    .line 76
    if-nez p1, :cond_0

    .line 77
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->offlineInitialized:Z

    .line 78
    invoke-virtual {p0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->applyLanguage()V

    .line 79
    iget-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->offlineTts:Landroid/speech/tts/TextToSpeech;

    const v0, 0x3f6b851f    # 0.92f

    invoke-virtual {p1, v0}, Landroid/speech/tts/TextToSpeech;->setSpeechRate(F)I

    .line 80
    iget-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->offlineTts:Landroid/speech/tts/TextToSpeech;

    const v0, 0x3f828f5c    # 1.02f

    invoke-virtual {p1, v0}, Landroid/speech/tts/TextToSpeech;->setPitch(F)I

    .line 81
    iget-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->offlineTts:Landroid/speech/tts/TextToSpeech;

    new-instance v0, Lcom/khatapulse/app/tts/VoiceSpeaker$2;

    invoke-direct {v0, p0}, Lcom/khatapulse/app/tts/VoiceSpeaker$2;-><init>(Lcom/khatapulse/app/tts/VoiceSpeaker;)V

    invoke-virtual {p1, v0}, Landroid/speech/tts/TextToSpeech;->setOnUtteranceProgressListener(Landroid/speech/tts/UtteranceProgressListener;)I

    .line 102
    iget-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->pendingOfflineSpeech:Ljava/lang/String;

    if-eqz p1, :cond_0

    .line 103
    iget-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->pendingOfflineSpeech:Ljava/lang/String;

    .line 104
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->pendingOfflineSpeech:Ljava/lang/String;

    .line 105
    invoke-direct {p0, p1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->speakOffline(Ljava/lang/String;)V

    .line 108
    :cond_0
    return-void
.end method

.method public setListener(Lcom/khatapulse/app/tts/VoiceSpeaker$SpeechStateListener;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->listener:Lcom/khatapulse/app/tts/VoiceSpeaker$SpeechStateListener;

    .line 72
    return-void
.end method

.method public shutdown()V
    .locals 1

    .line 411
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->requestSeq:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 412
    invoke-direct {p0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->stopPlaybackOnly()V

    .line 413
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->offlineTts:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_0

    .line 415
    :try_start_0
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->offlineTts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->shutdown()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 417
    goto :goto_0

    .line 416
    :catch_0
    move-exception v0

    .line 418
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->offlineTts:Landroid/speech/tts/TextToSpeech;

    .line 420
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->offlineInitialized:Z

    .line 421
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->ttsExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 422
    return-void
.end method

.method public speakCustomerLedger(Lcom/khatapulse/app/model/Customer;Ljava/util/List;)Ljava/lang/String;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/khatapulse/app/model/Customer;",
            "Ljava/util/List<",
            "Lcom/khatapulse/app/model/Transaction;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 170
    if-nez p1, :cond_0

    .line 171
    const-string p1, ""

    return-object p1

    .line 173
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 174
    iget-wide v1, p1, Lcom/khatapulse/app/model/Customer;->netBalance:D

    .line 175
    invoke-static {v1, v2}, Lcom/khatapulse/app/tts/HindiNumberConverter;->formatRupeesInHindi(D)Ljava/lang/String;

    move-result-object v3

    .line 177
    const-wide v4, 0x3f747ae147ae147bL    # 0.005

    cmpl-double v4, v1, v4

    const-string v5, "\u092d\u093e\u0908, "

    if-lez v4, :cond_1

    .line 178
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p1, p1, Lcom/khatapulse/app/model/Customer;->name:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " \u0938\u0947 "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " \u0932\u0947\u0928\u0947 \u0939\u0948\u0902"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 179
    :cond_1
    const-wide v6, -0x408b851eb851eb85L    # -0.005

    cmpg-double v1, v1, v6

    if-gez v1, :cond_2

    .line 180
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p1, p1, Lcom/khatapulse/app/model/Customer;->name:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " \u0915\u094b "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " \u0926\u0947\u0928\u0947 \u0939\u0948\u0902"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 182
    :cond_2
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p1, p1, Lcom/khatapulse/app/model/Customer;->name:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " \u0915\u093e \u0939\u093f\u0938\u093e\u092c \u0915\u094d\u0932\u093f\u092f\u0930 \u0939\u0948"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 185
    :goto_0
    if-eqz p2, :cond_3

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    .line 186
    const/4 p1, 0x0

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/khatapulse/app/model/Transaction;

    .line 187
    iget-object p2, p1, Lcom/khatapulse/app/model/Transaction;->reason:Ljava/lang/String;

    if-eqz p2, :cond_3

    iget-object p2, p1, Lcom/khatapulse/app/model/Transaction;->reason:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_3

    .line 188
    const-string p2, ", "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p1, p1, Lcom/khatapulse/app/model/Transaction;->reason:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 191
    :cond_3
    const-string p1, "\u0964"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 193
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 194
    invoke-direct {p0, p1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->speakNatural(Ljava/lang/String;)V

    .line 195
    return-object p1
.end method

.method public speakRaw(Ljava/lang/String;)V
    .locals 0

    .line 238
    invoke-direct {p0, p1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->speakNatural(Ljava/lang/String;)V

    .line 239
    return-void
.end method

.method public speakSingleTransaction(Ljava/lang/String;Lcom/khatapulse/app/model/Transaction;)Ljava/lang/String;
    .locals 6

    .line 200
    if-nez p2, :cond_0

    .line 201
    const-string p1, ""

    return-object p1

    .line 203
    :cond_0
    iget-wide v0, p2, Lcom/khatapulse/app/model/Transaction;->amount:D

    invoke-static {v0, v1}, Lcom/khatapulse/app/tts/HindiNumberConverter;->formatRupeesInHindi(D)Ljava/lang/String;

    move-result-object v0

    .line 204
    iget-wide v1, p2, Lcom/khatapulse/app/model/Transaction;->entryTimestamp:J

    invoke-static {v1, v2}, Lcom/khatapulse/app/ui/FormatUtils;->formatSpokenDate(J)Ljava/lang/String;

    move-result-object v1

    .line 205
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 206
    const-string v3, "GAVE"

    iget-object v4, p2, Lcom/khatapulse/app/model/Transaction;->type:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, " "

    const-string v5, "\u092d\u093e\u0908, "

    if-eqz v3, :cond_1

    .line 207
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " \u0915\u094b "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 208
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u0926\u093f\u090f \u0925\u0947"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 210
    :cond_1
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " \u0938\u0947 "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 211
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u0932\u093f\u090f \u0925\u0947"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 213
    :goto_0
    iget-object p1, p2, Lcom/khatapulse/app/model/Transaction;->reason:Ljava/lang/String;

    if-eqz p1, :cond_2

    iget-object p1, p2, Lcom/khatapulse/app/model/Transaction;->reason:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 214
    const-string p1, ", "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p2, Lcom/khatapulse/app/model/Transaction;->reason:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    :cond_2
    const-string p1, "\u0964"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 217
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 218
    invoke-direct {p0, p1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->speakNatural(Ljava/lang/String;)V

    .line 219
    return-object p1
.end method

.method public speakTestMessage()V
    .locals 1

    .line 233
    const-string v0, "\u0928\u092e\u0938\u094d\u0924\u0947! \u0909\u0927\u093e\u0930 \u0916\u093e\u0924\u093e \u0938\u094d\u092a\u0940\u0915\u0930 \u092c\u093f\u0932\u094d\u0915\u0941\u0932 \u0938\u0939\u0940 \u0915\u093e\u092e \u0915\u0930 \u0930\u0939\u093e \u0939\u0948\u0964 \u090f\u0915, \u0926\u094b, \u0924\u0940\u0928, \u091a\u093e\u0930, \u092a\u093e\u0901\u091a \u0938\u094c \u0930\u0941\u092a\u092f\u0947\u0964"

    invoke-direct {p0, v0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->speakNatural(Ljava/lang/String;)V

    .line 235
    return-void
.end method

.method public speakTotalSummary(DD)Ljava/lang/String;
    .locals 0

    .line 224
    invoke-static {p1, p2}, Lcom/khatapulse/app/tts/HindiNumberConverter;->formatRupeesInHindi(D)Ljava/lang/String;

    move-result-object p1

    .line 225
    invoke-static {p3, p4}, Lcom/khatapulse/app/tts/HindiNumberConverter;->formatRupeesInHindi(D)Ljava/lang/String;

    move-result-object p2

    .line 226
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "\u092d\u093e\u0908, \u0915\u0941\u0932 "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " \u0932\u0947\u0928\u0947 \u0939\u0948\u0902, \u0914\u0930 "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u0926\u0947\u0928\u0947 \u0939\u0948\u0902\u0964"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 228
    invoke-direct {p0, p1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->speakNatural(Ljava/lang/String;)V

    .line 229
    return-object p1
.end method

.method public stop()V
    .locals 1

    .line 378
    iget-object v0, p0, Lcom/khatapulse/app/tts/VoiceSpeaker;->requestSeq:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 379
    invoke-direct {p0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->stopPlaybackOnly()V

    .line 380
    invoke-direct {p0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->notifyFinished()V

    .line 381
    return-void
.end method
