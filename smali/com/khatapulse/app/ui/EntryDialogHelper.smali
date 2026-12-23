.class public final Lcom/khatapulse/app/ui/EntryDialogHelper;
.super Ljava/lang/Object;
.source "EntryDialogHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/khatapulse/app/ui/EntryDialogHelper$OnEntrySavedListener;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    .line 30
    invoke-static {p0, p1, p2, p3}, Lcom/khatapulse/app/ui/EntryDialogHelper;->updateDirectionButtons(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Landroid/app/Activity;[JLandroid/widget/TextView;)V
    .locals 0

    .line 30
    invoke-static {p0, p1, p2}, Lcom/khatapulse/app/ui/EntryDialogHelper;->pickDateTime(Landroid/app/Activity;[JLandroid/widget/TextView;)V

    return-void
.end method

.method private static pickDateTime(Landroid/app/Activity;[JLandroid/widget/TextView;)V
    .locals 9

    .line 193
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 194
    const/4 v1, 0x0

    aget-wide v1, p1, v1

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 196
    new-instance v3, Landroid/app/DatePickerDialog;

    new-instance v5, Lcom/khatapulse/app/ui/EntryDialogHelper$5;

    invoke-direct {v5, p0, v0, p1, p2}, Lcom/khatapulse/app/ui/EntryDialogHelper$5;-><init>(Landroid/app/Activity;Ljava/util/Calendar;[JLandroid/widget/TextView;)V

    .line 217
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result v6

    .line 218
    const/4 p1, 0x2

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result v7

    .line 219
    const/4 p1, 0x5

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result v8

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Landroid/app/DatePickerDialog;-><init>(Landroid/content/Context;Landroid/app/DatePickerDialog$OnDateSetListener;III)V

    .line 220
    invoke-virtual {v3}, Landroid/app/DatePickerDialog;->show()V

    .line 221
    return-void
.end method

.method public static showEntryDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;DLjava/lang/String;JLjava/lang/String;Lcom/khatapulse/app/ui/EntryDialogHelper$OnEntrySavedListener;)V
    .locals 13

    .line 52
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f040004

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 53
    const v1, 0x7f03004f

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 54
    const v3, 0x7f03001a

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 55
    const v4, 0x7f03001b

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 56
    const v5, 0x7f03002a

    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/AutoCompleteTextView;

    .line 57
    const v6, 0x7f030029

    invoke-virtual {v0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/EditText;

    .line 58
    const v7, 0x7f03002b

    invoke-virtual {v0, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/EditText;

    .line 59
    const v8, 0x7f030047

    invoke-virtual {v0, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    .line 60
    const v9, 0x7f030022

    invoke-virtual {v0, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/CheckBox;

    .line 62
    const/4 v10, 0x0

    if-eqz p10, :cond_0

    invoke-virtual/range {p10 .. p10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_0

    .line 63
    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 64
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\ud83c\udf99 Suna: \""

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual/range {p10 .. p10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "\""

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 65
    invoke-virtual {v9, v10}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_0

    .line 67
    :cond_0
    const/16 v11, 0x8

    invoke-virtual {v1, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 68
    invoke-virtual {v9, v11}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 71
    :goto_0
    invoke-static {p0}, Lcom/khatapulse/app/db/DatabaseHelper;->getInstance(Landroid/content/Context;)Lcom/khatapulse/app/db/DatabaseHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/khatapulse/app/db/DatabaseHelper;->getAllCustomerNames()Ljava/util/List;

    move-result-object v1

    .line 72
    new-instance v11, Landroid/widget/ArrayAdapter;

    const v12, 0x109000a

    invoke-direct {v11, p0, v12, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 74
    invoke-virtual {v5, v11}, Landroid/widget/AutoCompleteTextView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 76
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 77
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/AutoCompleteTextView;->setText(Ljava/lang/CharSequence;)V

    .line 79
    :cond_1
    if-eqz p3, :cond_2

    .line 80
    invoke-virtual {v5, v10}, Landroid/widget/AutoCompleteTextView;->setEnabled(Z)V

    .line 83
    :cond_2
    const-wide/16 v11, 0x0

    cmpl-double v1, p5, v11

    if-lez v1, :cond_3

    .line 84
    invoke-static/range {p5 .. p6}, Lcom/khatapulse/app/ui/FormatUtils;->formatRupeesForSpeech(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 86
    :cond_3
    if-eqz p7, :cond_4

    invoke-virtual/range {p7 .. p7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    .line 87
    invoke-virtual/range {p7 .. p7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 90
    :cond_4
    nop

    .line 91
    const-string v1, "RECEIVED"

    move-object/from16 v11, p4

    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5

    .line 92
    goto :goto_1

    :cond_5
    const-string v1, "GAVE"

    :goto_1
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 94
    aget-object v11, v1, v10

    invoke-static {p0, v3, v4, v11}, Lcom/khatapulse/app/ui/EntryDialogHelper;->updateDirectionButtons(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;)V

    .line 96
    new-instance v11, Lcom/khatapulse/app/ui/EntryDialogHelper$1;

    invoke-direct {v11, v1, p0, v3, v4}, Lcom/khatapulse/app/ui/EntryDialogHelper$1;-><init>([Ljava/lang/String;Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 103
    new-instance v11, Lcom/khatapulse/app/ui/EntryDialogHelper$2;

    invoke-direct {v11, v1, p0, v3, v4}, Lcom/khatapulse/app/ui/EntryDialogHelper$2;-><init>([Ljava/lang/String;Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 111
    nop

    .line 112
    const-wide/16 v3, 0x0

    cmp-long v3, p8, v3

    if-lez v3, :cond_6

    move-wide/from16 v3, p8

    goto :goto_2

    :cond_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    :goto_2
    const/4 v11, 0x1

    new-array v11, v11, [J

    aput-wide v3, v11, v10

    .line 114
    aget-wide v3, v11, v10

    invoke-static {v3, v4}, Lcom/khatapulse/app/ui/FormatUtils;->formatDateTime(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 115
    new-instance v3, Lcom/khatapulse/app/ui/EntryDialogHelper$3;

    invoke-direct {v3, p0, v11, v8}, Lcom/khatapulse/app/ui/EntryDialogHelper$3;-><init>(Landroid/app/Activity;[JLandroid/widget/TextView;)V

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 122
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 123
    invoke-virtual {v3, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 124
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 125
    const-string v0, "Save Karein"

    invoke-virtual {p1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 126
    const-string v0, "Cancel"

    invoke-virtual {p1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 127
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 129
    new-instance v0, Lcom/khatapulse/app/ui/EntryDialogHelper$4;

    move-object/from16 p7, p0

    move-object p2, p1

    move-object/from16 p8, p11

    move-object p1, v0

    move-object/from16 p9, v1

    move-object/from16 p3, v5

    move-object/from16 p4, v6

    move-object/from16 p5, v7

    move-object/from16 p6, v9

    move-object/from16 p10, v11

    invoke-direct/range {p1 .. p10}, Lcom/khatapulse/app/ui/EntryDialogHelper$4;-><init>(Landroid/app/AlertDialog;Landroid/widget/AutoCompleteTextView;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/app/Activity;Lcom/khatapulse/app/ui/EntryDialogHelper$OnEntrySavedListener;[Ljava/lang/String;[J)V

    move-object p0, p2

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 170
    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    .line 171
    return-void
.end method

.method private static updateDirectionButtons(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 2

    .line 175
    nop

    .line 176
    const v0, 0x7f010010

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getColor(I)I

    move-result p0

    .line 178
    const-string v0, "GAVE"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    const v0, 0x7f020005

    const/4 v1, -0x1

    if-eqz p3, :cond_0

    .line 179
    const p3, 0x7f020006

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 180
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 181
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 182
    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 184
    :cond_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 185
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 186
    const p0, 0x7f020004

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 187
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 189
    :goto_0
    return-void
.end method
