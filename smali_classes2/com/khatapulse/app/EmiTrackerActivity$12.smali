.class Lcom/khatapulse/app/EmiTrackerActivity$12;
.super Ljava/lang/Object;
.source "EmiTrackerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/EmiTrackerActivity;->showAddLoanDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/EmiTrackerActivity;

.field final synthetic val$etAmt:Landroid/widget/EditText;

.field final synthetic val$etDay:Landroid/widget/EditText;

.field final synthetic val$etName:Landroid/widget/EditText;

.field final synthetic val$etNumber:Landroid/widget/EditText;

.field final synthetic val$holder:[Landroid/app/AlertDialog;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/EmiTrackerActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;[Landroid/app/AlertDialog;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 465
    iput-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$12;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    iput-object p2, p0, Lcom/khatapulse/app/EmiTrackerActivity$12;->val$etName:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/khatapulse/app/EmiTrackerActivity$12;->val$etNumber:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/khatapulse/app/EmiTrackerActivity$12;->val$etAmt:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/khatapulse/app/EmiTrackerActivity$12;->val$etDay:Landroid/widget/EditText;

    iput-object p6, p0, Lcom/khatapulse/app/EmiTrackerActivity$12;->val$holder:[Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 9

    .line 468
    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$12;->val$etName:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 469
    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$12;->val$etNumber:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 470
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    const/4 v6, 0x0

    if-nez p1, :cond_75

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v0, 0x4

    if-ge p1, v0, :cond_2b

    goto :goto_75

    .line 474
    :cond_2b
    nop

    .line 475
    nop

    .line 476
    :try_start_2d
    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$12;->val$etAmt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_3f} :catch_40

    goto :goto_43

    :catch_40
    move-exception v0

    const-wide/16 v3, 0x0

    .line 477
    :goto_43
    :try_start_43
    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$12;->val$etDay:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_43 .. :try_end_55} :catch_56

    goto :goto_58

    :catch_56
    move-exception v0

    const/4 p1, 0x5

    :goto_58
    move v5, p1

    .line 478
    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$12;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-static {p1}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$fgetdb(Lcom/khatapulse/app/EmiTrackerActivity;)Lcom/khatapulse/app/pulse/PulseDatabase;

    move-result-object v0

    invoke-virtual/range {v0 .. v5}, Lcom/khatapulse/app/pulse/PulseDatabase;->addEmiLoan(Ljava/lang/String;Ljava/lang/String;DI)J

    .line 479
    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$12;->val$holder:[Landroid/app/AlertDialog;

    aget-object p1, p1, v6

    if-eqz p1, :cond_6f

    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$12;->val$holder:[Landroid/app/AlertDialog;

    aget-object p1, p1, v6

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 480
    :cond_6f
    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$12;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    invoke-static {p1}, Lcom/khatapulse/app/EmiTrackerActivity;->-$$Nest$msyncSmsNow(Lcom/khatapulse/app/EmiTrackerActivity;)V

    .line 481
    return-void

    .line 471
    :cond_75
    :goto_75
    iget-object p1, p0, Lcom/khatapulse/app/EmiTrackerActivity$12;->this$0:Lcom/khatapulse/app/EmiTrackerActivity;

    const-string v0, "Valid Loan Name aur min 4 digit Loan No. dalein"

    invoke-static {p1, v0, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 472
    return-void
.end method
