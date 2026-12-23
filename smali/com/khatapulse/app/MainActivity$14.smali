.class Lcom/khatapulse/app/MainActivity$14;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/khatapulse/app/ui/EntryDialogHelper$OnEntrySavedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/MainActivity;->showQueuedEntryConfirmation(Ljava/util/List;ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/MainActivity;

.field final synthetic val$index:I

.field final synthetic val$items:Ljava/util/List;

.field final synthetic val$transcript:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/MainActivity;Ljava/lang/String;Ljava/util/List;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 563
    iput-object p1, p0, Lcom/khatapulse/app/MainActivity$14;->this$0:Lcom/khatapulse/app/MainActivity;

    iput-object p2, p0, Lcom/khatapulse/app/MainActivity$14;->val$transcript:Ljava/lang/String;

    iput-object p3, p0, Lcom/khatapulse/app/MainActivity$14;->val$items:Ljava/util/List;

    iput p4, p0, Lcom/khatapulse/app/MainActivity$14;->val$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEntrySaved(Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;J)V
    .locals 11

    .line 567
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$14;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-static {v0}, Lcom/khatapulse/app/MainActivity;->access$100(Lcom/khatapulse/app/MainActivity;)Lcom/khatapulse/app/db/DatabaseHelper;

    move-result-object v1

    const-string v9, "VOICE"

    iget-object v10, p0, Lcom/khatapulse/app/MainActivity$14;->val$transcript:Ljava/lang/String;

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    move-object/from16 v6, p5

    move-wide/from16 v7, p6

    invoke-virtual/range {v1 .. v10}, Lcom/khatapulse/app/db/DatabaseHelper;->addTransaction(Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;JLjava/lang/String;Ljava/lang/String;)J

    .line 569
    iget-object p2, p0, Lcom/khatapulse/app/MainActivity$14;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-static {p2}, Lcom/khatapulse/app/MainActivity;->access$1400(Lcom/khatapulse/app/MainActivity;)V

    .line 570
    iget-object p2, p0, Lcom/khatapulse/app/MainActivity$14;->this$0:Lcom/khatapulse/app/MainActivity;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " ka hisaab update ho gaya!"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x0

    invoke-static {p2, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 572
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 573
    iget-object p1, p0, Lcom/khatapulse/app/MainActivity$14;->this$0:Lcom/khatapulse/app/MainActivity;

    iget-object p2, p0, Lcom/khatapulse/app/MainActivity$14;->val$items:Ljava/util/List;

    iget p3, p0, Lcom/khatapulse/app/MainActivity$14;->val$index:I

    add-int/lit8 p3, p3, 0x1

    iget-object p4, p0, Lcom/khatapulse/app/MainActivity$14;->val$transcript:Ljava/lang/String;

    invoke-static {p1, p2, p3, p4}, Lcom/khatapulse/app/MainActivity;->access$2200(Lcom/khatapulse/app/MainActivity;Ljava/util/List;ILjava/lang/String;)V

    .line 574
    return-void
.end method
