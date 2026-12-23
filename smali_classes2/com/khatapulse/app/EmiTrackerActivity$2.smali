.class Lcom/khatapulse/app/EmiTrackerActivity$2;
.super Ljava/lang/Object;
.source "EmiTrackerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/EmiTrackerActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 108
    iput-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$2;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 111
    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$2;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$fputshowRecentTab(Lcom/khatapulse/app/EmiTrackerActivity;Z)V

    .line 112
    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$2;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-static {p1, v0}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$fputselectMode(Lcom/khatapulse/app/EmiTrackerActivity;Z)V

    .line 113
    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$2;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-static {p1}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/EmiTrackerActivity;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 114
    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$2;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-static {p1}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$mrefreshUi(Lcom/khatapulse/app/EmiTrackerActivity;)V

    .line 115
    return-void
.end method
