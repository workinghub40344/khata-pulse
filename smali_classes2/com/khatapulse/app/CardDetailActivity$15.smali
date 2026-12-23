.class Lcom/khatapulse/app/CardDetailActivity$15;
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

.field final synthetic val$cal:Ljava/util/Calendar;

.field final synthetic val$etAmt:Landroid/widget/EditText;

.field final synthetic val$etMerchant:Landroid/widget/EditText;

.field final synthetic val$etReason:Landroid/widget/EditText;

.field final synthetic val$existingSpend:Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;

.field final synthetic val$holder:[Landroid/app/AlertDialog;

.field final synthetic val$isEdit:Z

.field final synthetic val$t:Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CardDetailActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Ljava/util/Calendar;Z[Landroid/app/AlertDialog;Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 580
    iput-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$15;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    iput-object p2, p0, Lcom/khatapulse/app/CardDetailActivity$15;->val$etAmt:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/khatapulse/app/CardDetailActivity$15;->val$etMerchant:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/khatapulse/app/CardDetailActivity$15;->val$etReason:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/khatapulse/app/CardDetailActivity$15;->val$cal:Ljava/util/Calendar;

    iput-boolean p6, p0, Lcom/khatapulse/app/CardDetailActivity$15;->val$isEdit:Z

    iput-object p7, p0, Lcom/khatapulse/app/CardDetailActivity$15;->val$holder:[Landroid/app/AlertDialog;

    iput-object p8, p0, Lcom/khatapulse/app/CardDetailActivity$15;->val$t:Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    iput-object p9, p0, Lcom/khatapulse/app/CardDetailActivity$15;->val$existingSpend:Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 21

    .line 583
    move-object/from16 v1, p0

    .line 584
    const-wide/16 v2, 0x0

    :try_start_4
    iget-object v0, v1, Lcom/khatapulse/app/CardDetailActivity$15;->val$etAmt:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_16} :catch_18

    move-wide v10, v4

    goto :goto_1a

    :catch_18
    move-exception v0

    move-wide v10, v2

    .line 585
    :goto_1a
    cmpg-double v0, v10, v2

    const/4 v2, 0x0

    if-gtz v0, :cond_2b

    .line 586
    iget-object v0, v1, Lcom/khatapulse/app/CardDetailActivity$15;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    const-string v3, "Valid amount dalein"

    invoke-static {v0, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 587
    return-void

    .line 589
    :cond_2b
    nop

    .line 590
    iget-object v0, v1, Lcom/khatapulse/app/CardDetailActivity$15;->val$etMerchant:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 591
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_48

    iget-object v0, v1, Lcom/khatapulse/app/CardDetailActivity$15;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fgetcard(Lcom/khatapulse/app/CardDetailActivity;)Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    move-result-object v0

    iget-object v0, v0, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->cardName:Ljava/lang/String;

    :cond_48
    move-object v4, v0

    .line 592
    iget-object v0, v1, Lcom/khatapulse/app/CardDetailActivity$15;->val$etReason:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 593
    iget-object v0, v1, Lcom/khatapulse/app/CardDetailActivity$15;->val$cal:Ljava/util/Calendar;

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v14

    .line 595
    iget-boolean v0, v1, Lcom/khatapulse/app/CardDetailActivity$15;->val$isEdit:Z

    if-eqz v0, :cond_83

    .line 596
    iget-object v0, v1, Lcom/khatapulse/app/CardDetailActivity$15;->val$holder:[Landroid/app/AlertDialog;

    aget-object v0, v0, v2

    if-eqz v0, :cond_6e

    iget-object v0, v1, Lcom/khatapulse/app/CardDetailActivity$15;->val$holder:[Landroid/app/AlertDialog;

    aget-object v0, v0, v2

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 597
    :cond_6e
    iget-object v8, v1, Lcom/khatapulse/app/CardDetailActivity$15;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    iget-object v0, v1, Lcom/khatapulse/app/CardDetailActivity$15;->val$t:Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    iget-object v9, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    new-instance v0, Lcom/khatapulse/app/CardDetailActivity$15$1;

    move-wide v2, v10

    move-wide v6, v14

    invoke-direct/range {v0 .. v7}, Lcom/khatapulse/app/CardDetailActivity$15$1;-><init>(Lcom/khatapulse/app/CardDetailActivity$15;DLjava/lang/String;Ljava/lang/String;J)V

    const-string v2, "Verify to Save Edit"

    const-string v3, "Spend edit save karne ke liye Fingerprint ya PIN verify karein"

    invoke-static {v8, v2, v3, v9, v0}, Lcom/khatapulse/app/pulse/PulseSecurityGate;->verifyIdentity(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_bb

    .line 612
    :cond_83
    iget-object v0, v1, Lcom/khatapulse/app/CardDetailActivity$15;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fgetdb(Lcom/khatapulse/app/CardDetailActivity;)Lcom/khatapulse/app/pulse/PulseDatabase;

    move-result-object v6

    iget-object v0, v1, Lcom/khatapulse/app/CardDetailActivity$15;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fgetcard(Lcom/khatapulse/app/CardDetailActivity;)Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    move-result-object v0

    iget-wide v7, v0, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->id:J

    iget-object v0, v1, Lcom/khatapulse/app/CardDetailActivity$15;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fgetcard(Lcom/khatapulse/app/CardDetailActivity;)Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    move-result-object v0

    iget-object v9, v0, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->last4:Ljava/lang/String;

    const-string v17, ""

    const-string v18, ""

    const-string v16, "MANUAL"

    move-object v12, v4

    move-object v13, v5

    invoke-virtual/range {v6 .. v18}, Lcom/khatapulse/app/pulse/PulseDatabase;->recordCardSpend(JLjava/lang/String;DLjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)J

    .line 613
    iget-object v0, v1, Lcom/khatapulse/app/CardDetailActivity$15;->val$holder:[Landroid/app/AlertDialog;

    aget-object v0, v0, v2

    if-eqz v0, :cond_b1

    iget-object v0, v1, Lcom/khatapulse/app/CardDetailActivity$15;->val$holder:[Landroid/app/AlertDialog;

    aget-object v0, v0, v2

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 614
    :cond_b1
    iget-object v0, v1, Lcom/khatapulse/app/CardDetailActivity$15;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {v0, v14, v15}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$mselectCycleForTimestamp(Lcom/khatapulse/app/CardDetailActivity;J)V

    .line 615
    iget-object v0, v1, Lcom/khatapulse/app/CardDetailActivity$15;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$mrefreshUi(Lcom/khatapulse/app/CardDetailActivity;)V

    .line 617
    :goto_bb
    return-void
.end method
