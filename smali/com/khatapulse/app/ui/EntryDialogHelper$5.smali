.class Lcom/khatapulse/app/ui/EntryDialogHelper$5;
.super Ljava/lang/Object;
.source "EntryDialogHelper.java"

# interfaces
.implements Landroid/app/DatePickerDialog$OnDateSetListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/ui/EntryDialogHelper;->pickDateTime(Landroid/app/Activity;[JLandroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$cal:Ljava/util/Calendar;

.field final synthetic val$millisHolder:[J

.field final synthetic val$tvDate:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/util/Calendar;[JLandroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 198
    iput-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$5;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$5;->val$cal:Ljava/util/Calendar;

    iput-object p3, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$5;->val$millisHolder:[J

    iput-object p4, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$5;->val$tvDate:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDateSet(Landroid/widget/DatePicker;III)V
    .locals 6

    .line 201
    new-instance v0, Landroid/app/TimePickerDialog;

    iget-object v1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$5;->val$activity:Landroid/app/Activity;

    new-instance v2, Lcom/khatapulse/app/ui/EntryDialogHelper$5$1;

    invoke-direct {v2, p0, p2, p3, p4}, Lcom/khatapulse/app/ui/EntryDialogHelper$5$1;-><init>(Lcom/khatapulse/app/ui/EntryDialogHelper$5;III)V

    iget-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$5;->val$cal:Ljava/util/Calendar;

    .line 211
    const/16 p2, 0xb

    invoke-virtual {p1, p2}, Ljava/util/Calendar;->get(I)I

    move-result v3

    iget-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$5;->val$cal:Ljava/util/Calendar;

    .line 212
    const/16 p2, 0xc

    invoke-virtual {p1, p2}, Ljava/util/Calendar;->get(I)I

    move-result v4

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Landroid/app/TimePickerDialog;-><init>(Landroid/content/Context;Landroid/app/TimePickerDialog$OnTimeSetListener;IIZ)V

    .line 214
    invoke-virtual {v0}, Landroid/app/TimePickerDialog;->show()V

    .line 215
    return-void
.end method
