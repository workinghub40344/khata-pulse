.class public Lcom/khatapulse/app/ai/AudioRecorderHelper;
.super Ljava/lang/Object;
.source "AudioRecorderHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;
    }
.end annotation


# static fields
.field private static final MAX_DURATION_MS:I = 0x7530

.field private static final SAMPLE_RATE:I = 0x3e80


# instance fields
.field private audioRecord:Landroid/media/AudioRecord;

.field private volatile isRecording:Z

.field private final mainHandler:Landroid/os/Handler;

.field private pcmBuffer:Ljava/io/ByteArrayOutputStream;

.field private recordThread:Ljava/lang/Thread;

.field private startTimeMs:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->mainHandler:Landroid/os/Handler;

    .line 28
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->isRecording:Z

    return-void
.end method

.method static synthetic access$000(Lcom/khatapulse/app/ai/AudioRecorderHelper;)Z
    .locals 0

    .line 16
    iget-boolean p0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->isRecording:Z

    return p0
.end method

.method static synthetic access$002(Lcom/khatapulse/app/ai/AudioRecorderHelper;Z)Z
    .locals 0

    .line 16
    iput-boolean p1, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->isRecording:Z

    return p1
.end method

.method static synthetic access$100(Lcom/khatapulse/app/ai/AudioRecorderHelper;)Landroid/media/AudioRecord;
    .locals 0

    .line 16
    iget-object p0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->audioRecord:Landroid/media/AudioRecord;

    return-object p0
.end method

.method static synthetic access$200(Lcom/khatapulse/app/ai/AudioRecorderHelper;)Ljava/io/ByteArrayOutputStream;
    .locals 0

    .line 16
    iget-object p0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->pcmBuffer:Ljava/io/ByteArrayOutputStream;

    return-object p0
.end method

.method static synthetic access$300(Lcom/khatapulse/app/ai/AudioRecorderHelper;)J
    .locals 2

    .line 16
    iget-wide v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->startTimeMs:J

    return-wide v0
.end method

.method static synthetic access$400([BI)I
    .locals 0

    .line 16
    invoke-static {p0, p1}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->computeAmplitudePercent([BI)I

    move-result p0

    return p0
.end method

.method static synthetic access$500(Lcom/khatapulse/app/ai/AudioRecorderHelper;)Landroid/os/Handler;
    .locals 0

    .line 16
    iget-object p0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->mainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$600(Lcom/khatapulse/app/ai/AudioRecorderHelper;)[B
    .locals 0

    .line 16
    invoke-direct {p0}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->finishAndBuildWav()[B

    move-result-object p0

    return-object p0
.end method

.method private static computeAmplitudePercent([BI)I
    .locals 4

    .line 208
    nop

    .line 209
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    add-int/lit8 v2, v0, 0x1

    if-ge v2, p1, :cond_1

    .line 210
    aget-byte v3, p0, v0

    and-int/lit16 v3, v3, 0xff

    aget-byte v2, p0, v2

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v2, v3

    int-to-short v2, v2

    .line 211
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    .line 212
    if-le v2, v1, :cond_0

    .line 213
    move v1, v2

    .line 209
    :cond_0
    add-int/lit8 v0, v0, 0x4

    goto :goto_0

    .line 216
    :cond_1
    const/16 p0, 0x64

    mul-int/2addr v1, p0

    div-int/lit16 v1, v1, 0x3e80

    invoke-static {p0, v1}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method private declared-synchronized finishAndBuildWav()[B
    .locals 4

    monitor-enter p0

    .line 167
    :try_start_0
    invoke-direct {p0}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->releaseRecorder()V

    .line 168
    iget-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->pcmBuffer:Ljava/io/ByteArrayOutputStream;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 169
    monitor-exit p0

    return-object v1

    .line 171
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->pcmBuffer:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 172
    iput-object v1, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->pcmBuffer:Ljava/io/ByteArrayOutputStream;

    .line 174
    array-length v2, v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/16 v3, 0x1f40

    if-ge v2, v3, :cond_1

    .line 175
    monitor-exit p0

    return-object v1

    .line 177
    :cond_1
    :try_start_2
    invoke-static {v0}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->wrapWavHeader([B)[B

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    .line 166
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method private postError(Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;Ljava/lang/String;)V
    .locals 2

    .line 197
    iget-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/khatapulse/app/ai/AudioRecorderHelper$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/khatapulse/app/ai/AudioRecorderHelper$2;-><init>(Lcom/khatapulse/app/ai/AudioRecorderHelper;Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 205
    return-void
.end method

.method private declared-synchronized releaseRecorder()V
    .locals 2

    monitor-enter p0

    .line 181
    :try_start_0
    iget-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->audioRecord:Landroid/media/AudioRecord;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    .line 183
    :try_start_1
    iget-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->getRecordingState()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 184
    iget-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->stop()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 187
    :cond_0
    goto :goto_0

    .line 186
    :catch_0
    move-exception v0

    .line 189
    :goto_0
    :try_start_2
    iget-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->release()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 191
    goto :goto_1

    .line 190
    :catch_1
    move-exception v0

    .line 192
    :goto_1
    const/4 v0, 0x0

    :try_start_3
    iput-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->audioRecord:Landroid/media/AudioRecord;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 194
    :cond_1
    monitor-exit p0

    return-void

    .line 180
    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0
.end method

.method private static wrapWavHeader([B)[B
    .locals 9

    .line 220
    array-length v0, p0

    const/16 v1, 0x24

    add-int/2addr v0, v1

    .line 221
    nop

    .line 222
    const/16 v2, 0x2c

    new-array v3, v2, [B

    .line 224
    const/4 v4, 0x0

    const/16 v5, 0x52

    aput-byte v5, v3, v4

    .line 225
    const/16 v4, 0x49

    const/4 v5, 0x1

    aput-byte v4, v3, v5

    .line 226
    const/4 v4, 0x2

    const/16 v6, 0x46

    aput-byte v6, v3, v4

    .line 227
    const/4 v7, 0x3

    aput-byte v6, v3, v7

    .line 228
    const/4 v6, 0x4

    invoke-static {v3, v6, v0}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->writeIntLE([BII)V

    .line 229
    const/16 v0, 0x8

    const/16 v6, 0x57

    aput-byte v6, v3, v0

    .line 230
    const/16 v0, 0x9

    const/16 v6, 0x41

    aput-byte v6, v3, v0

    .line 231
    const/16 v0, 0xa

    const/16 v6, 0x56

    aput-byte v6, v3, v0

    .line 232
    const/16 v0, 0xb

    const/16 v6, 0x45

    aput-byte v6, v3, v0

    .line 233
    const/16 v0, 0xc

    const/16 v6, 0x66

    aput-byte v6, v3, v0

    .line 234
    const/16 v0, 0xd

    const/16 v6, 0x6d

    aput-byte v6, v3, v0

    .line 235
    const/16 v0, 0xe

    const/16 v6, 0x74

    aput-byte v6, v3, v0

    .line 236
    const/16 v0, 0xf

    const/16 v7, 0x20

    aput-byte v7, v3, v0

    .line 237
    const/16 v0, 0x10

    invoke-static {v3, v0, v0}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->writeIntLE([BII)V

    .line 238
    const/16 v8, 0x14

    invoke-static {v3, v8, v5}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->writeShortLE([BIS)V

    .line 239
    const/16 v8, 0x16

    invoke-static {v3, v8, v5}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->writeShortLE([BIS)V

    .line 240
    const/16 v5, 0x18

    const/16 v8, 0x3e80

    invoke-static {v3, v5, v8}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->writeIntLE([BII)V

    .line 241
    const/16 v5, 0x1c

    const/16 v8, 0x7d00

    invoke-static {v3, v5, v8}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->writeIntLE([BII)V

    .line 242
    invoke-static {v3, v7, v4}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->writeShortLE([BIS)V

    .line 243
    const/16 v4, 0x22

    invoke-static {v3, v4, v0}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->writeShortLE([BIS)V

    .line 244
    const/16 v0, 0x64

    aput-byte v0, v3, v1

    .line 245
    const/16 v0, 0x25

    const/16 v1, 0x61

    aput-byte v1, v3, v0

    .line 246
    const/16 v0, 0x26

    aput-byte v6, v3, v0

    .line 247
    const/16 v0, 0x27

    aput-byte v1, v3, v0

    .line 248
    const/16 v0, 0x28

    array-length v1, p0

    invoke-static {v3, v0, v1}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->writeIntLE([BII)V

    .line 250
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    array-length v1, p0

    add-int/2addr v1, v2

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 252
    :try_start_0
    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 253
    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->write([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 255
    goto :goto_0

    .line 254
    :catch_0
    move-exception p0

    .line 256
    :goto_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static writeIntLE([BII)V
    .locals 2

    .line 260
    and-int/lit16 v0, p2, 0xff

    int-to-byte v0, v0

    aput-byte v0, p0, p1

    .line 261
    add-int/lit8 v0, p1, 0x1

    shr-int/lit8 v1, p2, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 262
    add-int/lit8 v0, p1, 0x2

    shr-int/lit8 v1, p2, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 263
    add-int/lit8 p1, p1, 0x3

    shr-int/lit8 p2, p2, 0x18

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    .line 264
    return-void
.end method

.method private static writeShortLE([BIS)V
    .locals 1

    .line 267
    and-int/lit16 v0, p2, 0xff

    int-to-byte v0, v0

    aput-byte v0, p0, p1

    .line 268
    add-int/lit8 p1, p1, 0x1

    shr-int/lit8 p2, p2, 0x8

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    .line 269
    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 3

    .line 152
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->isRecording:Z

    .line 153
    iget-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->recordThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->recordThread:Ljava/lang/Thread;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 155
    :try_start_0
    iget-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->recordThread:Ljava/lang/Thread;

    const-wide/16 v1, 0x320

    invoke-virtual {v0, v1, v2}, Ljava/lang/Thread;->join(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 158
    goto :goto_0

    .line 156
    :catch_0
    move-exception v0

    .line 157
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 160
    :cond_0
    :goto_0
    invoke-direct {p0}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->releaseRecorder()V

    .line 161
    monitor-enter p0

    .line 162
    const/4 v0, 0x0

    :try_start_1
    iput-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->pcmBuffer:Ljava/io/ByteArrayOutputStream;

    .line 163
    monitor-exit p0

    .line 164
    return-void

    .line 163
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized isRecording()Z
    .locals 1

    monitor-enter p0

    .line 35
    :try_start_0
    iget-boolean v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->isRecording:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 35
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized start(Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;)V
    .locals 8

    monitor-enter p0

    .line 39
    :try_start_0
    iget-boolean v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->isRecording:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 40
    monitor-exit p0

    return-void

    .line 42
    :cond_0
    const/16 v0, 0x3e80

    const/16 v1, 0x10

    const/4 v2, 0x2

    :try_start_1
    invoke-static {v0, v1, v2}, Landroid/media/AudioRecord;->getMinBufferSize(III)I

    move-result v0

    .line 44
    const/16 v1, 0x1000

    if-gtz v0, :cond_1

    .line 45
    move v0, v1

    .line 47
    :cond_1
    mul-int/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 50
    :try_start_2
    new-instance v2, Landroid/media/AudioRecord;

    const/16 v5, 0x10

    const/4 v6, 0x2

    const/4 v3, 0x1

    const/16 v4, 0x3e80

    invoke-direct/range {v2 .. v7}, Landroid/media/AudioRecord;-><init>(IIIII)V

    iput-object v2, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->audioRecord:Landroid/media/AudioRecord;
    :try_end_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 62
    nop

    .line 64
    :try_start_3
    iget-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->getState()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    .line 65
    invoke-direct {p0}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->releaseRecorder()V

    .line 66
    const-string v0, "Microphone initialize nahi ho paaya."

    invoke-direct {p0, p1, v0}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->postError(Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 67
    monitor-exit p0

    return-void

    .line 70
    :cond_2
    :try_start_4
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->pcmBuffer:Ljava/io/ByteArrayOutputStream;

    .line 71
    iput-boolean v1, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->isRecording:Z

    .line 72
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->startTimeMs:J
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 75
    :try_start_5
    iget-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->startRecording()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 81
    nop

    .line 83
    :try_start_6
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/khatapulse/app/ai/AudioRecorderHelper$1;

    invoke-direct {v1, p0, v7, p1}, Lcom/khatapulse/app/ai/AudioRecorderHelper$1;-><init>(Lcom/khatapulse/app/ai/AudioRecorderHelper;ILcom/khatapulse/app/ai/AudioRecorderHelper$Callback;)V

    const-string p1, "UdhaarMicThread"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->recordThread:Ljava/lang/Thread;

    .line 135
    iget-object p1, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->recordThread:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 136
    monitor-exit p0

    return-void

    .line 76
    :catch_0
    move-exception v0

    .line 77
    const/4 v0, 0x0

    :try_start_7
    iput-boolean v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->isRecording:Z

    .line 78
    invoke-direct {p0}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->releaseRecorder()V

    .line 79
    const-string v0, "Recording shuru nahi ho saki."

    invoke-direct {p0, p1, v0}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->postError(Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 80
    monitor-exit p0

    return-void

    .line 59
    :catch_1
    move-exception v0

    .line 60
    :try_start_8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Mic start nahi ho paaya: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->postError(Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 61
    monitor-exit p0

    return-void

    .line 56
    :catch_2
    move-exception v0

    .line 57
    :try_start_9
    const-string v0, "Mic permission nahi mili."

    invoke-direct {p0, p1, v0}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->postError(Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 58
    monitor-exit p0

    return-void

    .line 38
    :catchall_0
    move-exception v0

    move-object p1, v0

    :try_start_a
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    throw p1
.end method

.method public stopAndGetWav()[B
    .locals 3

    .line 140
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->isRecording:Z

    .line 141
    iget-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->recordThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->recordThread:Ljava/lang/Thread;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 143
    :try_start_0
    iget-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper;->recordThread:Ljava/lang/Thread;

    const-wide/16 v1, 0x4b0

    invoke-virtual {v0, v1, v2}, Ljava/lang/Thread;->join(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 146
    goto :goto_0

    .line 144
    :catch_0
    move-exception v0

    .line 145
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 148
    :cond_0
    :goto_0
    invoke-direct {p0}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->finishAndBuildWav()[B

    move-result-object v0

    return-object v0
.end method
