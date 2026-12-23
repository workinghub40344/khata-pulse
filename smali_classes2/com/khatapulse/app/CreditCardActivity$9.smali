.class Lcom/khatapulse/app/CreditCardActivity$9;
.super Ljava/lang/Object;
.source "CreditCardActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CreditCardActivity;->showAddCardDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/CreditCardActivity;

.field final synthetic val$etBillDay:Landroid/widget/EditText;

.field final synthetic val$etLast4:Landroid/widget/EditText;

.field final synthetic val$etName:Landroid/widget/EditText;

.field final synthetic val$holder:[Landroid/app/AlertDialog;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CreditCardActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;[Landroid/app/AlertDialog;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 342
    iput-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$9;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    iput-object p2, p0, Lcom/khatapulse/app/CreditCardActivity$9;->val$etName:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/khatapulse/app/CreditCardActivity$9;->val$etLast4:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/khatapulse/app/CreditCardActivity$9;->val$etBillDay:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/khatapulse/app/CreditCardActivity$9;->val$holder:[Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 8

    .line 345
    iget-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$9;->val$etName:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 346
    iget-object v0, p0, Lcom/khatapulse/app/CreditCardActivity$9;->val$etLast4:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 347
    nop

    .line 348
    const/4 v1, 0x1

    :try_start_1e
    iget-object v2, p0, Lcom/khatapulse/app/CreditCardActivity$9;->val$etBillDay:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_30} :catch_31

    goto :goto_33

    :catch_31
    move-exception v2

    move v2, v1

    .line 349
    :goto_33
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_71

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v5, 0x4

    if-eq v3, v5, :cond_42

    goto :goto_71

    .line 353
    :cond_42
    if-lt v2, v1, :cond_65

    const/16 v1, 0x1c

    if-le v2, v1, :cond_49

    goto :goto_65

    .line 357
    :cond_49
    iget-object v1, p0, Lcom/khatapulse/app/CreditCardActivity$9;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    invoke-static {v1}, Lcom/khatapulse/app/CreditCardActivity;->-$$Nest$fgetdb(Lcom/khatapulse/app/CreditCardActivity;)Lcom/khatapulse/app/pulse/PulseDatabase;

    move-result-object v1

    invoke-virtual {v1, p1, v0, v2}, Lcom/khatapulse/app/pulse/PulseDatabase;->addCreditCard(Ljava/lang/String;Ljava/lang/String;I)J

    .line 358
    iget-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$9;->val$holder:[Landroid/app/AlertDialog;

    aget-object p1, p1, v4

    if-eqz p1, :cond_5f

    iget-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$9;->val$holder:[Landroid/app/AlertDialog;

    aget-object p1, p1, v4

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 359
    :cond_5f
    iget-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$9;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CreditCardActivity;->-$$Nest$msyncSmsNow(Lcom/khatapulse/app/CreditCardActivity;)V

    .line 360
    return-void

    .line 354
    :cond_65
    :goto_65
    iget-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$9;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    const-string v0, "Bill Day 1 se 28 ke beech dalein"

    invoke-static {p1, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 355
    return-void

    .line 350
    :cond_71
    :goto_71
    iget-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$9;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    const-string v0, "Card Name aur exact 4 digits dalein"

    invoke-static {p1, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 351
    return-void
.end method
