.class Lcom/khatapulse/app/LoanDetailActivity$4;
.super Ljava/lang/Object;
.source "LoanDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/LoanDetailActivity;->updateBottomBar()V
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

    .line 187
    iput-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$4;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 190
    iget-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$4;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/LoanDetailActivity;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_19

    .line 191
    iget-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$4;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    const-string v0, "Pehle EMIs select karein"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 192
    return-void

    .line 194
    :cond_19
    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity$4;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/LoanDetailActivity;)Ljava/util/Set;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 195
    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity$4;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " EMI entries"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/khatapulse/app/LoanDetailActivity$4$1;

    invoke-direct {v2, p0, p1}, Lcom/khatapulse/app/LoanDetailActivity$4$1;-><init>(Lcom/khatapulse/app/LoanDetailActivity$4;Ljava/util/List;)V

    invoke-static {v0, v1, v2}, Lcom/khatapulse/app/pulse/PulseSecurityGate;->confirmDelete(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 205
    return-void
.end method
