.class Lcom/khatapulse/app/LoanDetailActivity$2$1;
.super Ljava/lang/Object;
.source "LoanDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/LoanDetailActivity$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/khatapulse/app/LoanDetailActivity$2;

.field final synthetic val$res:Lcom/khatapulse/app/pulse/SmsSyncHelper$SyncResult;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/LoanDetailActivity$2;Lcom/khatapulse/app/pulse/SmsSyncHelper$SyncResult;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 156
    iput-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$2$1;->this$1:Lcom/khatapulse/app/LoanDetailActivity$2;

    iput-object p2, p0, Lcom/khatapulse/app/LoanDetailActivity$2$1;->val$res:Lcom/khatapulse/app/pulse/SmsSyncHelper$SyncResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 159
    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity$2$1;->this$1:Lcom/khatapulse/app/LoanDetailActivity$2;

    iget-object v0, v0, Lcom/khatapulse/app/LoanDetailActivity$2;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$mrefreshUi(Lcom/khatapulse/app/LoanDetailActivity;)V

    .line 160
    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity$2$1;->this$1:Lcom/khatapulse/app/LoanDetailActivity$2;

    iget-object v0, v0, Lcom/khatapulse/app/LoanDetailActivity$2;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    iget-object v1, p0, Lcom/khatapulse/app/LoanDetailActivity$2$1;->val$res:Lcom/khatapulse/app/pulse/SmsSyncHelper$SyncResult;

    iget v1, v1, Lcom/khatapulse/app/pulse/SmsSyncHelper$SyncResult;->emiMatched:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Synced: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " EMI"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 162
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 163
    return-void
.end method
