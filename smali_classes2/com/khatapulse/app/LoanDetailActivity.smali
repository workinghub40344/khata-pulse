.class public Lcom/khatapulse/app/LoanDetailActivity;
.super Landroid/app/Activity;
.source "LoanDetailActivity.java"


# static fields
.field public static final EXTRA_LOAN_ID:Ljava/lang/String; = "extra_loan_id"


# instance fields
.field private btnDeleteAction:Landroid/widget/TextView;

.field private btnManual:Landroid/widget/TextView;

.field private db:Lcom/khatapulse/app/pulse/PulseDatabase;

.field private listContainer:Landroid/widget/LinearLayout;

.field private loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

.field private loanId:J

.field private selectMode:Z

.field private final selectedIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private tvPaidCount:Landroid/widget/TextView;

.field private tvTotalPaid:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgetdb(Lcom/khatapulse/app/LoanDetailActivity;)Lcom/khatapulse/app/pulse/PulseDatabase;
    .registers 1

    iget-object p0, p0, Lcom/khatapulse/app/LoanDetailActivity;->db:Lcom/khatapulse/app/pulse/PulseDatabase;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetloan(Lcom/khatapulse/app/LoanDetailActivity;)Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;
    .registers 1

    iget-object p0, p0, Lcom/khatapulse/app/LoanDetailActivity;->loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetselectMode(Lcom/khatapulse/app/LoanDetailActivity;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/khatapulse/app/LoanDetailActivity;->selectMode:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetselectedIds(Lcom/khatapulse/app/LoanDetailActivity;)Ljava/util/Set;
    .registers 1

    iget-object p0, p0, Lcom/khatapulse/app/LoanDetailActivity;->selectedIds:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputselectMode(Lcom/khatapulse/app/LoanDetailActivity;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/khatapulse/app/LoanDetailActivity;->selectMode:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshUi(Lcom/khatapulse/app/LoanDetailActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/khatapulse/app/LoanDetailActivity;->refreshUi()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowEmiFormDialog(Lcom/khatapulse/app/LoanDetailActivity;Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/khatapulse/app/LoanDetailActivity;->showEmiFormDialog(Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msyncSmsNow(Lcom/khatapulse/app/LoanDetailActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/khatapulse/app/LoanDetailActivity;->syncSmsNow()V

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 39
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 46
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/khatapulse/app/LoanDetailActivity;->selectMode:Z

    .line 47
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity;->selectedIds:Ljava/util/Set;

    return-void
.end method

.method private refreshUi()V
    .registers 17

    .line 238
    move-object/from16 v0, p0

    invoke-static {v0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v1

    .line 239
    iget-object v2, v0, Lcom/khatapulse/app/LoanDetailActivity;->db:Lcom/khatapulse/app/pulse/PulseDatabase;

    iget-wide v3, v0, Lcom/khatapulse/app/LoanDetailActivity;->loanId:J

    invoke-virtual {v2, v3, v4}, Lcom/khatapulse/app/pulse/PulseDatabase;->getEmiLoanById(J)Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    move-result-object v2

    iput-object v2, v0, Lcom/khatapulse/app/LoanDetailActivity;->loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    .line 240
    iget-object v2, v0, Lcom/khatapulse/app/LoanDetailActivity;->loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    if-nez v2, :cond_18

    .line 241
    invoke-virtual {v0}, Lcom/khatapulse/app/LoanDetailActivity;->finish()V

    .line 242
    return-void

    .line 244
    :cond_18
    invoke-direct {v0}, Lcom/khatapulse/app/LoanDetailActivity;->updateBottomBar()V

    .line 245
    iget-object v2, v0, Lcom/khatapulse/app/LoanDetailActivity;->tvTotalPaid:Landroid/widget/TextView;

    iget-object v3, v0, Lcom/khatapulse/app/LoanDetailActivity;->loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    iget-wide v3, v3, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->totalPaidAmount:D

    invoke-static {v3, v4}, Lcom/khatapulse/app/pulse/PulseUiUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 246
    iget-object v2, v0, Lcom/khatapulse/app/LoanDetailActivity;->tvPaidCount:Landroid/widget/TextView;

    iget-object v3, v0, Lcom/khatapulse/app/LoanDetailActivity;->loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    iget v3, v3, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->totalPaidCount:I

    iget-object v4, v0, Lcom/khatapulse/app/LoanDetailActivity;->loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    iget v4, v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->totalPaidCount:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_38

    const-string v4, " EMI"

    goto :goto_3a

    :cond_38
    const-string v4, " EMIs"

    :goto_3a
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 248
    iget-object v2, v0, Lcom/khatapulse/app/LoanDetailActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 249
    iget-object v2, v0, Lcom/khatapulse/app/LoanDetailActivity;->db:Lcom/khatapulse/app/pulse/PulseDatabase;

    iget-object v3, v0, Lcom/khatapulse/app/LoanDetailActivity;->loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    iget-wide v3, v3, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->id:J

    invoke-virtual {v2, v3, v4}, Lcom/khatapulse/app/pulse/PulseDatabase;->getPaymentsForLoan(J)Ljava/util/List;

    move-result-object v2

    .line 251
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 252
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 253
    const/16 v6, 0x10

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 254
    const/4 v7, 0x4

    invoke-static {v0, v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v8

    const/16 v9, 0x8

    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-virtual {v3, v8, v4, v4, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 256
    iget-object v8, v0, Lcom/khatapulse/app/LoanDetailActivity;->loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    iget-object v8, v8, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->loanNumber:Ljava/lang/String;

    .line 257
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "LOAN NO: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v11, "  \u2022  "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, " PAID"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iget-object v10, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textMuted:Ljava/lang/String;

    .line 256
    const/16 v11, 0xb

    invoke-static {v0, v8, v11, v10, v5}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v8

    .line 258
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v10, v4, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 259
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 261
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v8

    const/16 v10, 0xe

    const/16 v14, 0xc

    if-nez v8, :cond_10d

    .line 262
    nop

    .line 264
    iget-boolean v8, v0, Lcom/khatapulse/app/LoanDetailActivity;->selectMode:Z

    if-eqz v8, :cond_db

    iget-object v8, v0, Lcom/khatapulse/app/LoanDetailActivity;->selectedIds:Ljava/util/Set;

    invoke-interface {v8}, Ljava/util/Set;->size()I

    move-result v8

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v15

    if-ne v8, v15, :cond_d8

    const-string v8, "Unselect All"

    goto :goto_dd

    :cond_d8
    const-string v8, "Select All"

    goto :goto_dd

    :cond_db
    const-string v8, "Select"

    :goto_dd
    iget-object v15, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    .line 262
    invoke-static {v0, v8, v14, v15, v5}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v8

    .line 266
    iget-object v15, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primarySoftBg:Ljava/lang/String;

    iget-object v7, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primarySoftStroke:Ljava/lang/String;

    invoke-static {v0, v15, v7, v10}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v8, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 267
    invoke-static {v0, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v7

    const/4 v15, 0x6

    invoke-static {v0, v15}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v11

    .line 268
    invoke-static {v0, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v13

    invoke-static {v0, v15}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v15

    .line 267
    invoke-virtual {v8, v7, v11, v13, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 269
    new-instance v7, Lcom/khatapulse/app/LoanDetailActivity$7;

    invoke-direct {v7, v0, v2}, Lcom/khatapulse/app/LoanDetailActivity$7;-><init>(Lcom/khatapulse/app/LoanDetailActivity;Ljava/util/List;)V

    invoke-virtual {v8, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 282
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 284
    :cond_10d
    iget-object v7, v0, Lcom/khatapulse/app/LoanDetailActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 286
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_13b

    .line 287
    const-string v2, "Is loan ki abhi koi EMI record nahi hui hai.\n\'Sync SMS\' dabayein ya \'+ Mark EMI Paid\' se entry karein."

    iget-object v1, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textMuted:Ljava/lang/String;

    invoke-static {v0, v2, v10, v1, v4}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 290
    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v2

    const/16 v3, 0x14

    invoke-static {v0, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v4

    .line 291
    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v5

    invoke-static {v0, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v3

    .line 290
    invoke-virtual {v1, v2, v4, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 292
    iget-object v2, v0, Lcom/khatapulse/app/LoanDetailActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 293
    return-void

    .line 296
    :cond_13b
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_13f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_27c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;

    .line 297
    iget-object v7, v0, Lcom/khatapulse/app/LoanDetailActivity;->selectedIds:Ljava/util/Set;

    iget-wide v12, v3, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->id:J

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v7, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    .line 298
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 299
    invoke-virtual {v11, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 300
    nop

    .line 302
    if-eqz v7, :cond_165

    iget-object v12, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primarySoftBg:Ljava/lang/String;

    goto :goto_167

    :cond_165
    iget-object v12, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardBg:Ljava/lang/String;

    .line 303
    :goto_167
    if-eqz v7, :cond_16c

    iget-object v13, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    goto :goto_16e

    :cond_16c
    iget-object v13, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardStroke:Ljava/lang/String;

    .line 300
    :goto_16e
    invoke-static {v0, v12, v13, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 305
    invoke-static {v0, v10}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v12

    invoke-static {v0, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v13

    .line 306
    invoke-static {v0, v10}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v15

    invoke-static {v0, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v8

    .line 305
    invoke-virtual {v11, v12, v13, v15, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 307
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/4 v13, -0x2

    invoke-direct {v12, v8, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 309
    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v13

    iput v13, v12, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 310
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 312
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 313
    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 314
    iget-boolean v13, v0, Lcom/khatapulse/app/LoanDetailActivity;->selectMode:Z

    const-string v15, ""

    if-eqz v13, :cond_1ae

    if-eqz v7, :cond_1ab

    const-string v7, "\u2611  "

    goto :goto_1af

    :cond_1ab
    const-string v7, "\u2610  "

    goto :goto_1af

    :cond_1ae
    move-object v7, v15

    :goto_1af
    iget-wide v8, v3, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->amount:D

    invoke-static {v8, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 315
    iget-object v8, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->positive:Ljava/lang/String;

    invoke-static {v0, v7, v6, v8, v5}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v7

    .line 316
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v8, v4, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 317
    iget-object v8, v3, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->source:Ljava/lang/String;

    iget-object v6, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textMuted:Ljava/lang/String;

    const/16 v9, 0xb

    invoke-static {v0, v8, v9, v6, v5}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v6

    .line 318
    invoke-virtual {v12, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 319
    invoke-virtual {v12, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 320
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 322
    iget-object v6, v3, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->reason:Ljava/lang/String;

    if-eqz v6, :cond_20c

    iget-object v6, v3, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->reason:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_20c

    .line 323
    iget-object v6, v3, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->reason:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Reason: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_20e

    :cond_20c
    const-string v6, "Tap to Edit Reason"

    .line 324
    :goto_20e
    nop

    .line 325
    iget-object v7, v3, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->reason:Ljava/lang/String;

    if-eqz v7, :cond_21e

    iget-object v7, v3, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->reason:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_21e

    iget-object v7, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textPrimary:Ljava/lang/String;

    goto :goto_220

    :cond_21e
    iget-object v7, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->warning:Ljava/lang/String;

    .line 324
    :goto_220
    const/16 v8, 0xd

    invoke-static {v0, v6, v8, v7, v4}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v6

    .line 326
    const/4 v7, 0x4

    invoke-static {v0, v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-virtual {v6, v4, v8, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 327
    invoke-virtual {v11, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 329
    iget-wide v8, v3, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->paidAt:J

    .line 330
    invoke-static {v8, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->formatDate(J)Ljava/lang/String;

    move-result-object v6

    iget-boolean v8, v0, Lcom/khatapulse/app/LoanDetailActivity;->selectMode:Z

    if-eqz v8, :cond_23c

    goto :goto_23e

    :cond_23c
    const-string v15, "  \u2022  Tap to Edit"

    :goto_23e
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Date: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v8, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textMuted:Ljava/lang/String;

    .line 329
    const/16 v9, 0xb

    invoke-static {v0, v6, v9, v8, v4}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v11, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 333
    new-instance v6, Lcom/khatapulse/app/LoanDetailActivity$8;

    invoke-direct {v6, v0, v3}, Lcom/khatapulse/app/LoanDetailActivity$8;-><init>(Lcom/khatapulse/app/LoanDetailActivity;Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;)V

    invoke-virtual {v11, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 345
    new-instance v6, Lcom/khatapulse/app/LoanDetailActivity$9;

    invoke-direct {v6, v0, v3}, Lcom/khatapulse/app/LoanDetailActivity$9;-><init>(Lcom/khatapulse/app/LoanDetailActivity;Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;)V

    invoke-virtual {v11, v6}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 354
    iget-object v3, v0, Lcom/khatapulse/app/LoanDetailActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 355
    const/16 v6, 0x10

    const/16 v9, 0x8

    const/4 v12, -0x2

    goto/16 :goto_13f

    .line 356
    :cond_27c
    return-void
.end method

.method private showEmiFormDialog(Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;)V
    .registers 17

    .line 359
    move-object/from16 v8, p1

    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v7

    .line 360
    const/4 v9, 0x0

    const/4 v1, 0x1

    if-eqz v8, :cond_c

    move v5, v1

    goto :goto_d

    :cond_c
    move v5, v9

    .line 362
    :goto_d
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 363
    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 365
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    .line 366
    if-eqz v5, :cond_20

    .line 367
    iget-wide v2, v8, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->paidAt:J

    invoke-virtual {v4, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 369
    :cond_20
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "dd MMM yyyy"

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 371
    new-instance v3, Ljava/util/Date;

    .line 373
    invoke-virtual {v4}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v11

    invoke-direct {v3, v11, v12}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Date: "

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "   (Tap to Change)"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v6, v7, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    .line 371
    const/16 v11, 0xe

    invoke-static {p0, v3, v11, v6, v1}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    .line 375
    iget-object v6, v7, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primarySoftBg:Ljava/lang/String;

    iget-object v12, v7, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primarySoftStroke:Ljava/lang/String;

    const/16 v13, 0xa

    invoke-static {p0, v6, v12, v13}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 376
    invoke-static {p0, v11}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v6

    const/16 v12, 0xc

    invoke-static {p0, v12}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v14

    .line 377
    invoke-static {p0, v11}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v11

    invoke-static {p0, v12}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v12

    .line 376
    invoke-virtual {v3, v6, v14, v11, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 378
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    const/4 v12, -0x2

    invoke-direct {v6, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 380
    invoke-static {p0, v13}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v11

    iput v11, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 381
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 382
    new-instance v6, Lcom/khatapulse/app/LoanDetailActivity$10;

    invoke-direct {v6, p0, v4, v3, v2}, Lcom/khatapulse/app/LoanDetailActivity$10;-><init>(Lcom/khatapulse/app/LoanDetailActivity;Ljava/util/Calendar;Landroid/widget/TextView;Ljava/text/SimpleDateFormat;)V

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 403
    const-string v2, "EMI Amount (\u20b9)"

    const/16 v6, 0x2002

    invoke-static {p0, v2, v6}, Lcom/khatapulse/app/pulse/PulseUiUtils;->styledInput(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v2

    .line 406
    if-eqz v5, :cond_a5

    .line 407
    iget-wide v11, v8, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->amount:D

    invoke-static {v11, v12}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_be

    .line 408
    :cond_a5
    iget-object v6, p0, Lcom/khatapulse/app/LoanDetailActivity;->loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    iget-wide v11, v6, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->expectedAmount:D

    const-wide/16 v13, 0x0

    cmpl-double v6, v11, v13

    if-lez v6, :cond_be

    .line 409
    iget-object v6, p0, Lcom/khatapulse/app/LoanDetailActivity;->loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    iget-wide v11, v6, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->expectedAmount:D

    invoke-static {v11, v12}, Ljava/lang/Math;->round(D)J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 412
    :cond_be
    :goto_be
    iget-object v6, p0, Lcom/khatapulse/app/LoanDetailActivity;->loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    iget-object v6, v6, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->loanName:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Reason (e.g. "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v11, " EMI)"

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/16 v11, 0x4001

    invoke-static {p0, v6, v11}, Lcom/khatapulse/app/pulse/PulseUiUtils;->styledInput(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v6

    .line 415
    if-eqz v5, :cond_e6

    iget-object v11, v8, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->reason:Ljava/lang/String;

    goto :goto_fd

    :cond_e6
    iget-object v11, p0, Lcom/khatapulse/app/LoanDetailActivity;->loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    iget-object v11, v11, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->loanName:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " EMI"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    :goto_fd
    invoke-virtual {v6, v11}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 417
    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 418
    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 419
    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 421
    new-array v1, v1, [Landroid/app/AlertDialog;

    .line 422
    nop

    .line 424
    if-eqz v5, :cond_111

    const-string v3, "Edit EMI Entry"

    goto :goto_113

    :cond_111
    const-string v3, "Mark EMI Paid"

    :goto_113
    move-object v11, v3

    .line 425
    iget-object v3, p0, Lcom/khatapulse/app/LoanDetailActivity;->loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    iget-object v3, v3, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->loanName:Ljava/lang/String;

    if-eqz v5, :cond_126

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v12, " \u2022 Fingerprint/PIN verify hoga"

    goto :goto_13f

    :cond_126
    iget-object v12, p0, Lcom/khatapulse/app/LoanDetailActivity;->loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    iget-object v12, v12, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->loanNumber:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v13, " ("

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v12, ")"

    :goto_13f
    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v12, v3

    .line 427
    if-eqz v5, :cond_14d

    const-string v3, "Verify & Save"

    goto :goto_14f

    :cond_14d
    const-string v3, "Save EMI"

    :goto_14f
    move-object v13, v3

    .line 428
    if-eqz v5, :cond_155

    iget-object v3, v7, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    goto :goto_157

    :cond_155
    iget-object v3, v7, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->positive:Ljava/lang/String;

    :goto_157
    move-object v14, v3

    new-instance v0, Lcom/khatapulse/app/LoanDetailActivity$11;

    move-object v3, v6

    move-object v6, v1

    move-object v1, p0

    invoke-direct/range {v0 .. v8}, Lcom/khatapulse/app/LoanDetailActivity$11;-><init>(Lcom/khatapulse/app/LoanDetailActivity;Landroid/widget/EditText;Landroid/widget/EditText;Ljava/util/Calendar;Z[Landroid/app/AlertDialog;Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;)V

    .line 422
    move-object v8, v6

    const/4 v6, 0x1

    move-object v7, v0

    move-object v3, v10

    move-object v1, v11

    move-object v2, v12

    move-object v4, v13

    move-object v5, v14

    move-object v0, p0

    invoke-static/range {v0 .. v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->showCardDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/app/AlertDialog;

    move-result-object v1

    aput-object v1, v8, v9

    .line 465
    return-void
.end method

.method private syncSmsNow()V
    .registers 3

    .line 152
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/khatapulse/app/LoanDetailActivity$2;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/LoanDetailActivity$2;-><init>(Lcom/khatapulse/app/LoanDetailActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 166
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 167
    return-void
.end method

.method private updateBottomBar()V
    .registers 7

    .line 170
    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v0

    .line 171
    iget-boolean v1, p0, Lcom/khatapulse/app/LoanDetailActivity;->selectMode:Z

    const/4 v2, -0x1

    const/16 v3, 0x18

    if-eqz v1, :cond_73

    .line 172
    iget-object v1, p0, Lcom/khatapulse/app/LoanDetailActivity;->btnManual:Landroid/widget/TextView;

    const-string v4, "Cancel Select"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 173
    iget-object v1, p0, Lcom/khatapulse/app/LoanDetailActivity;->btnManual:Landroid/widget/TextView;

    iget-object v4, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->inputBg:Ljava/lang/String;

    iget-object v5, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardStroke:Ljava/lang/String;

    invoke-static {p0, v4, v5, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 174
    iget-object v1, p0, Lcom/khatapulse/app/LoanDetailActivity;->btnManual:Landroid/widget/TextView;

    iget-object v0, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textPrimary:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 175
    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity;->btnManual:Landroid/widget/TextView;

    new-instance v1, Lcom/khatapulse/app/LoanDetailActivity$3;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/LoanDetailActivity$3;-><init>(Lcom/khatapulse/app/LoanDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 184
    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/khatapulse/app/LoanDetailActivity;->selectedIds:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Delete ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ")"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 185
    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    const-string v1, "#dc2626"

    invoke-static {p0, v1, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedBg(Landroid/app/Activity;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 186
    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 187
    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    new-instance v1, Lcom/khatapulse/app/LoanDetailActivity$4;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/LoanDetailActivity$4;-><init>(Lcom/khatapulse/app/LoanDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_bd

    .line 208
    :cond_73
    iget-object v1, p0, Lcom/khatapulse/app/LoanDetailActivity;->btnManual:Landroid/widget/TextView;

    const-string v4, "+ Mark EMI Paid"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 209
    iget-object v1, p0, Lcom/khatapulse/app/LoanDetailActivity;->btnManual:Landroid/widget/TextView;

    iget-object v4, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    invoke-static {p0, v4, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedBg(Landroid/app/Activity;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 210
    iget-object v1, p0, Lcom/khatapulse/app/LoanDetailActivity;->btnManual:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 211
    iget-object v1, p0, Lcom/khatapulse/app/LoanDetailActivity;->btnManual:Landroid/widget/TextView;

    new-instance v2, Lcom/khatapulse/app/LoanDetailActivity$5;

    invoke-direct {v2, p0}, Lcom/khatapulse/app/LoanDetailActivity$5;-><init>(Lcom/khatapulse/app/LoanDetailActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 218
    iget-object v1, p0, Lcom/khatapulse/app/LoanDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    const-string v2, "Delete Loan"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 219
    iget-object v1, p0, Lcom/khatapulse/app/LoanDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    iget-object v2, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardBg:Ljava/lang/String;

    iget-object v4, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->negative:Ljava/lang/String;

    invoke-static {p0, v2, v4, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 220
    iget-object v1, p0, Lcom/khatapulse/app/LoanDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    iget-object v0, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->negative:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 221
    iget-object v0, p0, Lcom/khatapulse/app/LoanDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    new-instance v1, Lcom/khatapulse/app/LoanDetailActivity$6;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/LoanDetailActivity$6;-><init>(Lcom/khatapulse/app/LoanDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 235
    :goto_bd
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 18

    .line 57
    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 58
    invoke-static {v0}, Lcom/khatapulse/app/pulse/PulseTheme;->applyWindowColors(Landroid/app/Activity;)V

    .line 59
    invoke-static {v0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v1

    .line 61
    invoke-static {v0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getInstance(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseDatabase;

    move-result-object v2

    iput-object v2, v0, Lcom/khatapulse/app/LoanDetailActivity;->db:Lcom/khatapulse/app/pulse/PulseDatabase;

    .line 62
    invoke-virtual {v0}, Lcom/khatapulse/app/LoanDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "extra_loan_id"

    const-wide/16 v4, -0x1

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, v0, Lcom/khatapulse/app/LoanDetailActivity;->loanId:J

    .line 63
    iget-object v2, v0, Lcom/khatapulse/app/LoanDetailActivity;->db:Lcom/khatapulse/app/pulse/PulseDatabase;

    iget-wide v3, v0, Lcom/khatapulse/app/LoanDetailActivity;->loanId:J

    invoke-virtual {v2, v3, v4}, Lcom/khatapulse/app/pulse/PulseDatabase;->getEmiLoanById(J)Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    move-result-object v2

    iput-object v2, v0, Lcom/khatapulse/app/LoanDetailActivity;->loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    .line 64
    iget-object v2, v0, Lcom/khatapulse/app/LoanDetailActivity;->loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    if-nez v2, :cond_32

    .line 65
    invoke-virtual {v0}, Lcom/khatapulse/app/LoanDetailActivity;->finish()V

    .line 66
    return-void

    .line 69
    :cond_32
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 70
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 71
    iget-object v4, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->pageBg:Ljava/lang/String;

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 73
    iget-object v4, v0, Lcom/khatapulse/app/LoanDetailActivity;->loan:Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    iget-object v4, v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->loanName:Ljava/lang/String;

    new-instance v5, Lcom/khatapulse/app/LoanDetailActivity$1;

    invoke-direct {v5, v0}, Lcom/khatapulse/app/LoanDetailActivity$1;-><init>(Lcom/khatapulse/app/LoanDetailActivity;)V

    const-string v6, "Sync SMS"

    invoke-static {v0, v4, v6, v5}, Lcom/khatapulse/app/pulse/PulseUiUtils;->buildHeader(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 79
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 82
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 83
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 84
    iget-object v7, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->heroBg:Ljava/lang/String;

    const/16 v8, 0x10

    invoke-static {v0, v7, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedBg(Landroid/app/Activity;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 85
    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v7

    const/16 v9, 0xe

    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v10

    .line 86
    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v11

    .line 85
    invoke-virtual {v5, v7, v10, v8, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 87
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/4 v10, -0x2

    invoke-direct {v7, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 89
    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v11

    const/4 v12, 0x4

    invoke-static {v0, v12}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v12

    .line 90
    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v13

    const/16 v14, 0xa

    invoke-static {v0, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v15

    .line 89
    invoke-virtual {v7, v11, v12, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 91
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 94
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 95
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v11, v6, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    const-string v11, "TOTAL PAID"

    const-string v13, "#94a3b8"

    invoke-static {v0, v11, v14, v13, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v11

    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 97
    const-string v11, "\u20b90"

    const-string v15, "#34d399"

    const/16 v9, 0x16

    invoke-static {v0, v11, v9, v15, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v11

    iput-object v11, v0, Lcom/khatapulse/app/LoanDetailActivity;->tvTotalPaid:Landroid/widget/TextView;

    .line 98
    iget-object v11, v0, Lcom/khatapulse/app/LoanDetailActivity;->tvTotalPaid:Landroid/widget/TextView;

    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 100
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 101
    invoke-virtual {v11, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 102
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v6, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v15}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 103
    const-string v10, "INSTALLMENTS PAID"

    invoke-static {v0, v10, v14, v13, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 104
    const-string v10, "0 EMIs"

    const-string v13, "#ffffff"

    invoke-static {v0, v10, v9, v13, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lcom/khatapulse/app/LoanDetailActivity;->tvPaidCount:Landroid/widget/TextView;

    .line 105
    iget-object v9, v0, Lcom/khatapulse/app/LoanDetailActivity;->tvPaidCount:Landroid/widget/TextView;

    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 107
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 108
    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 109
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 111
    new-instance v5, Landroid/widget/ScrollView;

    invoke-direct {v5, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 112
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v8, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v7}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v7, v0, Lcom/khatapulse/app/LoanDetailActivity;->listContainer:Landroid/widget/LinearLayout;

    .line 115
    iget-object v7, v0, Lcom/khatapulse/app/LoanDetailActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 116
    iget-object v7, v0, Lcom/khatapulse/app/LoanDetailActivity;->listContainer:Landroid/widget/LinearLayout;

    const/16 v8, 0xe

    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v9

    .line 117
    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v11

    .line 116
    invoke-virtual {v7, v9, v6, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 118
    iget-object v7, v0, Lcom/khatapulse/app/LoanDetailActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 119
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 122
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 123
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 124
    iget-object v7, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardBg:Ljava/lang/String;

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 125
    const/16 v8, 0xe

    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-static {v0, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v9

    .line 126
    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-static {v0, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v11

    .line 125
    invoke-virtual {v5, v7, v9, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 128
    const-string v7, "+ Mark EMI Paid"

    invoke-static {v0, v7, v8, v13, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/khatapulse/app/LoanDetailActivity;->btnManual:Landroid/widget/TextView;

    .line 129
    iget-object v7, v0, Lcom/khatapulse/app/LoanDetailActivity;->btnManual:Landroid/widget/TextView;

    const/16 v8, 0x11

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 130
    iget-object v7, v0, Lcom/khatapulse/app/LoanDetailActivity;->btnManual:Landroid/widget/TextView;

    iget-object v9, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    const/16 v10, 0x18

    invoke-static {v0, v9, v10}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedBg(Landroid/app/Activity;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 131
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x30

    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v11

    invoke-direct {v7, v6, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 132
    const/4 v11, 0x6

    invoke-static {v0, v11}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v13

    iput v13, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 133
    iget-object v13, v0, Lcom/khatapulse/app/LoanDetailActivity;->btnManual:Landroid/widget/TextView;

    invoke-virtual {v13, v7}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    const-string v7, "Delete Loan"

    iget-object v13, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->negative:Ljava/lang/String;

    const/16 v14, 0xe

    invoke-static {v0, v7, v14, v13, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/khatapulse/app/LoanDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    .line 136
    iget-object v3, v0, Lcom/khatapulse/app/LoanDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 137
    iget-object v3, v0, Lcom/khatapulse/app/LoanDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    iget-object v7, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardBg:Ljava/lang/String;

    iget-object v1, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->negative:Ljava/lang/String;

    invoke-static {v0, v7, v1, v10}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 138
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-direct {v1, v6, v3, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 139
    invoke-static {v0, v11}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 140
    iget-object v3, v0, Lcom/khatapulse/app/LoanDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    iget-object v1, v0, Lcom/khatapulse/app/LoanDetailActivity;->btnManual:Landroid/widget/TextView;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 143
    iget-object v1, v0, Lcom/khatapulse/app/LoanDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 144
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 146
    invoke-virtual {v0, v2}, Lcom/khatapulse/app/LoanDetailActivity;->setContentView(Landroid/view/View;)V

    .line 147
    invoke-static {v0, v4, v5}, Lcom/khatapulse/app/ui/UiInsetsHelper;->applyEdgeToEdgeInsets(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;)V

    .line 148
    invoke-direct {v0}, Lcom/khatapulse/app/LoanDetailActivity;->refreshUi()V

    .line 149
    return-void
.end method
