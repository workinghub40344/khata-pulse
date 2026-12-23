.class public Lcom/khatapulse/app/EmiTrackerActivity;
.super Landroid/app/Activity;
.source "EmiTrackerActivity.java"


# instance fields
.field private btnBottomAction:Landroid/widget/TextView;

.field private btnBottomCancel:Landroid/widget/TextView;

.field private db:Lcom/khatapulse/app/pulse/PulseDatabase;

.field private listContainer:Landroid/widget/LinearLayout;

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

.field private showRecentTab:Z

.field private tabLoans:Landroid/widget/TextView;

.field private tabRecent:Landroid/widget/TextView;

.field private tvTotalEmisAll:Landroid/widget/TextView;

.field private tvTotalPaidAll:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgetdb(Lcom/khatapulse/app/EmiTrackerActivity;)Lcom/khatapulse/app/pulse/PulseDatabase;
    .registers 1

    iget-object p0, p0, Lcom/khatapulse/app/EmiTrackerActivity;->db:Lcom/khatapulse/app/pulse/PulseDatabase;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetselectMode(Lcom/khatapulse/app/EmiTrackerActivity;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/khatapulse/app/EmiTrackerActivity;->selectMode:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetselectedIds(Lcom/khatapulse/app/EmiTrackerActivity;)Ljava/util/Set;
    .registers 1

    iget-object p0, p0, Lcom/khatapulse/app/EmiTrackerActivity;->selectedIds:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputselectMode(Lcom/khatapulse/app/EmiTrackerActivity;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/khatapulse/app/EmiTrackerActivity;->selectMode:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputshowRecentTab(Lcom/khatapulse/app/EmiTrackerActivity;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/khatapulse/app/EmiTrackerActivity;->showRecentTab:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshUi(Lcom/khatapulse/app/EmiTrackerActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/khatapulse/app/EmiTrackerActivity;->refreshUi()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowAddLoanDialog(Lcom/khatapulse/app/EmiTrackerActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/khatapulse/app/EmiTrackerActivity;->showAddLoanDialog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msyncSmsNow(Lcom/khatapulse/app/EmiTrackerActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/khatapulse/app/EmiTrackerActivity;->syncSmsNow()V

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 34
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 43
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/khatapulse/app/EmiTrackerActivity;->showRecentTab:Z

    .line 44
    iput-boolean v0, p0, Lcom/khatapulse/app/EmiTrackerActivity;->selectMode:Z

    .line 45
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/khatapulse/app/EmiTrackerActivity;->selectedIds:Ljava/util/Set;

    return-void
.end method

.method private refreshUi()V
    .registers 11

    .line 212
    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v0

    .line 213
    invoke-direct {p0}, Lcom/khatapulse/app/EmiTrackerActivity;->updateTabStyles()V

    .line 214
    iget-object v1, p0, Lcom/khatapulse/app/EmiTrackerActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 215
    iget-object v1, p0, Lcom/khatapulse/app/EmiTrackerActivity;->db:Lcom/khatapulse/app/pulse/PulseDatabase;

    invoke-virtual {v1}, Lcom/khatapulse/app/pulse/PulseDatabase;->getAllEmiLoans()Ljava/util/List;

    move-result-object v1

    .line 217
    nop

    .line 218
    nop

    .line 219
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    move v6, v5

    :goto_1c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    .line 220
    iget-wide v8, v7, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->totalPaidAmount:D

    add-double/2addr v3, v8

    .line 221
    iget v7, v7, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->totalPaidCount:I

    add-int/2addr v6, v7

    .line 222
    goto :goto_1c

    .line 223
    :cond_2f
    iget-object v2, p0, Lcom/khatapulse/app/EmiTrackerActivity;->tvTotalPaidAll:Landroid/widget/TextView;

    invoke-static {v3, v4}, Lcom/khatapulse/app/pulse/PulseUiUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 224
    iget-object v2, p0, Lcom/khatapulse/app/EmiTrackerActivity;->tvTotalEmisAll:Landroid/widget/TextView;

    const/4 v3, 0x1

    if-ne v6, v3, :cond_40

    const-string v3, " EMI"

    goto :goto_42

    :cond_40
    const-string v3, " EMIs"

    :goto_42
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 226
    iget-boolean v2, p0, Lcom/khatapulse/app/EmiTrackerActivity;->selectMode:Z

    const/16 v3, 0x18

    if-eqz v2, :cond_a9

    iget-boolean v2, p0, Lcom/khatapulse/app/EmiTrackerActivity;->showRecentTab:Z

    if-nez v2, :cond_a9

    .line 227
    iget-object v0, p0, Lcom/khatapulse/app/EmiTrackerActivity;->btnBottomCancel:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 228
    iget-object v0, p0, Lcom/khatapulse/app/EmiTrackerActivity;->btnBottomCancel:Landroid/widget/TextView;

    new-instance v2, Lcom/khatapulse/app/EmiTrackerActivity$5;

    invoke-direct {v2, p0}, Lcom/khatapulse/app/EmiTrackerActivity$5;-><init>(Lcom/khatapulse/app/EmiTrackerActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 236
    iget-object v0, p0, Lcom/khatapulse/app/EmiTrackerActivity;->btnBottomAction:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/khatapulse/app/EmiTrackerActivity;->selectedIds:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Delete Loans ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ")"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 237
    iget-object v0, p0, Lcom/khatapulse/app/EmiTrackerActivity;->btnBottomAction:Landroid/widget/TextView;

    const-string v2, "#dc2626"

    invoke-static {p0, v2, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedBg(Landroid/app/Activity;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 238
    iget-object v0, p0, Lcom/khatapulse/app/EmiTrackerActivity;->btnBottomAction:Landroid/widget/TextView;

    new-instance v2, Lcom/khatapulse/app/EmiTrackerActivity$6;

    invoke-direct {v2, p0}, Lcom/khatapulse/app/EmiTrackerActivity$6;-><init>(Lcom/khatapulse/app/EmiTrackerActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_cc

    .line 258
    :cond_a9
    iget-object v2, p0, Lcom/khatapulse/app/EmiTrackerActivity;->btnBottomCancel:Landroid/widget/TextView;

    const/16 v4, 0x8

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 259
    iget-object v2, p0, Lcom/khatapulse/app/EmiTrackerActivity;->btnBottomAction:Landroid/widget/TextView;

    const-string v4, "+ Add Loan Number"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 260
    iget-object v2, p0, Lcom/khatapulse/app/EmiTrackerActivity;->btnBottomAction:Landroid/widget/TextView;

    iget-object v0, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    invoke-static {p0, v0, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedBg(Landroid/app/Activity;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 261
    iget-object v0, p0, Lcom/khatapulse/app/EmiTrackerActivity;->btnBottomAction:Landroid/widget/TextView;

    new-instance v2, Lcom/khatapulse/app/EmiTrackerActivity$7;

    invoke-direct {v2, p0}, Lcom/khatapulse/app/EmiTrackerActivity$7;-><init>(Lcom/khatapulse/app/EmiTrackerActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 269
    :goto_cc
    iget-boolean v0, p0, Lcom/khatapulse/app/EmiTrackerActivity;->showRecentTab:Z

    if-nez v0, :cond_d4

    .line 270
    invoke-direct {p0, v1}, Lcom/khatapulse/app/EmiTrackerActivity;->renderRegisteredLoans(Ljava/util/List;)V

    goto :goto_d7

    .line 272
    :cond_d4
    invoke-direct {p0}, Lcom/khatapulse/app/EmiTrackerActivity;->renderRecentPayments()V

    .line 274
    :goto_d7
    return-void
.end method

.method private renderRecentPayments()V
    .registers 15

    .line 381
    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v0

    .line 382
    iget-object v1, p0, Lcom/khatapulse/app/EmiTrackerActivity;->db:Lcom/khatapulse/app/pulse/PulseDatabase;

    const/16 v2, 0x28

    invoke-virtual {v1, v2}, Lcom/khatapulse/app/pulse/PulseDatabase;->getRecentEmiPayments(I)Ljava/util/List;

    move-result-object v1

    .line 383
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/16 v3, 0xe

    const/16 v4, 0xc

    const/4 v5, 0x0

    if-eqz v2, :cond_3a

    .line 384
    const-string v1, "Abhi koi EMI payment record nahi hai."

    iget-object v0, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textMuted:Ljava/lang/String;

    invoke-static {p0, v1, v3, v0, v5}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v0

    .line 387
    invoke-static {p0, v4}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v1

    const/16 v2, 0x18

    invoke-static {p0, v2}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v3

    .line 388
    invoke-static {p0, v4}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v4

    invoke-static {p0, v2}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v2

    .line 387
    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 389
    iget-object v1, p0, Lcom/khatapulse/app/EmiTrackerActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 390
    return-void

    .line 393
    :cond_3a
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_11f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;

    .line 394
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 395
    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 396
    iget-object v8, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardBg:Ljava/lang/String;

    iget-object v9, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardStroke:Ljava/lang/String;

    invoke-static {p0, v8, v9, v4}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 397
    invoke-static {p0, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-static {p0, v4}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v9

    .line 398
    invoke-static {p0, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-static {p0, v4}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v11

    .line 397
    invoke-virtual {v6, v8, v9, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 399
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    const/4 v10, -0x2

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 401
    const/16 v9, 0x8

    invoke-static {p0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 402
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 404
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 405
    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 406
    iget-object v9, v2, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->loanName:Ljava/lang/String;

    iget-object v11, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textPrimary:Ljava/lang/String;

    const/16 v12, 0xf

    invoke-static {p0, v9, v12, v11, v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v9

    .line 407
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v11, v5, v10, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 408
    iget-wide v10, v2, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->amount:D

    invoke-static {v10, v11}, Lcom/khatapulse/app/pulse/PulseUiUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v10

    iget-object v11, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->positive:Ljava/lang/String;

    invoke-static {p0, v10, v12, v11, v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v7

    .line 409
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 410
    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 411
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 413
    iget-object v7, v2, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->reason:Ljava/lang/String;

    if-eqz v7, :cond_e6

    iget-object v7, v2, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->reason:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_e6

    .line 414
    iget-object v7, v2, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->reason:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Reason: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iget-object v8, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textPrimary:Ljava/lang/String;

    invoke-static {p0, v7, v4, v8, v5}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v7

    .line 415
    const/4 v8, 0x3

    invoke-static {p0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-virtual {v7, v5, v8, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 416
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 419
    :cond_e6
    iget-wide v7, v2, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->paidAt:J

    .line 420
    invoke-static {v7, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->formatDate(J)Ljava/lang/String;

    move-result-object v7

    iget-object v8, v2, Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;->source:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "  \u2022  "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iget-object v8, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textMuted:Ljava/lang/String;

    .line 419
    const/16 v9, 0xb

    invoke-static {p0, v7, v9, v8, v5}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 422
    new-instance v7, Lcom/khatapulse/app/EmiTrackerActivity$11;

    invoke-direct {v7, p0, v2}, Lcom/khatapulse/app/EmiTrackerActivity$11;-><init>(Lcom/khatapulse/app/EmiTrackerActivity;Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;)V

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 430
    iget-object v2, p0, Lcom/khatapulse/app/EmiTrackerActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 431
    goto/16 :goto_3e

    .line 432
    :cond_11f
    return-void
.end method

.method private renderRegisteredLoans(Ljava/util/List;)V
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;",
            ">;)V"
        }
    .end annotation

    .line 277
    move-object/from16 v0, p0

    invoke-static {v0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v1

    .line 278
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/16 v3, 0xe

    const/16 v4, 0xc

    const/4 v5, 0x0

    if-eqz v2, :cond_34

    .line 279
    const-string v2, "Koi Loan Number add nahi hai.\nNeeche \'+ Add Loan Number\' dabakar loan (jaise Chetak Scooty) aur uska Loan No. dalein."

    iget-object v1, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textMuted:Ljava/lang/String;

    invoke-static {v0, v2, v3, v1, v5}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 282
    invoke-static {v0, v4}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v2

    const/16 v3, 0x18

    invoke-static {v0, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v5

    .line 283
    invoke-static {v0, v4}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v4

    invoke-static {v0, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v3

    .line 282
    invoke-virtual {v1, v2, v5, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 284
    iget-object v2, v0, Lcom/khatapulse/app/EmiTrackerActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 285
    return-void

    .line 288
    :cond_34
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 289
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 290
    const/16 v6, 0x10

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 291
    const/4 v7, 0x4

    invoke-static {v0, v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v8

    const/16 v9, 0x8

    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v9

    invoke-virtual {v2, v8, v5, v5, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 292
    const-string v8, "MY LOANS (TAP TO OPEN)"

    iget-object v9, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textMuted:Ljava/lang/String;

    const/16 v10, 0xb

    const/4 v11, 0x1

    invoke-static {v0, v8, v10, v9, v11}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v8

    .line 293
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v9, v5, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 294
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 296
    iget-boolean v8, v0, Lcom/khatapulse/app/EmiTrackerActivity;->selectMode:Z

    if-eqz v8, :cond_6f

    const-string v8, "Done"

    goto :goto_71

    :cond_6f
    const-string v8, "Select"

    :goto_71
    iget-object v9, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    invoke-static {v0, v8, v4, v9, v11}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v8

    .line 297
    iget-object v9, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primarySoftBg:Ljava/lang/String;

    iget-object v14, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primarySoftStroke:Ljava/lang/String;

    invoke-static {v0, v9, v14, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 298
    invoke-static {v0, v4}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v9

    const/4 v14, 0x6

    invoke-static {v0, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v15

    .line 299
    invoke-static {v0, v4}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-static {v0, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v4

    .line 298
    invoke-virtual {v8, v9, v15, v7, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 300
    new-instance v4, Lcom/khatapulse/app/EmiTrackerActivity$8;

    invoke-direct {v4, v0}, Lcom/khatapulse/app/EmiTrackerActivity$8;-><init>(Lcom/khatapulse/app/EmiTrackerActivity;)V

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 308
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 309
    iget-object v4, v0, Lcom/khatapulse/app/EmiTrackerActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 311
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_aa
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1f1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;

    .line 312
    iget-object v7, v0, Lcom/khatapulse/app/EmiTrackerActivity;->selectedIds:Ljava/util/Set;

    iget-wide v8, v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->id:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    .line 313
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 314
    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 315
    nop

    .line 317
    if-eqz v7, :cond_d0

    iget-object v9, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primarySoftBg:Ljava/lang/String;

    goto :goto_d2

    :cond_d0
    iget-object v9, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardBg:Ljava/lang/String;

    .line 318
    :goto_d2
    if-eqz v7, :cond_d7

    iget-object v15, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    goto :goto_d9

    :cond_d7
    iget-object v15, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardStroke:Ljava/lang/String;

    .line 315
    :goto_d9
    invoke-static {v0, v9, v15, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 320
    invoke-static {v0, v6}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v9

    invoke-static {v0, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v15

    .line 321
    invoke-static {v0, v6}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v14

    invoke-static {v0, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v10

    .line 320
    invoke-virtual {v8, v9, v15, v14, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 322
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v9, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 324
    const/16 v10, 0xa

    invoke-static {v0, v10}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 325
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 327
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 328
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 329
    iget-boolean v10, v0, Lcom/khatapulse/app/EmiTrackerActivity;->selectMode:Z

    if-eqz v10, :cond_118

    if-eqz v7, :cond_115

    const-string v7, "\u2611  "

    goto :goto_11a

    :cond_115
    const-string v7, "\u2610  "

    goto :goto_11a

    :cond_118
    const-string v7, ""

    :goto_11a
    iget-object v10, v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->loanName:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 330
    iget-object v10, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textPrimary:Ljava/lang/String;

    invoke-static {v0, v7, v6, v10, v11}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v7

    .line 331
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v5, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 332
    nop

    .line 334
    iget-boolean v10, v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->paidThisMonth:Z

    if-eqz v10, :cond_143

    const-string v10, "PAID THIS MONTH"

    goto :goto_145

    :cond_143
    const-string v10, "PENDING"

    .line 336
    :goto_145
    iget-boolean v14, v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->paidThisMonth:Z

    if-eqz v14, :cond_14c

    iget-object v14, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->positive:Ljava/lang/String;

    goto :goto_14e

    :cond_14c
    iget-object v14, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->warning:Ljava/lang/String;

    .line 332
    :goto_14e
    const/16 v15, 0xb

    invoke-static {v0, v10, v15, v14, v11}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v10

    .line 338
    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 339
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 340
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 342
    iget-object v7, v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->loanNumber:Ljava/lang/String;

    iget v9, v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->dueDay:I

    iget-wide v12, v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->expectedAmount:D

    .line 343
    invoke-static {v12, v13}, Lcom/khatapulse/app/pulse/PulseUiUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Loan No: "

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "  \u2022  Due: "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "th  \u2022  EMI: "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 344
    iget-object v7, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textMuted:Ljava/lang/String;

    const/16 v9, 0xc

    invoke-static {v0, v3, v9, v7, v5}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    .line 345
    const/4 v7, 0x4

    invoke-static {v0, v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v12

    invoke-virtual {v3, v5, v12, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 346
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 348
    iget v3, v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->totalPaidCount:I

    iget-wide v12, v4, Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;->totalPaidAmount:D

    invoke-static {v12, v13}, Lcom/khatapulse/app/pulse/PulseUiUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v13, " EMIs Paid  \u2022  Total: "

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 349
    const/16 v12, 0xd

    iget-object v13, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    invoke-static {v0, v3, v12, v13, v11}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    .line 350
    const/4 v12, 0x6

    invoke-static {v0, v12}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v13

    invoke-virtual {v3, v5, v13, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 351
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 353
    new-instance v3, Lcom/khatapulse/app/EmiTrackerActivity$9;

    invoke-direct {v3, v0, v4}, Lcom/khatapulse/app/EmiTrackerActivity$9;-><init>(Lcom/khatapulse/app/EmiTrackerActivity;Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;)V

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 367
    new-instance v3, Lcom/khatapulse/app/EmiTrackerActivity$10;

    invoke-direct {v3, v0, v4}, Lcom/khatapulse/app/EmiTrackerActivity$10;-><init>(Lcom/khatapulse/app/EmiTrackerActivity;Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;)V

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 376
    iget-object v3, v0, Lcom/khatapulse/app/EmiTrackerActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 377
    move v14, v12

    move v10, v15

    const/16 v3, 0xe

    const/4 v12, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    goto/16 :goto_aa

    .line 378
    :cond_1f1
    return-void
.end method

.method private showAddLoanDialog()V
    .registers 12

    .line 435
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 436
    const/4 v0, 0x1

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 438
    const-string v1, "Loan / Category Name (e.g. Chetak Scooty)"

    const/16 v2, 0x2001

    invoke-static {p0, v1, v2}, Lcom/khatapulse/app/pulse/PulseUiUtils;->styledInput(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v6

    .line 441
    const-string v1, "Loan Number / Last 4 digits (e.g. 9821)"

    invoke-static {p0, v1, v0}, Lcom/khatapulse/app/pulse/PulseUiUtils;->styledInput(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v7

    .line 444
    const-string v1, "Monthly EMI Amount (\u20b9)"

    const/16 v2, 0x2002

    invoke-static {p0, v1, v2}, Lcom/khatapulse/app/pulse/PulseUiUtils;->styledInput(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v8

    .line 447
    const-string v1, "Due Day of Month (1-31, e.g. 5)"

    const/4 v2, 0x2

    invoke-static {p0, v1, v2}, Lcom/khatapulse/app/pulse/PulseUiUtils;->styledInput(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v9

    .line 451
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 452
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 453
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 454
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 456
    new-array v10, v0, [Landroid/app/AlertDialog;

    .line 457
    nop

    .line 463
    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v0

    iget-object v0, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    new-instance v4, Lcom/khatapulse/app/EmiTrackerActivity$12;

    move-object v5, p0

    invoke-direct/range {v4 .. v10}, Lcom/khatapulse/app/EmiTrackerActivity$12;-><init>(Lcom/khatapulse/app/EmiTrackerActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;[Landroid/app/AlertDialog;)V

    .line 457
    const-string v1, "Add EMI Loan"

    const-string v2, "Loan Number match hote hi SMS se har mahine EMI auto-save hogi."

    move-object v7, v4

    const-string v4, "Save Loan"

    const/4 v6, 0x1

    move-object v5, v0

    move-object v0, p0

    invoke-static/range {v0 .. v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->showCardDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/app/AlertDialog;

    move-result-object v1

    const/4 v0, 0x0

    aput-object v1, v10, v0

    .line 483
    return-void
.end method

.method private syncSmsNow()V
    .registers 3

    .line 181
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/khatapulse/app/EmiTrackerActivity$4;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/EmiTrackerActivity$4;-><init>(Lcom/khatapulse/app/EmiTrackerActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 195
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 196
    return-void
.end method

.method private updateTabStyles()V
    .registers 7

    .line 199
    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v0

    .line 200
    iget-object v1, p0, Lcom/khatapulse/app/EmiTrackerActivity;->tabLoans:Landroid/widget/TextView;

    iget-boolean v2, p0, Lcom/khatapulse/app/EmiTrackerActivity;->showRecentTab:Z

    const/16 v3, 0x16

    if-nez v2, :cond_13

    .line 201
    iget-object v2, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    invoke-static {p0, v2, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedBg(Landroid/app/Activity;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    goto :goto_1b

    .line 202
    :cond_13
    iget-object v2, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardBg:Ljava/lang/String;

    iget-object v4, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardStroke:Ljava/lang/String;

    invoke-static {p0, v2, v4, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    .line 200
    :goto_1b
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 203
    iget-object v1, p0, Lcom/khatapulse/app/EmiTrackerActivity;->tabLoans:Landroid/widget/TextView;

    iget-boolean v2, p0, Lcom/khatapulse/app/EmiTrackerActivity;->showRecentTab:Z

    const-string v4, "#ffffff"

    if-nez v2, :cond_28

    move-object v2, v4

    goto :goto_2a

    :cond_28
    iget-object v2, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textPrimary:Ljava/lang/String;

    :goto_2a
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 205
    iget-object v1, p0, Lcom/khatapulse/app/EmiTrackerActivity;->tabRecent:Landroid/widget/TextView;

    iget-boolean v2, p0, Lcom/khatapulse/app/EmiTrackerActivity;->showRecentTab:Z

    if-eqz v2, :cond_3e

    .line 206
    iget-object v2, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    invoke-static {p0, v2, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedBg(Landroid/app/Activity;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    goto :goto_46

    .line 207
    :cond_3e
    iget-object v2, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardBg:Ljava/lang/String;

    iget-object v5, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardStroke:Ljava/lang/String;

    invoke-static {p0, v2, v5, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    .line 205
    :goto_46
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 208
    iget-object v1, p0, Lcom/khatapulse/app/EmiTrackerActivity;->tabRecent:Landroid/widget/TextView;

    iget-boolean v2, p0, Lcom/khatapulse/app/EmiTrackerActivity;->showRecentTab:Z

    if-eqz v2, :cond_50

    goto :goto_52

    :cond_50
    iget-object v4, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textPrimary:Ljava/lang/String;

    :goto_52
    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 209
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 18

    .line 49
    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 50
    invoke-static {v0}, Lcom/khatapulse/app/pulse/PulseTheme;->applyWindowColors(Landroid/app/Activity;)V

    .line 51
    invoke-static {v0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v1

    .line 52
    invoke-static {v0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getInstance(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseDatabase;

    move-result-object v2

    iput-object v2, v0, Lcom/khatapulse/app/EmiTrackerActivity;->db:Lcom/khatapulse/app/pulse/PulseDatabase;

    .line 54
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 55
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 56
    iget-object v4, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->pageBg:Ljava/lang/String;

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 58
    new-instance v4, Lcom/khatapulse/app/EmiTrackerActivity$1;

    invoke-direct {v4, v0}, Lcom/khatapulse/app/EmiTrackerActivity$1;-><init>(Lcom/khatapulse/app/EmiTrackerActivity;)V

    const-string v5, "EMI Tracker"

    const-string v6, "Sync SMS"

    invoke-static {v0, v5, v6, v4}, Lcom/khatapulse/app/pulse/PulseUiUtils;->buildHeader(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 64
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 66
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 67
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 68
    iget-object v7, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->heroBg:Ljava/lang/String;

    const/16 v8, 0x10

    invoke-static {v0, v7, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedBg(Landroid/app/Activity;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 69
    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v7

    const/16 v9, 0xe

    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v10

    .line 70
    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v11

    .line 69
    invoke-virtual {v5, v7, v10, v8, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 71
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/4 v10, -0x2

    invoke-direct {v7, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 73
    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v11

    const/4 v12, 0x4

    invoke-static {v0, v12}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v12

    .line 74
    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v13

    const/16 v14, 0xa

    invoke-static {v0, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v15

    .line 73
    invoke-virtual {v7, v11, v12, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 75
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 77
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 78
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 79
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v11, v6, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    const-string v11, "TOTAL EMI PAID"

    const-string v13, "#94a3b8"

    invoke-static {v0, v11, v14, v13, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v11

    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 81
    const-string v11, "#34d399"

    const-string v15, "\u20b90"

    const/16 v9, 0x16

    invoke-static {v0, v15, v9, v11, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v11

    iput-object v11, v0, Lcom/khatapulse/app/EmiTrackerActivity;->tvTotalPaidAll:Landroid/widget/TextView;

    .line 82
    iget-object v11, v0, Lcom/khatapulse/app/EmiTrackerActivity;->tvTotalPaidAll:Landroid/widget/TextView;

    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 84
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 85
    invoke-virtual {v11, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 86
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v6, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v15}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 87
    const-string v15, "INSTALLMENTS PAID"

    invoke-static {v0, v15, v14, v13, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v13

    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 88
    const-string v13, "0 EMIs"

    const-string v15, "#ffffff"

    invoke-static {v0, v13, v9, v15, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lcom/khatapulse/app/EmiTrackerActivity;->tvTotalEmisAll:Landroid/widget/TextView;

    .line 89
    iget-object v9, v0, Lcom/khatapulse/app/EmiTrackerActivity;->tvTotalEmisAll:Landroid/widget/TextView;

    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 91
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 92
    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 93
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 96
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 97
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 98
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 100
    const/16 v9, 0xe

    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v11

    invoke-static {v0, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v9

    invoke-virtual {v7, v10, v6, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 101
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 103
    const-string v7, "Registered Loans"

    const/16 v9, 0xd

    invoke-static {v0, v7, v9, v15, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/khatapulse/app/EmiTrackerActivity;->tabLoans:Landroid/widget/TextView;

    .line 104
    iget-object v7, v0, Lcom/khatapulse/app/EmiTrackerActivity;->tabLoans:Landroid/widget/TextView;

    const/16 v10, 0x11

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 105
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v11, 0x2c

    invoke-static {v0, v11}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v13

    invoke-direct {v7, v6, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 106
    const/4 v13, 0x5

    invoke-static {v0, v13}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v14

    iput v14, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 107
    iget-object v14, v0, Lcom/khatapulse/app/EmiTrackerActivity;->tabLoans:Landroid/widget/TextView;

    invoke-virtual {v14, v7}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    iget-object v7, v0, Lcom/khatapulse/app/EmiTrackerActivity;->tabLoans:Landroid/widget/TextView;

    new-instance v14, Lcom/khatapulse/app/EmiTrackerActivity$2;

    invoke-direct {v14, v0}, Lcom/khatapulse/app/EmiTrackerActivity$2;-><init>(Lcom/khatapulse/app/EmiTrackerActivity;)V

    invoke-virtual {v7, v14}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 118
    const-string v7, "Recent EMI"

    iget-object v14, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textPrimary:Ljava/lang/String;

    invoke-static {v0, v7, v9, v14, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/khatapulse/app/EmiTrackerActivity;->tabRecent:Landroid/widget/TextView;

    .line 119
    iget-object v7, v0, Lcom/khatapulse/app/EmiTrackerActivity;->tabRecent:Landroid/widget/TextView;

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 120
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v11}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v9

    invoke-direct {v7, v6, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 121
    invoke-static {v0, v13}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 122
    iget-object v9, v0, Lcom/khatapulse/app/EmiTrackerActivity;->tabRecent:Landroid/widget/TextView;

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    iget-object v7, v0, Lcom/khatapulse/app/EmiTrackerActivity;->tabRecent:Landroid/widget/TextView;

    new-instance v9, Lcom/khatapulse/app/EmiTrackerActivity$3;

    invoke-direct {v9, v0}, Lcom/khatapulse/app/EmiTrackerActivity$3;-><init>(Lcom/khatapulse/app/EmiTrackerActivity;)V

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 133
    iget-object v7, v0, Lcom/khatapulse/app/EmiTrackerActivity;->tabLoans:Landroid/widget/TextView;

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    iget-object v7, v0, Lcom/khatapulse/app/EmiTrackerActivity;->tabRecent:Landroid/widget/TextView;

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 135
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 137
    new-instance v5, Landroid/widget/ScrollView;

    invoke-direct {v5, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 138
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v8, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v7}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 140
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v7, v0, Lcom/khatapulse/app/EmiTrackerActivity;->listContainer:Landroid/widget/LinearLayout;

    .line 141
    iget-object v7, v0, Lcom/khatapulse/app/EmiTrackerActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 142
    iget-object v7, v0, Lcom/khatapulse/app/EmiTrackerActivity;->listContainer:Landroid/widget/LinearLayout;

    const/16 v9, 0xe

    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v8

    .line 143
    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v11

    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v13

    .line 142
    invoke-virtual {v7, v8, v6, v11, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 144
    iget-object v7, v0, Lcom/khatapulse/app/EmiTrackerActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 145
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 147
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 148
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 149
    iget-object v7, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardBg:Ljava/lang/String;

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 150
    const/16 v9, 0xe

    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v7

    const/16 v8, 0xa

    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v11

    .line 151
    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v13

    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v8

    .line 150
    invoke-virtual {v5, v7, v11, v13, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 153
    const-string v7, "Cancel"

    iget-object v8, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textPrimary:Ljava/lang/String;

    invoke-static {v0, v7, v9, v8, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/khatapulse/app/EmiTrackerActivity;->btnBottomCancel:Landroid/widget/TextView;

    .line 154
    iget-object v7, v0, Lcom/khatapulse/app/EmiTrackerActivity;->btnBottomCancel:Landroid/widget/TextView;

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 155
    iget-object v7, v0, Lcom/khatapulse/app/EmiTrackerActivity;->btnBottomCancel:Landroid/widget/TextView;

    iget-object v8, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->inputBg:Ljava/lang/String;

    iget-object v9, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardStroke:Ljava/lang/String;

    const/16 v11, 0x18

    invoke-static {v0, v8, v9, v11}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 156
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x30

    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v9

    invoke-direct {v7, v6, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 157
    const/4 v9, 0x6

    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 158
    iget-object v9, v0, Lcom/khatapulse/app/EmiTrackerActivity;->btnBottomCancel:Landroid/widget/TextView;

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 159
    iget-object v7, v0, Lcom/khatapulse/app/EmiTrackerActivity;->btnBottomCancel:Landroid/widget/TextView;

    const/16 v9, 0x8

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 161
    const-string v7, "+ Add Loan Number"

    const/16 v9, 0xf

    invoke-static {v0, v7, v9, v15, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/khatapulse/app/EmiTrackerActivity;->btnBottomAction:Landroid/widget/TextView;

    .line 162
    iget-object v3, v0, Lcom/khatapulse/app/EmiTrackerActivity;->btnBottomAction:Landroid/widget/TextView;

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 163
    iget-object v3, v0, Lcom/khatapulse/app/EmiTrackerActivity;->btnBottomAction:Landroid/widget/TextView;

    iget-object v1, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    invoke-static {v0, v1, v11}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedBg(Landroid/app/Activity;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 164
    iget-object v1, v0, Lcom/khatapulse/app/EmiTrackerActivity;->btnBottomAction:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-direct {v3, v6, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 166
    iget-object v1, v0, Lcom/khatapulse/app/EmiTrackerActivity;->btnBottomCancel:Landroid/widget/TextView;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 167
    iget-object v1, v0, Lcom/khatapulse/app/EmiTrackerActivity;->btnBottomAction:Landroid/widget/TextView;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 168
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 170
    invoke-virtual {v0, v2}, Lcom/khatapulse/app/EmiTrackerActivity;->setContentView(Landroid/view/View;)V

    .line 171
    invoke-static {v0, v4, v5}, Lcom/khatapulse/app/ui/UiInsetsHelper;->applyEdgeToEdgeInsets(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;)V

    .line 172
    return-void
.end method

.method protected onResume()V
    .registers 1

    .line 176
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 177
    invoke-direct {p0}, Lcom/khatapulse/app/EmiTrackerActivity;->refreshUi()V

    .line 178
    return-void
.end method
