.class Lcom/khatapulse/app/MainActivity$13;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/MainActivity;->sendAudioToGemini([B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/MainActivity;

.field final synthetic val$apiKey:Ljava/lang/String;

.field final synthetic val$existingNames:Ljava/util/List;

.field final synthetic val$model:Ljava/lang/String;

.field final synthetic val$wavBytes:[B


# direct methods
.method constructor <init>(Lcom/khatapulse/app/MainActivity;Ljava/lang/String;Ljava/lang/String;[BLjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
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
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 439
    iput-object p1, p0, Lcom/khatapulse/app/MainActivity$13;->this$0:Lcom/khatapulse/app/MainActivity;

    iput-object p2, p0, Lcom/khatapulse/app/MainActivity$13;->val$apiKey:Ljava/lang/String;

    iput-object p3, p0, Lcom/khatapulse/app/MainActivity$13;->val$model:Ljava/lang/String;

    iput-object p4, p0, Lcom/khatapulse/app/MainActivity$13;->val$wavBytes:[B

    iput-object p5, p0, Lcom/khatapulse/app/MainActivity$13;->val$existingNames:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 443
    :try_start_0
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$13;->val$apiKey:Ljava/lang/String;

    iget-object v1, p0, Lcom/khatapulse/app/MainActivity$13;->val$model:Ljava/lang/String;

    iget-object v2, p0, Lcom/khatapulse/app/MainActivity$13;->val$wavBytes:[B

    iget-object v3, p0, Lcom/khatapulse/app/MainActivity$13;->val$existingNames:Ljava/util/List;

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lcom/khatapulse/app/ai/GeminiClient;->parseVoiceAudio(Ljava/lang/String;Ljava/lang/String;[BLjava/util/List;Ljava/lang/String;)Lcom/khatapulse/app/model/ParsedVoiceResult;

    move-result-object v0

    .line 445
    iget-object v1, p0, Lcom/khatapulse/app/MainActivity$13;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-static {v1}, Lcom/khatapulse/app/MainActivity;->access$2000(Lcom/khatapulse/app/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/khatapulse/app/MainActivity$13$1;

    invoke-direct {v2, p0, v0}, Lcom/khatapulse/app/MainActivity$13$1;-><init>(Lcom/khatapulse/app/MainActivity$13;Lcom/khatapulse/app/model/ParsedVoiceResult;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 463
    goto :goto_0

    .line 451
    :catch_0
    move-exception v0

    .line 452
    iget-object v1, p0, Lcom/khatapulse/app/MainActivity$13;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-static {v1}, Lcom/khatapulse/app/MainActivity;->access$2000(Lcom/khatapulse/app/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/khatapulse/app/MainActivity$13$2;

    invoke-direct {v2, p0, v0}, Lcom/khatapulse/app/MainActivity$13$2;-><init>(Lcom/khatapulse/app/MainActivity$13;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 464
    :goto_0
    return-void
.end method
