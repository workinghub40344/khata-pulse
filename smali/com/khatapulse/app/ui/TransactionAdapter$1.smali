.class Lcom/khatapulse/app/ui/TransactionAdapter$1;
.super Ljava/lang/Object;
.source "TransactionAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/ui/TransactionAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/ui/TransactionAdapter;

.field final synthetic val$tx:Lcom/khatapulse/app/model/Transaction;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/ui/TransactionAdapter;Lcom/khatapulse/app/model/Transaction;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 114
    iput-object p1, p0, Lcom/khatapulse/app/ui/TransactionAdapter$1;->this$0:Lcom/khatapulse/app/ui/TransactionAdapter;

    iput-object p2, p0, Lcom/khatapulse/app/ui/TransactionAdapter$1;->val$tx:Lcom/khatapulse/app/model/Transaction;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 117
    iget-object p1, p0, Lcom/khatapulse/app/ui/TransactionAdapter$1;->this$0:Lcom/khatapulse/app/ui/TransactionAdapter;

    invoke-static {p1}, Lcom/khatapulse/app/ui/TransactionAdapter;->access$100(Lcom/khatapulse/app/ui/TransactionAdapter;)Lcom/khatapulse/app/ui/TransactionAdapter$OnTxSpeakListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 118
    iget-object p1, p0, Lcom/khatapulse/app/ui/TransactionAdapter$1;->this$0:Lcom/khatapulse/app/ui/TransactionAdapter;

    invoke-static {p1}, Lcom/khatapulse/app/ui/TransactionAdapter;->access$100(Lcom/khatapulse/app/ui/TransactionAdapter;)Lcom/khatapulse/app/ui/TransactionAdapter$OnTxSpeakListener;

    move-result-object p1

    iget-object v0, p0, Lcom/khatapulse/app/ui/TransactionAdapter$1;->val$tx:Lcom/khatapulse/app/model/Transaction;

    invoke-interface {p1, v0}, Lcom/khatapulse/app/ui/TransactionAdapter$OnTxSpeakListener;->onSpeakTransaction(Lcom/khatapulse/app/model/Transaction;)V

    .line 120
    :cond_0
    return-void
.end method
