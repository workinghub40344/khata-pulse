.class Lcom/khatapulse/app/LoanDetailActivity$11;
.super Ljava/lang/Object;
.source "LoanDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/LoanDetailActivity;->showEmiFormDialog(Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/LoanDetailActivity;

.field final synthetic val$cal:Ljava/util/Calendar;

.field final synthetic val$etAmt:Landroid/widget/EditText;

.field final synthetic val$etReason:Landroid/widget/EditText;

.field final synthetic val$existing:Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;

.field final synthetic val$holder:[Landroid/app/AlertDialog;

.field final synthetic val$isEdit:Z

.field final synthetic val$t:Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/LoanDetailActivity;Landroid/widget/EditText;Landroid/widget/EditText;Ljava/util/Calendar;Z[Landroid/app/AlertDialog;Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 430
    iput-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$11;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    iput-object p2, p0, Lcom/khatapulse/app/LoanDetailActivity$11;->val$etAmt:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/khatapulse/app/LoanDetailActivity$11;->val$etReason:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/khatapulse/app/LoanDetailActivity$11;->val$cal:Ljava/util/Calendar;

    iput-boolean p5, p0, Lcom/khatapulse/app/LoanDetailActivity$11;->val$isEdit:Z

    iput-object p6, p0, Lcom/khatapulse/app/LoanDetailActivity$11;->val$holder:[Landroid/app/AlertDialog;

    iput-object p7, p0, Lcom/khatapulse/app/LoanDetailActivity$11;->val$t:Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    iput-object p8, p0, Lcom/khatapulse/app/LoanDetailActivity$11;->val$existing:Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 18

    .line 433
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/khatapulse/app/LoanDetailActivity$11;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$fgetloan(Lcom/khatapulse/app/LoanDetailActivity;)Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    move-result-object v0

    iget-wide v2, v0, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->expectedAmount:D

    .line 434
    :try_start_a
    iget-object v0, v1, Lcom/khatapulse/app/LoanDetailActivity$11;->val$etAmt:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_1c} :catch_1d

    goto :goto_1e

    :catch_1d
    move-exception v0

    .line 435
    :goto_1e
    const-wide/16 v4, 0x0

    cmpg-double v0, v2, v4

    const/4 v15, 0x0

    if-gtz v0, :cond_31

    .line 436
    iget-object v0, v1, Lcom/khatapulse/app/LoanDetailActivity$11;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    const-string v2, "Valid amount dalein"

    invoke-static {v0, v2, v15}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 437
    return-void

    .line 439
    :cond_31
    nop

    .line 440
    iget-object v0, v1, Lcom/khatapulse/app/LoanDetailActivity$11;->val$etReason:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 441
    iget-object v0, v1, Lcom/khatapulse/app/LoanDetailActivity$11;->val$cal:Ljava/util/Calendar;

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    .line 443
    iget-boolean v0, v1, Lcom/khatapulse/app/LoanDetailActivity$11;->val$isEdit:Z

    if-eqz v0, :cond_6a

    .line 444
    iget-object v0, v1, Lcom/khatapulse/app/LoanDetailActivity$11;->val$holder:[Landroid/app/AlertDialog;

    aget-object v0, v0, v15

    if-eqz v0, :cond_57

    iget-object v0, v1, Lcom/khatapulse/app/LoanDetailActivity$11;->val$holder:[Landroid/app/AlertDialog;

    aget-object v0, v0, v15

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 445
    :cond_57
    iget-object v7, v1, Lcom/khatapulse/app/LoanDetailActivity$11;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    iget-object v0, v1, Lcom/khatapulse/app/LoanDetailActivity$11;->val$t:Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    iget-object v8, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    new-instance v0, Lcom/khatapulse/app/LoanDetailActivity$11$1;

    invoke-direct/range {v0 .. v6}, Lcom/khatapulse/app/LoanDetailActivity$11$1;-><init>(Lcom/khatapulse/app/LoanDetailActivity$11;DJLjava/lang/String;)V

    const-string v2, "Verify to Save Edit"

    const-string v3, "EMI edit save karne ke liye Fingerprint ya PIN verify karein"

    invoke-static {v7, v2, v3, v8, v0}, Lcom/khatapulse/app/pulse/PulseSecurityGate;->verifyIdentity(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_98

    .line 459
    :cond_6a
    iget-object v0, v1, Lcom/khatapulse/app/LoanDetailActivity$11;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$fgetdb(Lcom/khatapulse/app/LoanDetailActivity;)Lcom/khatapulse/app/pulse/PulseDatabase;

    move-result-object v0

    iget-object v7, v1, Lcom/khatapulse/app/LoanDetailActivity$11;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {v7}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$fgetloan(Lcom/khatapulse/app/LoanDetailActivity;)Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    move-result-object v7

    iget-wide v7, v7, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->id:J

    const-string v13, ""

    const-string v14, ""

    const-string v11, "MANUAL"

    move-wide v9, v4

    move-object v12, v6

    move-wide v5, v7

    move-object v4, v0

    move-wide v7, v2

    invoke-virtual/range {v4 .. v14}, Lcom/khatapulse/app/pulse/PulseDatabase;->recordEmiPayment(JDJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)J

    .line 460
    iget-object v0, v1, Lcom/khatapulse/app/LoanDetailActivity$11;->val$holder:[Landroid/app/AlertDialog;

    aget-object v0, v0, v15

    if-eqz v0, :cond_93

    iget-object v0, v1, Lcom/khatapulse/app/LoanDetailActivity$11;->val$holder:[Landroid/app/AlertDialog;

    aget-object v0, v0, v15

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 461
    :cond_93
    iget-object v0, v1, Lcom/khatapulse/app/LoanDetailActivity$11;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/LoanDetailActivity;->-$$Nest$mrefreshUi(Lcom/khatapulse/app/LoanDetailActivity;)V

    .line 463
    :goto_98
    return-void
.end method
