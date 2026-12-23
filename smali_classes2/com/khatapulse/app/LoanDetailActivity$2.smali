.class Lcom/khatapulse/app/LoanDetailActivity$2;
.super Ljava/lang/Object;
.source "LoanDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/LoanDetailActivity;->syncSmsNow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/LoanDetailActivity;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/LoanDetailActivity;)V
    .registers 2

    .line 152
    iput-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$2;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 155
    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity$2;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/pulse/SmsSyncHelper;->syncInbox(Landroid/content/Context;)Lcom/khatapulse/app/pulse/SmsSyncHelper$SyncResult;

    move-result-object v0

    .line 156
    iget-object v1, p0, Lcom/khatapulse/app/LoanDetailActivity$2;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    new-instance v2, Lcom/khatapulse/app/LoanDetailActivity$2$1;

    invoke-direct {v2, p0, v0}, Lcom/khatapulse/app/LoanDetailActivity$2$1;-><init>(Lcom/khatapulse/app/LoanDetailActivity$2;Lcom/khatapulse/app/pulse/SmsSyncHelper$SyncResult;)V

    invoke-virtual {v1, v2}, Lcom/khatapulse/app/LoanDetailActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 165
    return-void
.end method
