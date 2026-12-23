.class Lcom/khatapulse/app/pulse/PulseUpdateChecker$1$1;
.super Ljava/lang/Object;
.source "PulseUpdateChecker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/pulse/PulseUpdateChecker$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/pulse/PulseUpdateChecker$1;

.field final synthetic val$finalUrl:Ljava/lang/String;

.field final synthetic val$notes:Ljava/lang/String;

.field final synthetic val$tagName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/pulse/PulseUpdateChecker$1;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 91
    iput-object p1, p0, Lcom/khatapulse/app/pulse/PulseUpdateChecker$1$1;->this$0:Lcom/khatapulse/app/pulse/PulseUpdateChecker$1;

    iput-object p2, p0, Lcom/khatapulse/app/pulse/PulseUpdateChecker$1$1;->val$tagName:Ljava/lang/String;

    iput-object p3, p0, Lcom/khatapulse/app/pulse/PulseUpdateChecker$1$1;->val$notes:Ljava/lang/String;

    iput-object p4, p0, Lcom/khatapulse/app/pulse/PulseUpdateChecker$1$1;->val$finalUrl:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 94
    iget-object v0, p0, Lcom/khatapulse/app/pulse/PulseUpdateChecker$1$1;->this$0:Lcom/khatapulse/app/pulse/PulseUpdateChecker$1;

    iget-object v0, v0, Lcom/khatapulse/app/pulse/PulseUpdateChecker$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1b

    .line 95
    iget-object v0, p0, Lcom/khatapulse/app/pulse/PulseUpdateChecker$1$1;->this$0:Lcom/khatapulse/app/pulse/PulseUpdateChecker$1;

    iget-object v0, v0, Lcom/khatapulse/app/pulse/PulseUpdateChecker$1;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/khatapulse/app/pulse/PulseUpdateChecker$1$1;->val$tagName:Ljava/lang/String;

    iget-object v2, p0, Lcom/khatapulse/app/pulse/PulseUpdateChecker$1$1;->this$0:Lcom/khatapulse/app/pulse/PulseUpdateChecker$1;

    iget-object v2, v2, Lcom/khatapulse/app/pulse/PulseUpdateChecker$1;->val$currentVersion:Ljava/lang/String;

    iget-object v3, p0, Lcom/khatapulse/app/pulse/PulseUpdateChecker$1$1;->val$notes:Ljava/lang/String;

    iget-object v4, p0, Lcom/khatapulse/app/pulse/PulseUpdateChecker$1$1;->val$finalUrl:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/khatapulse/app/pulse/PulseUpdateChecker;->-$$Nest$smshowUpdateDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    :cond_1b
    return-void
.end method
