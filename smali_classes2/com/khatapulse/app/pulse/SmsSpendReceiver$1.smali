.class Lcom/khatapulse/app/pulse/SmsSpendReceiver$1;
.super Ljava/lang/Object;
.source "SmsSpendReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/pulse/SmsSpendReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/pulse/SmsSpendReceiver;

.field final synthetic val$appCtx:Landroid/content/Context;

.field final synthetic val$bodyText:Ljava/lang/String;

.field final synthetic val$pendingResult:Landroid/content/BroadcastReceiver$PendingResult;

.field final synthetic val$sender:Ljava/lang/String;

.field final synthetic val$timestampMs:J


# direct methods
.method constructor <init>(Lcom/khatapulse/app/pulse/SmsSpendReceiver;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLandroid/content/BroadcastReceiver$PendingResult;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 38
    iput-object p1, p0, Lcom/khatapulse/app/pulse/SmsSpendReceiver$1;->this$0:Lcom/khatapulse/app/pulse/SmsSpendReceiver;

    iput-object p2, p0, Lcom/khatapulse/app/pulse/SmsSpendReceiver$1;->val$appCtx:Landroid/content/Context;

    iput-object p3, p0, Lcom/khatapulse/app/pulse/SmsSpendReceiver$1;->val$sender:Ljava/lang/String;

    iput-object p4, p0, Lcom/khatapulse/app/pulse/SmsSpendReceiver$1;->val$bodyText:Ljava/lang/String;

    iput-wide p5, p0, Lcom/khatapulse/app/pulse/SmsSpendReceiver$1;->val$timestampMs:J

    iput-object p7, p0, Lcom/khatapulse/app/pulse/SmsSpendReceiver$1;->val$pendingResult:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 42
    :try_start_0
    iget-object v0, p0, Lcom/khatapulse/app/pulse/SmsSpendReceiver$1;->val$appCtx:Landroid/content/Context;

    iget-object v1, p0, Lcom/khatapulse/app/pulse/SmsSpendReceiver$1;->val$sender:Ljava/lang/String;

    iget-object v2, p0, Lcom/khatapulse/app/pulse/SmsSpendReceiver$1;->val$bodyText:Ljava/lang/String;

    iget-wide v3, p0, Lcom/khatapulse/app/pulse/SmsSpendReceiver$1;->val$timestampMs:J

    const/4 v5, 0x1

    invoke-static/range {v0 .. v5}, Lcom/khatapulse/app/pulse/SmsSyncHelper;->processSmsText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JZ)I
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_13

    .line 44
    iget-object v0, p0, Lcom/khatapulse/app/pulse/SmsSpendReceiver$1;->val$pendingResult:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-virtual {v0}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    .line 45
    nop

    .line 46
    return-void

    .line 44
    :catchall_13
    move-exception v0

    iget-object v1, p0, Lcom/khatapulse/app/pulse/SmsSpendReceiver$1;->val$pendingResult:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-virtual {v1}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    .line 45
    throw v0
.end method
