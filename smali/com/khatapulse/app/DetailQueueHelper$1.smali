.class Lcom/khatapulse/app/DetailQueueHelper$1;
.super Ljava/lang/Object;
.source "DetailQueueHelper.java"

# interfaces
.implements Lcom/khatapulse/app/ui/EntryDialogHelper$OnEntrySavedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/DetailQueueHelper;->showQueuedConfirmation(Lcom/khatapulse/app/CustomerDetailActivity;Lcom/khatapulse/app/db/DatabaseHelper;Ljava/util/List;ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Lcom/khatapulse/app/CustomerDetailActivity;

.field final synthetic val$db:Lcom/khatapulse/app/db/DatabaseHelper;

.field final synthetic val$index:I

.field final synthetic val$items:Ljava/util/List;

.field final synthetic val$transcript:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/db/DatabaseHelper;Ljava/lang/String;Lcom/khatapulse/app/CustomerDetailActivity;Ljava/util/List;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 61
    iput-object p1, p0, Lcom/khatapulse/app/DetailQueueHelper$1;->val$db:Lcom/khatapulse/app/db/DatabaseHelper;

    iput-object p2, p0, Lcom/khatapulse/app/DetailQueueHelper$1;->val$transcript:Ljava/lang/String;

    iput-object p3, p0, Lcom/khatapulse/app/DetailQueueHelper$1;->val$activity:Lcom/khatapulse/app/CustomerDetailActivity;

    iput-object p4, p0, Lcom/khatapulse/app/DetailQueueHelper$1;->val$items:Ljava/util/List;

    iput p5, p0, Lcom/khatapulse/app/DetailQueueHelper$1;->val$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEntrySaved(Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;J)V
    .registers 19

    .line 64
    move-object v0, p0

    iget-object v1, v0, Lcom/khatapulse/app/DetailQueueHelper$1;->val$db:Lcom/khatapulse/app/db/DatabaseHelper;

    const-string v9, "VOICE"

    iget-object v10, v0, Lcom/khatapulse/app/DetailQueueHelper$1;->val$transcript:Ljava/lang/String;

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    move-object/from16 v6, p5

    move-wide/from16 v7, p6

    invoke-virtual/range {v1 .. v10}, Lcom/khatapulse/app/db/DatabaseHelper;->addTransaction(Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;JLjava/lang/String;Ljava/lang/String;)J

    move-result-wide v1

    .line 65
    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-lez v3, :cond_1d

    .line 66
    iget-object v3, v0, Lcom/khatapulse/app/DetailQueueHelper$1;->val$activity:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v3, v1, v2}, Lcom/khatapulse/app/CustomerDetailActivity;->access$1702(Lcom/khatapulse/app/CustomerDetailActivity;J)J

    .line 68
    :cond_1d
    iget-object v1, v0, Lcom/khatapulse/app/DetailQueueHelper$1;->val$activity:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$1600(Lcom/khatapulse/app/CustomerDetailActivity;)V

    .line 69
    iget-object v1, v0, Lcom/khatapulse/app/DetailQueueHelper$1;->val$activity:Lcom/khatapulse/app/CustomerDetailActivity;

    const-string v2, "Entry save ho gayi!"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 70
    iget-object v1, v0, Lcom/khatapulse/app/DetailQueueHelper$1;->val$activity:Lcom/khatapulse/app/CustomerDetailActivity;

    iget-object v2, v0, Lcom/khatapulse/app/DetailQueueHelper$1;->val$db:Lcom/khatapulse/app/db/DatabaseHelper;

    iget-object v3, v0, Lcom/khatapulse/app/DetailQueueHelper$1;->val$items:Ljava/util/List;

    iget v4, v0, Lcom/khatapulse/app/DetailQueueHelper$1;->val$index:I

    add-int/lit8 v4, v4, 0x1

    iget-object v5, v0, Lcom/khatapulse/app/DetailQueueHelper$1;->val$transcript:Ljava/lang/String;

    invoke-static {v1, v2, v3, v4, v5}, Lcom/khatapulse/app/DetailQueueHelper;->showQueuedConfirmation(Lcom/khatapulse/app/CustomerDetailActivity;Lcom/khatapulse/app/db/DatabaseHelper;Ljava/util/List;ILjava/lang/String;)V

    .line 71
    return-void
.end method
