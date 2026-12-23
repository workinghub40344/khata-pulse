.class Lcom/khatapulse/app/CardDetailActivity$8;
.super Ljava/lang/Object;
.source "CardDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CardDetailActivity;->refreshUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/CardDetailActivity;

.field final synthetic val$offset:I


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CardDetailActivity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 299
    iput-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$8;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    iput p2, p0, Lcom/khatapulse/app/CardDetailActivity$8;->val$offset:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 302
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$8;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    iget v0, p0, Lcom/khatapulse/app/CardDetailActivity$8;->val$offset:I

    invoke-static {p1, v0}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fputselectedCycleOffset(Lcom/khatapulse/app/CardDetailActivity;I)V

    .line 303
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$8;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/CardDetailActivity;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 304
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$8;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$mrefreshUi(Lcom/khatapulse/app/CardDetailActivity;)V

    .line 305
    return-void
.end method
