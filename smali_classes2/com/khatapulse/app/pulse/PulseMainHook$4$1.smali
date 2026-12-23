.class Lcom/khatapulse/app/pulse/PulseMainHook$4$1;
.super Ljava/lang/Object;
.source "PulseMainHook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/pulse/PulseMainHook$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/pulse/PulseMainHook$4;

.field final synthetic val$pending:I


# direct methods
.method constructor <init>(Lcom/khatapulse/app/pulse/PulseMainHook$4;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 159
    iput-object p1, p0, Lcom/khatapulse/app/pulse/PulseMainHook$4$1;->this$0:Lcom/khatapulse/app/pulse/PulseMainHook$4;

    iput p2, p0, Lcom/khatapulse/app/pulse/PulseMainHook$4$1;->val$pending:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 162
    iget v0, p0, Lcom/khatapulse/app/pulse/PulseMainHook$4$1;->val$pending:I

    if-lez v0, :cond_27

    .line 163
    iget-object v0, p0, Lcom/khatapulse/app/pulse/PulseMainHook$4$1;->this$0:Lcom/khatapulse/app/pulse/PulseMainHook$4;

    iget-object v0, v0, Lcom/khatapulse/app/pulse/PulseMainHook$4;->val$btnCard:Landroid/widget/TextView;

    iget v1, p0, Lcom/khatapulse/app/pulse/PulseMainHook$4$1;->val$pending:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Cards ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_30

    .line 165
    :cond_27
    iget-object v0, p0, Lcom/khatapulse/app/pulse/PulseMainHook$4$1;->this$0:Lcom/khatapulse/app/pulse/PulseMainHook$4;

    iget-object v0, v0, Lcom/khatapulse/app/pulse/PulseMainHook$4;->val$btnCard:Landroid/widget/TextView;

    const-string v1, "Credit Cards"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 167
    :goto_30
    return-void
.end method
