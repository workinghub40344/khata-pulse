.class Lcom/khatapulse/app/EmiTrackerActivity$6;
.super Ljava/lang/Object;
.source "EmiTrackerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/EmiTrackerActivity;->refreshUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/EmiTrackerActivity;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/EmiTrackerActivity;)V
    .registers 2

    .line 238
    iput-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$6;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 241
    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$6;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-static {p1}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/EmiTrackerActivity;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_19

    .line 242
    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$6;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    const-string v0, "Pehle loans select karein"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 243
    return-void

    .line 245
    :cond_19
    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/khatapulse/app/EmiTrackerActivity$6;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-static {v0}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/EmiTrackerActivity;)Ljava/util/Set;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 246
    iget-object v0, p0, Lcom/khatapulse/app/EmiTrackerActivity$6;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " loans"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/khatapulse/app/EmiTrackerActivity$6$1;

    invoke-direct {v2, p0, p1}, Lcom/khatapulse/app/EmiTrackerActivity$6$1;-><init>(Lcom/khatapulse/app/EmiTrackerActivity$6;Ljava/util/List;)V

    invoke-static {v0, v1, v2}, Lcom/khatapulse/app/pulse/PulseSecurityGate;->confirmDelete(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 255
    return-void
.end method
