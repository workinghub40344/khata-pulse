.class Lcom/khatapulse/app/ai/AudioRecorderHelper$1;
.super Ljava/lang/Object;
.source "AudioRecorderHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/ai/AudioRecorderHelper;->start(Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/ai/AudioRecorderHelper;

.field final synthetic val$bufferSize:I

.field final synthetic val$callback:Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/ai/AudioRecorderHelper;ILcom/khatapulse/app/ai/AudioRecorderHelper$Callback;)V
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

    .line 83
    iput-object p1, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1;->this$0:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    iput p2, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1;->val$bufferSize:I

    iput-object p3, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1;->val$callback:Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    .line 86
    iget v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1;->val$bufferSize:I

    new-array v1, v0, [B

    .line 87
    nop

    .line 88
    const-wide/16 v2, 0x0

    .line 90
    :goto_0
    iget-object v4, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1;->this$0:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    invoke-static {v4}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->access$000(Lcom/khatapulse/app/ai/AudioRecorderHelper;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_4

    .line 91
    iget-object v4, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1;->this$0:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    invoke-static {v4}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->access$100(Lcom/khatapulse/app/ai/AudioRecorderHelper;)Landroid/media/AudioRecord;

    move-result-object v4

    if-nez v4, :cond_read_ok

    goto/16 :goto_1

    :cond_read_ok
    :try_start_read
    invoke-virtual {v4, v1, v5, v0}, Landroid/media/AudioRecord;->read([BII)I

    move-result v4
    :try_end_read
    .catch Ljava/lang/Exception; {:try_start_read .. :try_end_read} :catch_read

    goto :goto_after_read

    :catch_read
    move-exception v4

    goto/16 :goto_1

    :goto_after_read

    .line 92
    if-lez v4, :cond_2

    .line 93
    iget-object v6, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1;->this$0:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    monitor-enter v6

    .line 94
    :try_start_0
    iget-object v7, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1;->this$0:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    invoke-static {v7}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->access$200(Lcom/khatapulse/app/ai/AudioRecorderHelper;)Ljava/io/ByteArrayOutputStream;

    move-result-object v7

    if-eqz v7, :cond_0

    .line 95
    iget-object v7, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1;->this$0:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    invoke-static {v7}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->access$200(Lcom/khatapulse/app/ai/AudioRecorderHelper;)Ljava/io/ByteArrayOutputStream;

    move-result-object v7

    invoke-virtual {v7, v1, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 97
    :cond_0
    monitor-exit v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 98
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 99
    sub-long v8, v6, v2

    const-wide/16 v10, 0xb4

    cmp-long v8, v8, v10

    if-ltz v8, :cond_1

    .line 100
    nop

    .line 101
    iget-object v2, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1;->this$0:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    invoke-static {v2}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->access$300(Lcom/khatapulse/app/ai/AudioRecorderHelper;)J

    move-result-wide v2

    sub-long v2, v6, v2

    const-wide/16 v8, 0x3e8

    div-long/2addr v2, v8

    long-to-int v2, v2

    .line 102
    invoke-static {v1, v4}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->access$400([BI)I

    move-result v3

    .line 103
    iget-object v4, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1;->this$0:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    invoke-static {v4}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->access$500(Lcom/khatapulse/app/ai/AudioRecorderHelper;)Landroid/os/Handler;

    move-result-object v4

    new-instance v8, Lcom/khatapulse/app/ai/AudioRecorderHelper$1$1;

    invoke-direct {v8, p0, v2, v3}, Lcom/khatapulse/app/ai/AudioRecorderHelper$1$1;-><init>(Lcom/khatapulse/app/ai/AudioRecorderHelper$1;II)V

    invoke-virtual {v4, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-wide v2, v6

    .line 112
    :cond_1
    iget-object v4, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1;->this$0:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    invoke-static {v4}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->access$300(Lcom/khatapulse/app/ai/AudioRecorderHelper;)J

    move-result-wide v8

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x7530

    cmp-long v4, v6, v8

    if-ltz v4, :cond_3

    .line 113
    nop

    .line 114
    iget-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1;->this$0:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    invoke-static {v0, v5}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->access$002(Lcom/khatapulse/app/ai/AudioRecorderHelper;Z)Z

    .line 115
    const/4 v5, 0x1

    goto :goto_1

    .line 97
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 117
    :cond_2
    if-gez v4, :cond_3

    .line 118
    goto :goto_1

    .line 117
    :cond_3
    nop

    .line 120
    goto :goto_0

    .line 122
    :cond_4
    :goto_1
    if-eqz v5, :cond_5

    .line 123
    iget-object v0, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1;->this$0:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    invoke-static {v0}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->access$600(Lcom/khatapulse/app/ai/AudioRecorderHelper;)[B

    move-result-object v0

    .line 124
    iget-object v1, p0, Lcom/khatapulse/app/ai/AudioRecorderHelper$1;->this$0:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    invoke-static {v1}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->access$500(Lcom/khatapulse/app/ai/AudioRecorderHelper;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/khatapulse/app/ai/AudioRecorderHelper$1$2;

    invoke-direct {v2, p0, v0}, Lcom/khatapulse/app/ai/AudioRecorderHelper$1$2;-><init>(Lcom/khatapulse/app/ai/AudioRecorderHelper$1;[B)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 133
    :cond_5
    return-void
.end method
