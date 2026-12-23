.class Lcom/khatapulse/app/EmiTrackerActivity$6$1;
.super Ljava/lang/Object;
.source "EmiTrackerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/EmiTrackerActivity$6;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/khatapulse/app/EmiTrackerActivity$6;

.field final synthetic val$toDelete:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/EmiTrackerActivity$6;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 246
    iput-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$6$1;->this$1:Lcom/khatapulse/app/EmiTrackerActivity$6;

    iput-object p2, p0, Lcom/khatapulse/app/EmiTrackerActivity$6$1;->val$toDelete:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 249
    iget-object v0, p0, Lcom/khatapulse/app/EmiTrackerActivity$6$1;->this$1:Lcom/khatapulse/app/EmiTrackerActivity$6;

    iget-object v0, v0, Lcom/khatapulse/app/EmiTrackerActivity$6;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-static {v0}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$fgetdb(Lcom/khatapulse/app/EmiTrackerActivity;)Lcom/khatapulse/app/pulse/PulseDatabase;

    move-result-object v0

    iget-object v1, p0, Lcom/khatapulse/app/EmiTrackerActivity$6$1;->val$toDelete:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/khatapulse/app/pulse/PulseDatabase;->deleteEmiLoans(Ljava/util/List;)V

    .line 250
    iget-object v0, p0, Lcom/khatapulse/app/EmiTrackerActivity$6$1;->this$1:Lcom/khatapulse/app/EmiTrackerActivity$6;

    iget-object v0, v0, Lcom/khatapulse/app/EmiTrackerActivity$6;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$fputselectMode(Lcom/khatapulse/app/EmiTrackerActivity;Z)V

    .line 251
    iget-object v0, p0, Lcom/khatapulse/app/EmiTrackerActivity$6$1;->this$1:Lcom/khatapulse/app/EmiTrackerActivity$6;

    iget-object v0, v0, Lcom/khatapulse/app/EmiTrackerActivity$6;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-static {v0}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/EmiTrackerActivity;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 252
    iget-object v0, p0, Lcom/khatapulse/app/EmiTrackerActivity$6$1;->this$1:Lcom/khatapulse/app/EmiTrackerActivity$6;

    iget-object v0, v0, Lcom/khatapulse/app/EmiTrackerActivity$6;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-static {v0}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$mrefreshUi(Lcom/khatapulse/app/EmiTrackerActivity;)V

    .line 253
    return-void
.end method
