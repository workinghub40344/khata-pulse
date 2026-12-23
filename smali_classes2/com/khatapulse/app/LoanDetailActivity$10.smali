.class Lcom/khatapulse/app/LoanDetailActivity$10;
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

.field final synthetic val$dateFmt:Ljava/text/SimpleDateFormat;

.field final synthetic val$tvDatePicker:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/LoanDetailActivity;Ljava/util/Calendar;Landroid/widget/TextView;Ljava/text/SimpleDateFormat;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 382
    iput-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$10;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    iput-object p2, p0, Lcom/khatapulse/app/LoanDetailActivity$10;->val$cal:Ljava/util/Calendar;

    iput-object p3, p0, Lcom/khatapulse/app/LoanDetailActivity$10;->val$tvDatePicker:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/khatapulse/app/LoanDetailActivity$10;->val$dateFmt:Ljava/text/SimpleDateFormat;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 8

    .line 385
    new-instance v0, Landroid/app/DatePickerDialog;

    iget-object v1, p0, Lcom/khatapulse/app/LoanDetailActivity$10;->this$0:Lcom/khatapulse/app/LoanDetailActivity;

    new-instance v2, Lcom/khatapulse/app/LoanDetailActivity$10$1;

    invoke-direct {v2, p0}, Lcom/khatapulse/app/LoanDetailActivity$10$1;-><init>(Lcom/khatapulse/app/LoanDetailActivity$10;)V

    iget-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$10;->val$cal:Ljava/util/Calendar;

    .line 396
    const/4 v3, 0x1

    invoke-virtual {p1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    iget-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$10;->val$cal:Ljava/util/Calendar;

    .line 397
    const/4 v4, 0x2

    invoke-virtual {p1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v4

    iget-object p1, p0, Lcom/khatapulse/app/LoanDetailActivity$10;->val$cal:Ljava/util/Calendar;

    .line 398
    const/4 v5, 0x5

    invoke-virtual {p1, v5}, Ljava/util/Calendar;->get(I)I

    move-result v5

    invoke-direct/range {v0 .. v5}, Landroid/app/DatePickerDialog;-><init>(Landroid/content/Context;Landroid/app/DatePickerDialog$OnDateSetListener;III)V

    .line 399
    invoke-virtual {v0}, Landroid/app/DatePickerDialog;->show()V

    .line 400
    return-void
.end method
