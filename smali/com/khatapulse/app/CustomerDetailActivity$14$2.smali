.class Lcom/khatapulse/app/CustomerDetailActivity$14$2;
.super Ljava/lang/Object;
.source "CustomerDetailActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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

    .line 364
    iput-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$14$2;->this$1:Lcom/khatapulse/app/CustomerDetailActivity$14;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 367
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$14$2;->this$1:Lcom/khatapulse/app/CustomerDetailActivity$14;

    iget-object p1, p1, Lcom/khatapulse/app/CustomerDetailActivity$14;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$1500(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/db/DatabaseHelper;

    move-result-object p1

    iget-object p2, p0, Lcom/khatapulse/app/CustomerDetailActivity$14$2;->this$1:Lcom/khatapulse/app/CustomerDetailActivity$14;

    iget-object p2, p2, Lcom/khatapulse/app/CustomerDetailActivity$14;->val$tx:Lcom/khatapulse/app/model/Transaction;

    iget-wide v0, p2, Lcom/khatapulse/app/model/Transaction;->id:J

    invoke-virtual {p1, v0, v1}, Lcom/khatapulse/app/db/DatabaseHelper;->deleteTransaction(J)V

    .line 368
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$14$2;->this$1:Lcom/khatapulse/app/CustomerDetailActivity$14;

    iget-object p1, p1, Lcom/khatapulse/app/CustomerDetailActivity$14;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$1600(Lcom/khatapulse/app/CustomerDetailActivity;)V

    .line 369
    return-void
.end method
