.class Lcom/khatapulse/app/SettingsActivity$14;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/SettingsActivity;->testGeminiConnection()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/SettingsActivity;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$model:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/SettingsActivity;Ljava/lang/String;Ljava/lang/String;)V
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

    .line 363
    iput-object p1, p0, Lcom/khatapulse/app/SettingsActivity$14;->this$0:Lcom/khatapulse/app/SettingsActivity;

    iput-object p2, p0, Lcom/khatapulse/app/SettingsActivity$14;->val$key:Ljava/lang/String;

    iput-object p3, p0, Lcom/khatapulse/app/SettingsActivity$14;->val$model:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 367
    :try_start_0
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity$14;->val$key:Ljava/lang/String;

    iget-object v1, p0, Lcom/khatapulse/app/SettingsActivity$14;->val$model:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/khatapulse/app/ai/GeminiClient;->testConnection(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 368
    iget-object v1, p0, Lcom/khatapulse/app/SettingsActivity$14;->this$0:Lcom/khatapulse/app/SettingsActivity;

    invoke-static {v1}, Lcom/khatapulse/app/SettingsActivity;->access$900(Lcom/khatapulse/app/SettingsActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/khatapulse/app/SettingsActivity$14$1;

    invoke-direct {v2, p0, v0}, Lcom/khatapulse/app/SettingsActivity$14$1;-><init>(Lcom/khatapulse/app/SettingsActivity$14;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 383
    goto :goto_0

    .line 375
    :catch_0
    move-exception v0

    .line 376
    iget-object v1, p0, Lcom/khatapulse/app/SettingsActivity$14;->this$0:Lcom/khatapulse/app/SettingsActivity;

    invoke-static {v1}, Lcom/khatapulse/app/SettingsActivity;->access$900(Lcom/khatapulse/app/SettingsActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/khatapulse/app/SettingsActivity$14$2;

    invoke-direct {v2, p0, v0}, Lcom/khatapulse/app/SettingsActivity$14$2;-><init>(Lcom/khatapulse/app/SettingsActivity$14;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 384
    :goto_0
    return-void
.end method
