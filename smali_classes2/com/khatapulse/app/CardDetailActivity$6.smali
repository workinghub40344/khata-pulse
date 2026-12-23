.class Lcom/khatapulse/app/CardDetailActivity$6;
.super Ljava/lang/Object;
.source "CardDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CardDetailActivity;->updateBottomBar()V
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

    .line 243
    iput-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$6;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 246
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$6;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$mshowSpendFormDialog(Lcom/khatapulse/app/CardDetailActivity;Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;)V

    .line 247
    return-void
.end method
