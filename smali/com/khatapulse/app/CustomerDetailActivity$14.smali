.class Lcom/khatapulse/app/CustomerDetailActivity$14;
.super Ljava/lang/Object;
.source "CustomerDetailActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CustomerDetailActivity;->showTransactionActionDialog(Lcom/khatapulse/app/model/Transaction;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/CustomerDetailActivity;

.field final synthetic val$tx:Lcom/khatapulse/app/model/Transaction;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CustomerDetailActivity;Lcom/khatapulse/app/model/Transaction;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 331
    iput-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$14;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    iput-object p2, p0, Lcom/khatapulse/app/CustomerDetailActivity$14;->val$tx:Lcom/khatapulse/app/model/Transaction;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 12

    .line 334
    if-nez p2, :cond_0

    .line 335
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$14;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$100(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/tts/VoiceSpeaker;

    move-result-object p1

    iget-object p2, p0, Lcom/khatapulse/app/CustomerDetailActivity$14;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {p2}, Lcom/khatapulse/app/CustomerDetailActivity;->access$000(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/model/Customer;

    move-result-object p2

    iget-object p2, p2, Lcom/khatapulse/app/model/Customer;->name:Ljava/lang/String;

    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$14;->val$tx:Lcom/khatapulse/app/model/Transaction;

    invoke-virtual {p1, p2, v0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->speakSingleTransaction(Ljava/lang/String;Lcom/khatapulse/app/model/Transaction;)Ljava/lang/String;

    goto :goto_0

    .line 336
    :cond_0
    const/4 p1, 0x1

    if-ne p2, p1, :cond_1

    .line 337
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$14;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$14;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    .line 340
    invoke-static {p1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$000(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/model/Customer;

    move-result-object p1

    iget-object v2, p1, Lcom/khatapulse/app/model/Customer;->name:Ljava/lang/String;

    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$14;->val$tx:Lcom/khatapulse/app/model/Transaction;

    iget-object v4, p1, Lcom/khatapulse/app/model/Transaction;->type:Ljava/lang/String;

    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$14;->val$tx:Lcom/khatapulse/app/model/Transaction;

    iget-wide v5, p1, Lcom/khatapulse/app/model/Transaction;->amount:D

    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$14;->val$tx:Lcom/khatapulse/app/model/Transaction;

    iget-object v7, p1, Lcom/khatapulse/app/model/Transaction;->reason:Ljava/lang/String;

    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$14;->val$tx:Lcom/khatapulse/app/model/Transaction;

    iget-wide v8, p1, Lcom/khatapulse/app/model/Transaction;->entryTimestamp:J

    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$14;->val$tx:Lcom/khatapulse/app/model/Transaction;

    iget-object v10, p1, Lcom/khatapulse/app/model/Transaction;->rawTranscript:Ljava/lang/String;

    new-instance v11, Lcom/khatapulse/app/CustomerDetailActivity$14$1;

    invoke-direct {v11, p0}, Lcom/khatapulse/app/CustomerDetailActivity$14$1;-><init>(Lcom/khatapulse/app/CustomerDetailActivity$14;)V

    .line 337
    const-string v1, "Entry Edit Karein"

    const/4 v3, 0x1

    invoke-static/range {v0 .. v11}, Lcom/khatapulse/app/ui/EntryDialogHelper;->showEntryDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;DLjava/lang/String;JLjava/lang/String;Lcom/khatapulse/app/ui/EntryDialogHelper$OnEntrySavedListener;)V

    goto :goto_0

    .line 359
    :cond_1
    const/4 p1, 0x2

    if-ne p2, p1, :cond_2

    .line 360
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object p2, p0, Lcom/khatapulse/app/CustomerDetailActivity$14;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-direct {p1, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 361
    const-string p2, "Entry Delete Karein?"

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Kya aap yeh "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$14;->val$tx:Lcom/khatapulse/app/model/Transaction;

    iget-wide v0, v0, Lcom/khatapulse/app/model/Transaction;->amount:D

    .line 362
    invoke-static {v0, v1}, Lcom/khatapulse/app/ui/FormatUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " ki entry hatana chahte hain?"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/khatapulse/app/CustomerDetailActivity$14$2;

    invoke-direct {p2, p0}, Lcom/khatapulse/app/CustomerDetailActivity$14$2;-><init>(Lcom/khatapulse/app/CustomerDetailActivity$14;)V

    .line 364
    const-string v0, "Delete"

    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 371
    const-string p2, "Cancel"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 372
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 374
    :cond_2
    :goto_0
    return-void
.end method
