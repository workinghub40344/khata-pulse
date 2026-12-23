.class Lcom/khatapulse/app/EmiTrackerActivity$4;
.super Ljava/lang/Object;
.source "EmiTrackerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/EmiTrackerActivity;->syncSmsNow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/EmiTrackerActivity;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/EmiTrackerActivity;)V
    .registers 2

    .line 181
    iput-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$4;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 184
    iget-object v0, p0, Lcom/khatapulse/app/EmiTrackerActivity$4;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-static {v0}, Lcom/khatapulse/app/pulse/SmsSyncHelper;->syncInbox(Landroid/content/Context;)Lcom/khatapulse/app/pulse/SmsSyncHelper$SyncResult;

    move-result-object v0

    .line 185
    iget-object v1, p0, Lcom/khatapulse/app/EmiTrackerActivity$4;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    new-instance v2, Lcom/khatapulse/app/EmiTrackerActivity$4$1;

    invoke-direct {v2, p0, v0}, Lcom/khatapulse/app/EmiTrackerActivity$4$1;-><init>(Lcom/khatapulse/app/EmiTrackerActivity$4;Lcom/khatapulse/app/pulse/SmsSyncHelper$SyncResult;)V

    invoke-virtual {v1, v2}, Lcom/khatapulse/app/EmiTrackerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 194
    return-void
.end method
