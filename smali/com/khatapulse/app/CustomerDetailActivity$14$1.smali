.class Lcom/khatapulse/app/CustomerDetailActivity$14$1;
.super Ljava/lang/Object;
.source "CustomerDetailActivity.java"

# interfaces
.implements Lcom/khatapulse/app/ui/EntryDialogHelper$OnEntrySavedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CustomerDetailActivity$14;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/khatapulse/app/CustomerDetailActivity$14;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CustomerDetailActivity$14;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 347
    iput-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$14$1;->this$1:Lcom/khatapulse/app/CustomerDetailActivity$14;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEntrySaved(Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;J)V
    .locals 11

    .line 352
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$14$1;->this$1:Lcom/khatapulse/app/CustomerDetailActivity$14;

    iget-object v0, v0, Lcom/khatapulse/app/CustomerDetailActivity$14;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$1500(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/db/DatabaseHelper;

    move-result-object v1

    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$14$1;->this$1:Lcom/khatapulse/app/CustomerDetailActivity$14;

    iget-object v0, v0, Lcom/khatapulse/app/CustomerDetailActivity$14;->val$tx:Lcom/khatapulse/app/model/Transaction;

    iget-wide v2, v0, Lcom/khatapulse/app/model/Transaction;->id:J

    move-object v4, p1

    move-object v5, p2

    move-wide v6, p3

    move-object/from16 v8, p5

    move-wide/from16 v9, p6

    invoke-virtual/range {v1 .. v10}, Lcom/khatapulse/app/db/DatabaseHelper;->updateTransaction(JLjava/lang/String;Ljava/lang/String;DLjava/lang/String;J)V

    .line 354
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$14$1;->this$1:Lcom/khatapulse/app/CustomerDetailActivity$14;

    iget-object p1, p1, Lcom/khatapulse/app/CustomerDetailActivity$14;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$1600(Lcom/khatapulse/app/CustomerDetailActivity;)V

    .line 355
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$14$1;->this$1:Lcom/khatapulse/app/CustomerDetailActivity$14;

    iget-object p1, p1, Lcom/khatapulse/app/CustomerDetailActivity$14;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    const-string p2, "Entry update ho gayi!"

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 356
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 357
    return-void
.end method
