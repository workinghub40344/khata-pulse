.class Lcom/khatapulse/app/EmiTrackerActivity$8;
.super Ljava/lang/Object;
.source "EmiTrackerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/EmiTrackerActivity;->renderRegisteredLoans(Ljava/util/List;)V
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

    .line 300
    iput-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$8;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 303
    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$8;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    iget-object v0, p0, Lcom/khatapulse/app/EmiTrackerActivity$8;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-static {v0}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$fgetselectMode(Lcom/khatapulse/app/EmiTrackerActivity;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$fputselectMode(Lcom/khatapulse/app/EmiTrackerActivity;Z)V

    .line 304
    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$8;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-static {p1}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$fgetselectMode(Lcom/khatapulse/app/EmiTrackerActivity;)Z

    move-result p1

    if-nez p1, :cond_1e

    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$8;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-static {p1}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/EmiTrackerActivity;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 305
    :cond_1e
    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$8;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-static {p1}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$mrefreshUi(Lcom/khatapulse/app/EmiTrackerActivity;)V

    .line 306
    return-void
.end method
