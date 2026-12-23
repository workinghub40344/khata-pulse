.class Lcom/khatapulse/app/pulse/PulseMainHook$5;
.super Ljava/lang/Object;
.source "PulseMainHook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/pulse/PulseMainHook;->runBackgroundSync(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 174
    iput-object p1, p0, Lcom/khatapulse/app/pulse/PulseMainHook$5;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 177
    iget-object v0, p0, Lcom/khatapulse/app/pulse/PulseMainHook$5;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/khatapulse/app/pulse/SmsSyncHelper;->syncInbox(Landroid/content/Context;)Lcom/khatapulse/app/pulse/SmsSyncHelper$SyncResult;

    .line 178
    return-void
.end method
