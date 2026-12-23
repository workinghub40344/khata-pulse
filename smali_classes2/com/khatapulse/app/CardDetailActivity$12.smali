.class Lcom/khatapulse/app/CardDetailActivity$12;
.super Ljava/lang/Object;
.source "CardDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CardDetailActivity;->showEditBillDayDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/CardDetailActivity;

.field final synthetic val$etDay:Landroid/widget/EditText;

.field final synthetic val$holder:[Landroid/app/AlertDialog;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CardDetailActivity;Landroid/widget/EditText;[Landroid/app/AlertDialog;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 453
    iput-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$12;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    iput-object p2, p0, Lcom/khatapulse/app/CardDetailActivity$12;->val$etDay:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/khatapulse/app/CardDetailActivity$12;->val$holder:[Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .line 456
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$12;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fgetcard(Lcom/khatapulse/app/CardDetailActivity;)Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    move-result-object p1

    iget p1, p1, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->billDay:I

    .line 457
    :try_start_8
    iget-object v0, p0, Lcom/khatapulse/app/CardDetailActivity$12;->val$etDay:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_1a} :catch_1b

    goto :goto_1c

    :catch_1b
    move-exception v0

    .line 458
    :goto_1c
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-lt p1, v0, :cond_49

    const/16 v0, 0x1c

    if-le p1, v0, :cond_25

    goto :goto_49

    .line 462
    :cond_25
    iget-object v0, p0, Lcom/khatapulse/app/CardDetailActivity$12;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fgetdb(Lcom/khatapulse/app/CardDetailActivity;)Lcom/khatapulse/app/pulse/PulseDatabase;

    move-result-object v0

    iget-object v2, p0, Lcom/khatapulse/app/CardDetailActivity$12;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {v2}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fgetcard(Lcom/khatapulse/app/CardDetailActivity;)Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    move-result-object v2

    iget-wide v2, v2, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->id:J

    invoke-virtual {v0, v2, v3, p1}, Lcom/khatapulse/app/pulse/PulseDatabase;->updateCreditCardBillDay(JI)V

    .line 463
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$12;->val$holder:[Landroid/app/AlertDialog;

    aget-object p1, p1, v1

    if-eqz p1, :cond_43

    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$12;->val$holder:[Landroid/app/AlertDialog;

    aget-object p1, p1, v1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 464
    :cond_43
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$12;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$mrefreshUi(Lcom/khatapulse/app/CardDetailActivity;)V

    .line 465
    return-void

    .line 459
    :cond_49
    :goto_49
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$12;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    const-string v0, "1 se 28 ke beech day dalein"

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 460
    return-void
.end method
