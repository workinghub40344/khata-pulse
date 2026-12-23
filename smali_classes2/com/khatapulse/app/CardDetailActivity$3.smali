.class Lcom/khatapulse/app/CardDetailActivity$3;
.super Ljava/lang/Object;
.source "CardDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CardDetailActivity;->syncSmsNow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/CardDetailActivity;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CardDetailActivity;)V
    .registers 2

    .line 184
    iput-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$3;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 187
    iget-object v0, p0, Lcom/khatapulse/app/CardDetailActivity$3;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/pulse/SmsSyncHelper;->syncInbox(Landroid/content/Context;)Lcom/khatapulse/app/pulse/SmsSyncHelper$SyncResult;

    move-result-object v0

    .line 188
    iget-object v1, p0, Lcom/khatapulse/app/CardDetailActivity$3;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    new-instance v2, Lcom/khatapulse/app/CardDetailActivity$3$1;

    invoke-direct {v2, p0, v0}, Lcom/khatapulse/app/CardDetailActivity$3$1;-><init>(Lcom/khatapulse/app/CardDetailActivity$3;Lcom/khatapulse/app/pulse/SmsSyncHelper$SyncResult;)V

    invoke-virtual {v1, v2}, Lcom/khatapulse/app/CardDetailActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 197
    return-void
.end method
