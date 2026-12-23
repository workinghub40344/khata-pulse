.class Lcom/khatapulse/app/CustomerDetailActivity$13;
.super Ljava/lang/Object;
.source "CustomerDetailActivity.java"

# interfaces
.implements Lcom/khatapulse/app/ui/EntryDialogHelper$OnEntrySavedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CustomerDetailActivity;->openManualDialog(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/CustomerDetailActivity;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CustomerDetailActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 310
    iput-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$13;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEntrySaved(Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;J)V
    .locals 11

    .line 314
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$13;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$1500(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/db/DatabaseHelper;

    move-result-object v1

    const-string v9, "MANUAL"

    const-string v10, ""

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    move-object/from16 v6, p5

    move-wide/from16 v7, p6

    invoke-virtual/range {v1 .. v10}, Lcom/khatapulse/app/db/DatabaseHelper;->addTransaction(Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;JLjava/lang/String;Ljava/lang/String;)J

    .line 316
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$13;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$1600(Lcom/khatapulse/app/CustomerDetailActivity;)V

    .line 317
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$13;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    const-string p2, "Entry save ho gayi!"

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 318
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 319
    return-void
.end method
