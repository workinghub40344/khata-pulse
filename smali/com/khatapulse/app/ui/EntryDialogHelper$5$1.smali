.class Lcom/khatapulse/app/ui/EntryDialogHelper$5$1;
.super Ljava/lang/Object;
.source "EntryDialogHelper.java"

# interfaces
.implements Landroid/app/TimePickerDialog$OnTimeSetListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/ui/EntryDialogHelper$5;->onDateSet(Landroid/widget/DatePicker;III)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$5;

.field final synthetic val$dayOfMonth:I

.field final synthetic val$month:I

.field final synthetic val$year:I


# direct methods
.method constructor <init>(Lcom/khatapulse/app/ui/EntryDialogHelper$5;III)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 203
    iput-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$5$1;->this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$5;

    iput p2, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$5$1;->val$year:I

    iput p3, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$5$1;->val$month:I

    iput p4, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$5$1;->val$dayOfMonth:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimeSet(Landroid/widget/TimePicker;II)V
    .locals 7

    .line 206
    iget-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$5$1;->this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$5;

    iget-object v0, p1, Lcom/khatapulse/app/ui/EntryDialogHelper$5;->val$cal:Ljava/util/Calendar;

    iget v1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$5$1;->val$year:I

    iget v2, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$5$1;->val$month:I

    iget v3, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$5$1;->val$dayOfMonth:I

    const/4 v6, 0x0

    move v4, p2

    move v5, p3

    invoke-virtual/range {v0 .. v6}, Ljava/util/Calendar;->set(IIIIII)V

    .line 207
    iget-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$5$1;->this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$5;

    iget-object p1, p1, Lcom/khatapulse/app/ui/EntryDialogHelper$5;->val$millisHolder:[J

    iget-object p2, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$5$1;->this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$5;

    iget-object p2, p2, Lcom/khatapulse/app/ui/EntryDialogHelper$5;->val$cal:Ljava/util/Calendar;

    invoke-virtual {p2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p2

    const/4 v0, 0x0

    aput-wide p2, p1, v0

    .line 208
    iget-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$5$1;->this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$5;

    iget-object p1, p1, Lcom/khatapulse/app/ui/EntryDialogHelper$5;->val$tvDate:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$5$1;->this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$5;

    iget-object p2, p2, Lcom/khatapulse/app/ui/EntryDialogHelper$5;->val$millisHolder:[J

    aget-wide v0, p2, v0

    invoke-static {v0, v1}, Lcom/khatapulse/app/ui/FormatUtils;->formatDateTime(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 209
    return-void
.end method
