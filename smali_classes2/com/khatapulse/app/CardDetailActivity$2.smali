.class Lcom/khatapulse/app/CardDetailActivity$2;
.super Ljava/lang/Object;
.source "CardDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CardDetailActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/CardDetailActivity;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CardDetailActivity;)V
    .registers 2

    .line 125
    iput-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$2;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 128
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$2;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$mshowEditBillDayDialog(Lcom/khatapulse/app/CardDetailActivity;)V

    .line 129
    return-void
.end method
