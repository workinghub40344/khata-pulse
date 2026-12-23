.class Lcom/khatapulse/app/CustomerDetailActivity$16;
.super Ljava/lang/Object;
.source "CustomerDetailActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CustomerDetailActivity;->confirmDeleteCustomer()V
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

    .line 425
    iput-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$16;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 428
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$16;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$1500(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/db/DatabaseHelper;

    move-result-object p1

    iget-object p2, p0, Lcom/khatapulse/app/CustomerDetailActivity$16;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {p2}, Lcom/khatapulse/app/CustomerDetailActivity;->access$1700(Lcom/khatapulse/app/CustomerDetailActivity;)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/khatapulse/app/db/DatabaseHelper;->deleteCustomer(J)V

    .line 429
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$16;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-virtual {p1}, Lcom/khatapulse/app/CustomerDetailActivity;->finish()V

    .line 430
    return-void
.end method
