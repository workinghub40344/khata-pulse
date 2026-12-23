.class Lcom/khatapulse/app/CardDetailActivity$14;
.super Ljava/lang/Object;
.source "CardDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CardDetailActivity;->showSpendFormDialog(Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/CardDetailActivity;

.field final synthetic val$etReason:Landroid/widget/EditText;

.field final synthetic val$tag:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CardDetailActivity;Landroid/widget/EditText;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 561
    iput-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$14;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    iput-object p2, p0, Lcom/khatapulse/app/CardDetailActivity$14;->val$etReason:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/khatapulse/app/CardDetailActivity$14;->val$tag:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 564
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$14;->val$etReason:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/khatapulse/app/CardDetailActivity$14;->val$tag:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 565
    return-void
.end method
