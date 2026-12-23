.class public Lcom/khatapulse/app/CardDetailActivity;
.super Landroid/app/Activity;
.source "CardDetailActivity.java"


# static fields
.field public static final EXTRA_CARD_ID:Ljava/lang/String; = "extra_card_id"


# instance fields
.field private bottomBar:Landroid/widget/LinearLayout;

.field private btnDeleteAction:Landroid/widget/TextView;

.field private btnManual:Landroid/widget/TextView;

.field private card:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

.field private cardId:J

.field private cycleTabsRow:Landroid/widget/LinearLayout;

.field private db:Lcom/khatapulse/app/pulse/PulseDatabase;

.field private listContainer:Landroid/widget/LinearLayout;

.field private selectMode:Z

.field private selectedCycleOffset:I

.field private final selectedIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private tvBillDayInfo:Landroid/widget/TextView;

.field private tvCycleTotal:Landroid/widget/TextView;

.field private tvPendingCount:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgetcard(Lcom/khatapulse/app/CardDetailActivity;)Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;
    .registers 1

    iget-object p0, p0, Lcom/khatapulse/app/CardDetailActivity;->card:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdb(Lcom/khatapulse/app/CardDetailActivity;)Lcom/khatapulse/app/pulse/PulseDatabase;
    .registers 1

    iget-object p0, p0, Lcom/khatapulse/app/CardDetailActivity;->db:Lcom/khatapulse/app/pulse/PulseDatabase;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetselectMode(Lcom/khatapulse/app/CardDetailActivity;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/khatapulse/app/CardDetailActivity;->selectMode:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetselectedIds(Lcom/khatapulse/app/CardDetailActivity;)Ljava/util/Set;
    .registers 1

    iget-object p0, p0, Lcom/khatapulse/app/CardDetailActivity;->selectedIds:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputselectMode(Lcom/khatapulse/app/CardDetailActivity;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/khatapulse/app/CardDetailActivity;->selectMode:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputselectedCycleOffset(Lcom/khatapulse/app/CardDetailActivity;I)V
    .registers 2

    iput p1, p0, Lcom/khatapulse/app/CardDetailActivity;->selectedCycleOffset:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshUi(Lcom/khatapulse/app/CardDetailActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/khatapulse/app/CardDetailActivity;->refreshUi()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mselectCycleForTimestamp(Lcom/khatapulse/app/CardDetailActivity;J)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/khatapulse/app/CardDetailActivity;->selectCycleForTimestamp(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowEditBillDayDialog(Lcom/khatapulse/app/CardDetailActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/khatapulse/app/CardDetailActivity;->showEditBillDayDialog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowSpendFormDialog(Lcom/khatapulse/app/CardDetailActivity;Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/khatapulse/app/CardDetailActivity;->showSpendFormDialog(Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msyncSmsNow(Lcom/khatapulse/app/CardDetailActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/khatapulse/app/CardDetailActivity;->syncSmsNow()V

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 40
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 46
    const/4 v0, 0x0

    iput v0, p0, Lcom/khatapulse/app/CardDetailActivity;->selectedCycleOffset:I

    .line 48
    iput-boolean v0, p0, Lcom/khatapulse/app/CardDetailActivity;->selectMode:Z

    .line 49
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/khatapulse/app/CardDetailActivity;->selectedIds:Ljava/util/Set;

    return-void
.end method

.method private refreshUi()V
    .registers 22

    .line 270
    move-object/from16 v0, p0

    invoke-static {v0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v1

    .line 271
    iget-object v2, v0, Lcom/khatapulse/app/CardDetailActivity;->db:Lcom/khatapulse/app/pulse/PulseDatabase;

    iget-wide v3, v0, Lcom/khatapulse/app/CardDetailActivity;->cardId:J

    invoke-virtual {v2, v3, v4}, Lcom/khatapulse/app/pulse/PulseDatabase;->getCreditCardById(J)Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    move-result-object v2

    iput-object v2, v0, Lcom/khatapulse/app/CardDetailActivity;->card:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    .line 272
    iget-object v2, v0, Lcom/khatapulse/app/CardDetailActivity;->card:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    if-nez v2, :cond_18

    .line 273
    invoke-virtual {v0}, Lcom/khatapulse/app/CardDetailActivity;->finish()V

    .line 274
    return-void

    .line 276
    :cond_18
    iget-object v2, v0, Lcom/khatapulse/app/CardDetailActivity;->tvBillDayInfo:Landroid/widget/TextView;

    iget-object v3, v0, Lcom/khatapulse/app/CardDetailActivity;->card:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    iget v3, v3, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->billDay:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Bill Generation Day: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "th  (Tap to Change)"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 277
    invoke-direct {v0}, Lcom/khatapulse/app/CardDetailActivity;->updateBottomBar()V

    .line 279
    iget-object v2, v0, Lcom/khatapulse/app/CardDetailActivity;->cycleTabsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 280
    const/4 v2, 0x0

    move v3, v2

    :goto_44
    const/4 v4, 0x5

    const-string v5, ""

    const/16 v6, 0x10

    const/16 v7, 0x14

    const/4 v8, -0x2

    const/16 v9, 0x8

    const/16 v10, 0xc

    if-ge v3, v4, :cond_ce

    .line 281
    nop

    .line 282
    iget-object v4, v0, Lcom/khatapulse/app/CardDetailActivity;->card:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    iget v4, v4, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->billDay:I

    invoke-static {v4, v3}, Lcom/khatapulse/app/pulse/PulseDatabase;->getBillingCycle(II)Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;

    move-result-object v4

    .line 283
    iget v12, v0, Lcom/khatapulse/app/CardDetailActivity;->selectedCycleOffset:I

    if-ne v3, v12, :cond_61

    const/4 v11, 0x1

    goto :goto_62

    :cond_61
    move v11, v2

    .line 284
    :goto_62
    nop

    .line 286
    if-nez v3, :cond_67

    const-string v5, "Current: "

    :cond_67
    iget-object v4, v4, Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;->label:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 288
    if-eqz v11, :cond_7f

    const-string v5, "#ffffff"

    goto :goto_81

    :cond_7f
    iget-object v5, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textPrimary:Ljava/lang/String;

    .line 284
    :goto_81
    invoke-static {v0, v4, v10, v5, v11}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    .line 290
    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 291
    if-eqz v11, :cond_93

    .line 292
    iget-object v5, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    invoke-static {v0, v5, v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedBg(Landroid/app/Activity;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    goto :goto_9b

    .line 293
    :cond_93
    iget-object v5, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardBg:Ljava/lang/String;

    iget-object v10, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardStroke:Ljava/lang/String;

    invoke-static {v0, v5, v10, v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    .line 291
    :goto_9b
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 294
    invoke-static {v0, v6}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v5

    invoke-static {v0, v6}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-virtual {v4, v5, v2, v6, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 295
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 296
    const/16 v6, 0x2a

    invoke-static {v0, v6}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-direct {v5, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 297
    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 298
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 299
    new-instance v5, Lcom/khatapulse/app/CardDetailActivity$8;

    invoke-direct {v5, v0, v3}, Lcom/khatapulse/app/CardDetailActivity$8;-><init>(Lcom/khatapulse/app/CardDetailActivity;I)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 307
    iget-object v5, v0, Lcom/khatapulse/app/CardDetailActivity;->cycleTabsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 280
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_44

    .line 310
    :cond_ce
    iget-object v3, v0, Lcom/khatapulse/app/CardDetailActivity;->card:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    iget v3, v3, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->billDay:I

    iget v4, v0, Lcom/khatapulse/app/CardDetailActivity;->selectedCycleOffset:I

    invoke-static {v3, v4}, Lcom/khatapulse/app/pulse/PulseDatabase;->getBillingCycle(II)Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;

    move-result-object v3

    .line 311
    iget-object v12, v0, Lcom/khatapulse/app/CardDetailActivity;->db:Lcom/khatapulse/app/pulse/PulseDatabase;

    iget-object v4, v0, Lcom/khatapulse/app/CardDetailActivity;->card:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    iget-wide v13, v4, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->id:J

    iget-object v4, v0, Lcom/khatapulse/app/CardDetailActivity;->card:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    iget-object v15, v4, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->last4:Ljava/lang/String;

    iget-wide v7, v3, Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;->startMs:J

    move-object/from16 v20, v5

    iget-wide v4, v3, Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;->endMs:J

    move-wide/from16 v18, v4

    move-wide/from16 v16, v7

    invoke-virtual/range {v12 .. v19}, Lcom/khatapulse/app/pulse/PulseDatabase;->getCardCycleTotal(JLjava/lang/String;JJ)D

    move-result-wide v4

    .line 312
    iget-object v12, v0, Lcom/khatapulse/app/CardDetailActivity;->db:Lcom/khatapulse/app/pulse/PulseDatabase;

    iget-object v7, v0, Lcom/khatapulse/app/CardDetailActivity;->card:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    iget-wide v13, v7, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->id:J

    iget-object v7, v0, Lcom/khatapulse/app/CardDetailActivity;->card:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    iget-object v15, v7, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->last4:Ljava/lang/String;

    iget-wide v7, v3, Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;->startMs:J

    iget-wide v10, v3, Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;->endMs:J

    move-wide/from16 v16, v7

    move-wide/from16 v18, v10

    invoke-virtual/range {v12 .. v19}, Lcom/khatapulse/app/pulse/PulseDatabase;->getPendingReasonCountForCard(JLjava/lang/String;JJ)I

    move-result v7

    .line 313
    iget-object v8, v0, Lcom/khatapulse/app/CardDetailActivity;->tvCycleTotal:Landroid/widget/TextView;

    invoke-static {v4, v5}, Lcom/khatapulse/app/pulse/PulseUiUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 314
    iget-object v4, v0, Lcom/khatapulse/app/CardDetailActivity;->tvPendingCount:Landroid/widget/TextView;

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 316
    iget-object v4, v0, Lcom/khatapulse/app/CardDetailActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 317
    iget-object v10, v0, Lcom/khatapulse/app/CardDetailActivity;->db:Lcom/khatapulse/app/pulse/PulseDatabase;

    iget-object v4, v0, Lcom/khatapulse/app/CardDetailActivity;->card:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    iget-wide v11, v4, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->id:J

    iget-object v4, v0, Lcom/khatapulse/app/CardDetailActivity;->card:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    iget-object v13, v4, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->last4:Ljava/lang/String;

    iget-wide v14, v3, Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;->startMs:J

    iget-wide v4, v3, Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;->endMs:J

    move-wide/from16 v16, v4

    invoke-virtual/range {v10 .. v17}, Lcom/khatapulse/app/pulse/PulseDatabase;->getCardSpendsForCycle(JLjava/lang/String;JJ)Ljava/util/List;

    move-result-object v4

    .line 321
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 322
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 323
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 324
    const/4 v6, 0x4

    invoke-static {v0, v6}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-virtual {v5, v7, v2, v2, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 326
    iget-object v7, v3, Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;->label:Ljava/lang/String;

    .line 328
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v8

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "SPENDS ("

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, ") \u2022 "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iget-object v8, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textMuted:Ljava/lang/String;

    .line 326
    const/16 v10, 0xb

    const/4 v11, 0x1

    invoke-static {v0, v7, v10, v8, v11}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v7

    .line 330
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, -0x2

    invoke-direct {v8, v2, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 331
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 333
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v7

    const/16 v8, 0xe

    if-nez v7, :cond_1d6

    .line 334
    nop

    .line 336
    iget-boolean v7, v0, Lcom/khatapulse/app/CardDetailActivity;->selectMode:Z

    if-eqz v7, :cond_1a1

    iget-object v7, v0, Lcom/khatapulse/app/CardDetailActivity;->selectedIds:Ljava/util/Set;

    invoke-interface {v7}, Ljava/util/Set;->size()I

    move-result v7

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v12

    if-ne v7, v12, :cond_19e

    const-string v7, "Unselect All"

    goto :goto_1a3

    :cond_19e
    const-string v7, "Select All"

    goto :goto_1a3

    :cond_1a1
    const-string v7, "Select"

    :goto_1a3
    iget-object v12, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    .line 334
    const/16 v13, 0xc

    const/4 v14, 0x1

    invoke-static {v0, v7, v13, v12, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v7

    .line 338
    iget-object v12, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primarySoftBg:Ljava/lang/String;

    iget-object v14, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primarySoftStroke:Ljava/lang/String;

    invoke-static {v0, v12, v14, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 339
    invoke-static {v0, v13}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v12

    const/4 v14, 0x6

    invoke-static {v0, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v15

    .line 340
    invoke-static {v0, v13}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-static {v0, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v13

    .line 339
    invoke-virtual {v7, v12, v15, v10, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 341
    new-instance v10, Lcom/khatapulse/app/CardDetailActivity$9;

    invoke-direct {v10, v0, v4}, Lcom/khatapulse/app/CardDetailActivity$9;-><init>(Lcom/khatapulse/app/CardDetailActivity;Ljava/util/List;)V

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 354
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 356
    :cond_1d6
    iget-object v7, v0, Lcom/khatapulse/app/CardDetailActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 358
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_21d

    .line 359
    iget-object v3, v3, Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;->label:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Is billing cycle ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") me koi spend nahi mila."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v1, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textMuted:Ljava/lang/String;

    invoke-static {v0, v3, v8, v1, v2}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 362
    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v2

    const/16 v4, 0x14

    invoke-static {v0, v4}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v3

    .line 363
    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v5

    invoke-static {v0, v4}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v4

    .line 362
    invoke-virtual {v1, v2, v3, v5, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 364
    iget-object v2, v0, Lcom/khatapulse/app/CardDetailActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 365
    return-void

    .line 368
    :cond_21d
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_221
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_373

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;

    .line 369
    iget-object v5, v0, Lcom/khatapulse/app/CardDetailActivity;->selectedIds:Ljava/util/Set;

    iget-wide v12, v4, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->id:J

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    .line 370
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 371
    const/4 v14, 0x1

    invoke-virtual {v7, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 372
    nop

    .line 374
    if-eqz v5, :cond_248

    iget-object v10, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primarySoftBg:Ljava/lang/String;

    goto :goto_24a

    :cond_248
    iget-object v10, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardBg:Ljava/lang/String;

    .line 375
    :goto_24a
    if-eqz v5, :cond_24f

    iget-object v12, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    goto :goto_251

    :cond_24f
    iget-object v12, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardStroke:Ljava/lang/String;

    .line 372
    :goto_251
    const/16 v13, 0xc

    invoke-static {v0, v10, v12, v13}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 377
    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-static {v0, v13}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v12

    .line 378
    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v14

    invoke-static {v0, v13}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v15

    .line 377
    invoke-virtual {v7, v10, v12, v14, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 379
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    const/4 v14, -0x2

    invoke-direct {v10, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 381
    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v12

    iput v12, v10, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 382
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 384
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 385
    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 386
    iget-object v12, v4, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->merchant:Ljava/lang/String;

    if-eqz v12, :cond_294

    iget-object v12, v4, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->merchant:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_294

    iget-object v12, v4, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->merchant:Ljava/lang/String;

    goto :goto_298

    :cond_294
    iget-object v12, v0, Lcom/khatapulse/app/CardDetailActivity;->card:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    iget-object v12, v12, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->cardName:Ljava/lang/String;

    .line 387
    :goto_298
    iget-boolean v14, v0, Lcom/khatapulse/app/CardDetailActivity;->selectMode:Z

    if-eqz v14, :cond_2b4

    .line 388
    if-eqz v5, :cond_2a1

    const-string v5, "\u2611  "

    goto :goto_2a3

    :cond_2a1
    const-string v5, "\u2610  "

    :goto_2a3
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 390
    :cond_2b4
    iget-object v5, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textPrimary:Ljava/lang/String;

    const/16 v14, 0xf

    const/4 v15, 0x1

    invoke-static {v0, v12, v14, v5, v15}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v5

    .line 391
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v12, v2, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 392
    iget-wide v8, v4, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->amount:D

    invoke-static {v8, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v8

    iget-object v9, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->negative:Ljava/lang/String;

    invoke-static {v0, v8, v14, v9, v15}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v8

    .line 393
    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 394
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 395
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 397
    iget-object v5, v4, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->reason:Ljava/lang/String;

    if-eqz v5, :cond_2ee

    iget-object v5, v4, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->reason:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2ec

    goto :goto_2ee

    :cond_2ec
    move v5, v2

    goto :goto_2ef

    :cond_2ee
    :goto_2ee
    move v5, v15

    .line 398
    :goto_2ef
    nop

    .line 400
    if-eqz v5, :cond_2f5

    const-string v8, "Reason Pending \u2014 Tap to Edit"

    goto :goto_30a

    :cond_2f5
    iget-object v8, v4, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->reason:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Reason: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 402
    :goto_30a
    if-eqz v5, :cond_30f

    iget-object v9, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->warning:Ljava/lang/String;

    goto :goto_311

    :cond_30f
    iget-object v9, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->positive:Ljava/lang/String;

    .line 398
    :goto_311
    const/16 v10, 0xd

    invoke-static {v0, v8, v10, v9, v5}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v5

    .line 404
    invoke-static {v0, v6}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-virtual {v5, v2, v8, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 405
    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 407
    iget-wide v8, v4, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->spentAt:J

    .line 409
    invoke-static {v8, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->formatDate(J)Ljava/lang/String;

    move-result-object v5

    iget-object v8, v4, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->source:Ljava/lang/String;

    iget-boolean v9, v0, Lcom/khatapulse/app/CardDetailActivity;->selectMode:Z

    if-eqz v9, :cond_330

    move-object/from16 v9, v20

    goto :goto_332

    :cond_330
    const-string v9, "  \u2022  Tap to Edit"

    :goto_332
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v10, " \u2022 "

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v8, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textMuted:Ljava/lang/String;

    .line 407
    const/16 v9, 0xb

    invoke-static {v0, v5, v9, v8, v2}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 412
    new-instance v5, Lcom/khatapulse/app/CardDetailActivity$10;

    invoke-direct {v5, v0, v4}, Lcom/khatapulse/app/CardDetailActivity$10;-><init>(Lcom/khatapulse/app/CardDetailActivity;Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;)V

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 424
    new-instance v5, Lcom/khatapulse/app/CardDetailActivity$11;

    invoke-direct {v5, v0, v4}, Lcom/khatapulse/app/CardDetailActivity$11;-><init>(Lcom/khatapulse/app/CardDetailActivity;Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;)V

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 433
    iget-object v4, v0, Lcom/khatapulse/app/CardDetailActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 434
    const/16 v8, 0xe

    const/16 v9, 0x8

    goto/16 :goto_221

    .line 435
    :cond_373
    return-void
.end method

.method private selectCycleForTimestamp(J)V
    .registers 7

    .line 622
    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x5

    if-ge v0, v1, :cond_1e

    .line 623
    iget-object v1, p0, Lcom/khatapulse/app/CardDetailActivity;->card:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    iget v1, v1, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->billDay:I

    invoke-static {v1, v0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getBillingCycle(II)Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;

    move-result-object v1

    .line 624
    iget-wide v2, v1, Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;->startMs:J

    cmp-long v2, p1, v2

    if-ltz v2, :cond_1b

    iget-wide v1, v1, Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;->endMs:J

    cmp-long v1, p1, v1

    if-gez v1, :cond_1b

    .line 625
    iput v0, p0, Lcom/khatapulse/app/CardDetailActivity;->selectedCycleOffset:I

    .line 626
    goto :goto_1e

    .line 622
    :cond_1b
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 629
    :cond_1e
    :goto_1e
    return-void
.end method

.method private showEditBillDayDialog()V
    .registers 10

    .line 438
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 439
    const/4 v0, 0x1

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 440
    const-string v1, "Bill Generation Day (1-28)"

    const/4 v2, 0x2

    invoke-static {p0, v1, v2}, Lcom/khatapulse/app/pulse/PulseUiUtils;->styledInput(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v1

    .line 441
    iget-object v2, p0, Lcom/khatapulse/app/CardDetailActivity;->card:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    iget v2, v2, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->billDay:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 442
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 444
    new-array v8, v0, [Landroid/app/AlertDialog;

    .line 445
    nop

    .line 451
    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v0

    iget-object v5, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    new-instance v7, Lcom/khatapulse/app/CardDetailActivity$12;

    invoke-direct {v7, p0, v1, v8}, Lcom/khatapulse/app/CardDetailActivity$12;-><init>(Lcom/khatapulse/app/CardDetailActivity;Landroid/widget/EditText;[Landroid/app/AlertDialog;)V

    .line 445
    const-string v1, "Update Bill Generation Day"

    const-string v2, "Har mahine kis taarik ko bill generate hota hai? (e.g. 21)"

    const-string v4, "Save"

    const/4 v6, 0x1

    move-object v0, p0

    invoke-static/range {v0 .. v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->showCardDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/app/AlertDialog;

    move-result-object v1

    const/4 v0, 0x0

    aput-object v1, v8, v0

    .line 467
    return-void
.end method

.method private showSpendFormDialog(Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;)V
    .registers 22

    .line 475
    move-object/from16 v0, p0

    move-object/from16 v9, p1

    invoke-static {v0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v8

    .line 476
    const/4 v1, 0x1

    const/4 v10, 0x0

    if-eqz v9, :cond_e

    move v6, v1

    goto :goto_f

    :cond_e
    move v6, v10

    .line 478
    :goto_f
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 479
    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 481
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v5

    .line 482
    if-eqz v6, :cond_22

    .line 483
    iget-wide v2, v9, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->spentAt:J

    invoke-virtual {v5, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 485
    :cond_22
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "dd MMM yyyy"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 487
    new-instance v3, Ljava/util/Date;

    .line 489
    invoke-virtual {v5}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v12

    invoke-direct {v3, v12, v13}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Date: "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "   (Tap to Change)"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v8, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    .line 487
    const/16 v7, 0xe

    invoke-static {v0, v3, v7, v4, v1}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    .line 491
    iget-object v4, v8, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primarySoftBg:Ljava/lang/String;

    iget-object v12, v8, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primarySoftStroke:Ljava/lang/String;

    const/16 v13, 0xa

    invoke-static {v0, v4, v12, v13}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 492
    invoke-static {v0, v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v4

    const/16 v12, 0xc

    invoke-static {v0, v12}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v14

    .line 493
    invoke-static {v0, v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-static {v0, v12}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v15

    .line 492
    invoke-virtual {v3, v4, v14, v7, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 494
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v14, -0x2

    invoke-direct {v4, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 496
    invoke-static {v0, v13}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 497
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 498
    new-instance v4, Lcom/khatapulse/app/CardDetailActivity$13;

    invoke-direct {v4, v0, v5, v3, v2}, Lcom/khatapulse/app/CardDetailActivity$13;-><init>(Lcom/khatapulse/app/CardDetailActivity;Ljava/util/Calendar;Landroid/widget/TextView;Ljava/text/SimpleDateFormat;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 519
    const-string v2, "Amount (\u20b9)"

    const/16 v4, 0x2002

    invoke-static {v0, v2, v4}, Lcom/khatapulse/app/pulse/PulseUiUtils;->styledInput(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v2

    .line 522
    if-eqz v6, :cond_a6

    .line 523
    iget-wide v14, v9, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->amount:D

    invoke-static {v14, v15}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 526
    :cond_a6
    const-string v7, "Card / Merchant Name"

    const/16 v14, 0x2001

    invoke-static {v0, v7, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->styledInput(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v7

    .line 529
    if-eqz v6, :cond_c7

    .line 530
    iget-object v14, v9, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->merchant:Ljava/lang/String;

    if-eqz v14, :cond_bf

    iget-object v14, v9, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->merchant:Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_bf

    .line 531
    iget-object v14, v9, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->merchant:Ljava/lang/String;

    goto :goto_c3

    :cond_bf
    iget-object v14, v0, Lcom/khatapulse/app/CardDetailActivity;->card:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    iget-object v14, v14, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->cardName:Ljava/lang/String;

    .line 530
    :goto_c3
    invoke-virtual {v7, v14}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_ce

    .line 533
    :cond_c7
    iget-object v14, v0, Lcom/khatapulse/app/CardDetailActivity;->card:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    iget-object v14, v14, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->cardName:Ljava/lang/String;

    invoke-virtual {v7, v14}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 536
    :goto_ce
    const-string v14, "Reason (e.g. Grocery, Petrol)"

    const/16 v15, 0x4001

    invoke-static {v0, v14, v15}, Lcom/khatapulse/app/pulse/PulseUiUtils;->styledInput(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v14

    .line 539
    if-eqz v6, :cond_e1

    iget-object v15, v9, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->reason:Ljava/lang/String;

    if-eqz v15, :cond_e1

    .line 540
    iget-object v15, v9, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->reason:Ljava/lang/String;

    invoke-virtual {v14, v15}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 543
    :cond_e1
    invoke-virtual {v11, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 544
    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 545
    invoke-virtual {v11, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 546
    invoke-virtual {v11, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 548
    const-string v3, "Shopping"

    const-string v15, "Bills"

    const-string v4, "Food"

    const-string v13, "Petrol"

    filled-new-array {v4, v13, v3, v15}, [Ljava/lang/String;

    move-result-object v3

    .line 549
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 550
    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 551
    const/4 v13, 0x6

    invoke-static {v0, v13}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v15

    invoke-virtual {v4, v10, v10, v10, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 552
    move v15, v10

    :goto_10a
    move/from16 v17, v10

    const/4 v10, 0x4

    if-ge v15, v10, :cond_169

    aget-object v10, v3, v15

    .line 553
    iget-object v13, v8, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    invoke-static {v0, v10, v12, v13, v1}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v13

    .line 554
    iget-object v12, v8, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primarySoftBg:Ljava/lang/String;

    iget-object v1, v8, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primarySoftStroke:Ljava/lang/String;

    move-object/from16 v19, v2

    const/16 v2, 0x10

    invoke-static {v0, v12, v1, v2}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 555
    const/16 v1, 0xa

    invoke-static {v0, v1}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v2

    move-object/from16 v16, v3

    const/4 v12, 0x6

    invoke-static {v0, v12}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v3

    .line 556
    move-object/from16 v18, v5

    invoke-static {v0, v1}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v5

    invoke-static {v0, v12}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v1

    .line 555
    invoke-virtual {v13, v2, v3, v5, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 557
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 559
    invoke-static {v0, v12}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 560
    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 561
    new-instance v1, Lcom/khatapulse/app/CardDetailActivity$14;

    invoke-direct {v1, v0, v14, v10}, Lcom/khatapulse/app/CardDetailActivity$14;-><init>(Lcom/khatapulse/app/CardDetailActivity;Landroid/widget/EditText;Ljava/lang/String;)V

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 567
    invoke-virtual {v4, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 552
    add-int/lit8 v15, v15, 0x1

    move v13, v12

    move-object/from16 v3, v16

    move/from16 v10, v17

    move-object/from16 v5, v18

    move-object/from16 v2, v19

    const/4 v1, 0x1

    const/16 v12, 0xc

    goto :goto_10a

    .line 569
    :cond_169
    move-object/from16 v19, v2

    move-object/from16 v18, v5

    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 571
    const/4 v1, 0x1

    new-array v1, v1, [Landroid/app/AlertDialog;

    .line 572
    nop

    .line 574
    if-eqz v6, :cond_179

    const-string v2, "Edit Card Spend"

    goto :goto_17b

    :cond_179
    const-string v2, "Add Manual Spend"

    :goto_17b
    move-object v10, v2

    .line 575
    iget-object v2, v0, Lcom/khatapulse/app/CardDetailActivity;->card:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    iget-object v2, v2, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->cardName:Ljava/lang/String;

    if-eqz v6, :cond_18e

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u2022 Fingerprint/PIN verify hoga"

    goto :goto_1a7

    :cond_18e
    iget-object v3, v0, Lcom/khatapulse/app/CardDetailActivity;->card:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    iget-object v3, v3, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->last4:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " (XX"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    :goto_1a7
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v12, v2

    .line 577
    if-eqz v6, :cond_1b5

    const-string v2, "Verify & Save"

    goto :goto_1b7

    :cond_1b5
    const-string v2, "Save Spend"

    :goto_1b7
    move-object v13, v2

    iget-object v15, v8, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    new-instance v0, Lcom/khatapulse/app/CardDetailActivity$15;

    move-object v3, v7

    move-object v4, v14

    move-object/from16 v5, v18

    move-object/from16 v2, v19

    move-object v7, v1

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v9}, Lcom/khatapulse/app/CardDetailActivity$15;-><init>(Lcom/khatapulse/app/CardDetailActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Ljava/util/Calendar;Z[Landroid/app/AlertDialog;Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;)V

    .line 572
    move-object v8, v7

    const/4 v6, 0x1

    move-object v7, v0

    move-object v1, v10

    move-object v3, v11

    move-object v2, v12

    move-object v4, v13

    move-object v5, v15

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->showCardDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/app/AlertDialog;

    move-result-object v1

    aput-object v1, v8, v17

    .line 619
    return-void
.end method

.method private syncSmsNow()V
    .registers 3

    .line 184
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/khatapulse/app/CardDetailActivity$3;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/CardDetailActivity$3;-><init>(Lcom/khatapulse/app/CardDetailActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 198
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 199
    return-void
.end method

.method private updateBottomBar()V
    .registers 7

    .line 202
    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v0

    .line 203
    iget-boolean v1, p0, Lcom/khatapulse/app/CardDetailActivity;->selectMode:Z

    const/4 v2, -0x1

    const/16 v3, 0x18

    if-eqz v1, :cond_73

    .line 204
    iget-object v1, p0, Lcom/khatapulse/app/CardDetailActivity;->btnManual:Landroid/widget/TextView;

    const-string v4, "Cancel Select"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 205
    iget-object v1, p0, Lcom/khatapulse/app/CardDetailActivity;->btnManual:Landroid/widget/TextView;

    iget-object v4, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->inputBg:Ljava/lang/String;

    iget-object v5, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardStroke:Ljava/lang/String;

    invoke-static {p0, v4, v5, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 206
    iget-object v1, p0, Lcom/khatapulse/app/CardDetailActivity;->btnManual:Landroid/widget/TextView;

    iget-object v0, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textPrimary:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 207
    iget-object v0, p0, Lcom/khatapulse/app/CardDetailActivity;->btnManual:Landroid/widget/TextView;

    new-instance v1, Lcom/khatapulse/app/CardDetailActivity$4;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/CardDetailActivity$4;-><init>(Lcom/khatapulse/app/CardDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 216
    iget-object v0, p0, Lcom/khatapulse/app/CardDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/khatapulse/app/CardDetailActivity;->selectedIds:Ljava/util/Set;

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

    .line 217
    iget-object v0, p0, Lcom/khatapulse/app/CardDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    const-string v1, "#dc2626"

    invoke-static {p0, v1, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedBg(Landroid/app/Activity;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 218
    iget-object v0, p0, Lcom/khatapulse/app/CardDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 219
    iget-object v0, p0, Lcom/khatapulse/app/CardDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    new-instance v1, Lcom/khatapulse/app/CardDetailActivity$5;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/CardDetailActivity$5;-><init>(Lcom/khatapulse/app/CardDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_bd

    .line 240
    :cond_73
    iget-object v1, p0, Lcom/khatapulse/app/CardDetailActivity;->btnManual:Landroid/widget/TextView;

    const-string v4, "+ Manual Spend"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 241
    iget-object v1, p0, Lcom/khatapulse/app/CardDetailActivity;->btnManual:Landroid/widget/TextView;

    iget-object v4, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    invoke-static {p0, v4, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedBg(Landroid/app/Activity;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 242
    iget-object v1, p0, Lcom/khatapulse/app/CardDetailActivity;->btnManual:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 243
    iget-object v1, p0, Lcom/khatapulse/app/CardDetailActivity;->btnManual:Landroid/widget/TextView;

    new-instance v2, Lcom/khatapulse/app/CardDetailActivity$6;

    invoke-direct {v2, p0}, Lcom/khatapulse/app/CardDetailActivity$6;-><init>(Lcom/khatapulse/app/CardDetailActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 250
    iget-object v1, p0, Lcom/khatapulse/app/CardDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    const-string v2, "Delete Card"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 251
    iget-object v1, p0, Lcom/khatapulse/app/CardDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    iget-object v2, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardBg:Ljava/lang/String;

    iget-object v4, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->negative:Ljava/lang/String;

    invoke-static {p0, v2, v4, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 252
    iget-object v1, p0, Lcom/khatapulse/app/CardDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    iget-object v0, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->negative:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 253
    iget-object v0, p0, Lcom/khatapulse/app/CardDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    new-instance v1, Lcom/khatapulse/app/CardDetailActivity$7;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/CardDetailActivity$7;-><init>(Lcom/khatapulse/app/CardDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 267
    :goto_bd
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 18

    .line 62
    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 63
    invoke-static {v0}, Lcom/khatapulse/app/pulse/PulseTheme;->applyWindowColors(Landroid/app/Activity;)V

    .line 64
    invoke-static {v0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v1

    .line 66
    invoke-static {v0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getInstance(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseDatabase;

    move-result-object v2

    iput-object v2, v0, Lcom/khatapulse/app/CardDetailActivity;->db:Lcom/khatapulse/app/pulse/PulseDatabase;

    .line 67
    invoke-virtual {v0}, Lcom/khatapulse/app/CardDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "extra_card_id"

    const-wide/16 v4, -0x1

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, v0, Lcom/khatapulse/app/CardDetailActivity;->cardId:J

    .line 68
    iget-object v2, v0, Lcom/khatapulse/app/CardDetailActivity;->db:Lcom/khatapulse/app/pulse/PulseDatabase;

    iget-wide v3, v0, Lcom/khatapulse/app/CardDetailActivity;->cardId:J

    invoke-virtual {v2, v3, v4}, Lcom/khatapulse/app/pulse/PulseDatabase;->getCreditCardById(J)Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    move-result-object v2

    iput-object v2, v0, Lcom/khatapulse/app/CardDetailActivity;->card:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    .line 69
    iget-object v2, v0, Lcom/khatapulse/app/CardDetailActivity;->card:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    if-nez v2, :cond_32

    .line 70
    invoke-virtual {v0}, Lcom/khatapulse/app/CardDetailActivity;->finish()V

    .line 71
    return-void

    .line 74
    :cond_32
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 75
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 76
    iget-object v4, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->pageBg:Ljava/lang/String;

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 78
    iget-object v4, v0, Lcom/khatapulse/app/CardDetailActivity;->card:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    iget-object v4, v4, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->cardName:Ljava/lang/String;

    iget-object v5, v0, Lcom/khatapulse/app/CardDetailActivity;->card:Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    iget-object v5, v5, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->last4:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " (XX"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/khatapulse/app/CardDetailActivity$1;

    invoke-direct {v5, v0}, Lcom/khatapulse/app/CardDetailActivity$1;-><init>(Lcom/khatapulse/app/CardDetailActivity;)V

    const-string v6, "Sync SMS"

    invoke-static {v0, v4, v6, v5}, Lcom/khatapulse/app/pulse/PulseUiUtils;->buildHeader(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 88
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 91
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 92
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 93
    iget-object v6, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->heroBg:Ljava/lang/String;

    const/16 v7, 0x10

    invoke-static {v0, v6, v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedBg(Landroid/app/Activity;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 94
    invoke-static {v0, v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v6

    const/16 v8, 0xe

    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v9

    .line 95
    invoke-static {v0, v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v10

    .line 94
    invoke-virtual {v5, v6, v9, v7, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 96
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v9, -0x2

    invoke-direct {v6, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 98
    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v10

    const/4 v11, 0x4

    invoke-static {v0, v11}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v11

    .line 99
    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v12

    const/16 v13, 0x8

    invoke-static {v0, v13}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v14

    .line 98
    invoke-virtual {v6, v10, v11, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 100
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 102
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 103
    const/4 v10, 0x0

    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 105
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 106
    invoke-virtual {v11, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 107
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v12, v10, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    const-string v12, "CYCLE BILL TOTAL"

    const/16 v15, 0xa

    const-string v7, "#94a3b8"

    invoke-static {v0, v12, v15, v7, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 109
    const-string v12, "\u20b90"

    const-string v8, "#fb7185"

    const/16 v13, 0x18

    invoke-static {v0, v12, v13, v8, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v0, Lcom/khatapulse/app/CardDetailActivity;->tvCycleTotal:Landroid/widget/TextView;

    .line 110
    iget-object v8, v0, Lcom/khatapulse/app/CardDetailActivity;->tvCycleTotal:Landroid/widget/TextView;

    invoke-virtual {v11, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 112
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 113
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 114
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v10, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v12}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    const-string v9, "PENDING REASONS"

    invoke-static {v0, v9, v15, v7, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 116
    const-string v7, "0"

    const-string v9, "#fbbf24"

    invoke-static {v0, v7, v13, v9, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/khatapulse/app/CardDetailActivity;->tvPendingCount:Landroid/widget/TextView;

    .line 117
    iget-object v7, v0, Lcom/khatapulse/app/CardDetailActivity;->tvPendingCount:Landroid/widget/TextView;

    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 119
    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 120
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 121
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 123
    const/16 v6, 0xc

    const-string v7, "#93c5fd"

    const-string v8, ""

    invoke-static {v0, v8, v6, v7, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lcom/khatapulse/app/CardDetailActivity;->tvBillDayInfo:Landroid/widget/TextView;

    .line 124
    iget-object v6, v0, Lcom/khatapulse/app/CardDetailActivity;->tvBillDayInfo:Landroid/widget/TextView;

    const/16 v7, 0x8

    invoke-static {v0, v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-virtual {v6, v10, v8, v10, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 125
    iget-object v6, v0, Lcom/khatapulse/app/CardDetailActivity;->tvBillDayInfo:Landroid/widget/TextView;

    new-instance v7, Lcom/khatapulse/app/CardDetailActivity$2;

    invoke-direct {v7, v0}, Lcom/khatapulse/app/CardDetailActivity$2;-><init>(Lcom/khatapulse/app/CardDetailActivity;)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 131
    iget-object v6, v0, Lcom/khatapulse/app/CardDetailActivity;->tvBillDayInfo:Landroid/widget/TextView;

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 132
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 135
    new-instance v5, Landroid/widget/HorizontalScrollView;

    invoke-direct {v5, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 136
    invoke-virtual {v5, v10}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 137
    const/16 v6, 0xe

    invoke-static {v0, v6}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-static {v0, v6}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v8

    const/16 v6, 0x8

    invoke-static {v0, v6}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-virtual {v5, v7, v10, v8, v6}, Landroid/widget/HorizontalScrollView;->setPadding(IIII)V

    .line 138
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/khatapulse/app/CardDetailActivity;->cycleTabsRow:Landroid/widget/LinearLayout;

    .line 139
    iget-object v6, v0, Lcom/khatapulse/app/CardDetailActivity;->cycleTabsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 140
    iget-object v6, v0, Lcom/khatapulse/app/CardDetailActivity;->cycleTabsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v6}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 141
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 143
    new-instance v5, Landroid/widget/ScrollView;

    invoke-direct {v5, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 144
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v10, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v6}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/khatapulse/app/CardDetailActivity;->listContainer:Landroid/widget/LinearLayout;

    .line 147
    iget-object v6, v0, Lcom/khatapulse/app/CardDetailActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 148
    iget-object v6, v0, Lcom/khatapulse/app/CardDetailActivity;->listContainer:Landroid/widget/LinearLayout;

    const/16 v7, 0xe

    invoke-static {v0, v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v8

    .line 149
    invoke-static {v0, v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v9

    invoke-static {v0, v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v11

    .line 148
    invoke-virtual {v6, v8, v10, v9, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 150
    iget-object v6, v0, Lcom/khatapulse/app/CardDetailActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 151
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 154
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/khatapulse/app/CardDetailActivity;->bottomBar:Landroid/widget/LinearLayout;

    .line 155
    iget-object v5, v0, Lcom/khatapulse/app/CardDetailActivity;->bottomBar:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 156
    iget-object v5, v0, Lcom/khatapulse/app/CardDetailActivity;->bottomBar:Landroid/widget/LinearLayout;

    iget-object v6, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardBg:Ljava/lang/String;

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 157
    iget-object v5, v0, Lcom/khatapulse/app/CardDetailActivity;->bottomBar:Landroid/widget/LinearLayout;

    const/16 v6, 0xe

    invoke-static {v0, v6}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-static {v0, v15}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v8

    .line 158
    invoke-static {v0, v6}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v9

    invoke-static {v0, v15}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v11

    .line 157
    invoke-virtual {v5, v7, v8, v9, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 160
    const-string v5, "+ Manual Spend"

    const-string v7, "#ffffff"

    invoke-static {v0, v5, v6, v7, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/khatapulse/app/CardDetailActivity;->btnManual:Landroid/widget/TextView;

    .line 161
    iget-object v5, v0, Lcom/khatapulse/app/CardDetailActivity;->btnManual:Landroid/widget/TextView;

    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 162
    iget-object v5, v0, Lcom/khatapulse/app/CardDetailActivity;->btnManual:Landroid/widget/TextView;

    iget-object v1, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    invoke-static {v0, v1, v13}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedBg(Landroid/app/Activity;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 163
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x30

    invoke-static {v0, v5}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-direct {v1, v10, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 164
    const/4 v7, 0x6

    invoke-static {v0, v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v8

    iput v8, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 165
    iget-object v8, v0, Lcom/khatapulse/app/CardDetailActivity;->btnManual:Landroid/widget/TextView;

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    const-string v1, "Delete Card"

    const-string v8, "#dc2626"

    const/16 v9, 0xe

    invoke-static {v0, v1, v9, v8, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/khatapulse/app/CardDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    .line 168
    iget-object v1, v0, Lcom/khatapulse/app/CardDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 169
    iget-object v1, v0, Lcom/khatapulse/app/CardDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    const-string v3, "#fef2f2"

    const-string v6, "#fecaca"

    invoke-static {v0, v3, v6, v13}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 170
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v5}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-direct {v1, v10, v3, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 171
    invoke-static {v0, v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 172
    iget-object v3, v0, Lcom/khatapulse/app/CardDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    iget-object v1, v0, Lcom/khatapulse/app/CardDetailActivity;->bottomBar:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/khatapulse/app/CardDetailActivity;->btnManual:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 175
    iget-object v1, v0, Lcom/khatapulse/app/CardDetailActivity;->bottomBar:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/khatapulse/app/CardDetailActivity;->btnDeleteAction:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 176
    iget-object v1, v0, Lcom/khatapulse/app/CardDetailActivity;->bottomBar:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 178
    invoke-virtual {v0, v2}, Lcom/khatapulse/app/CardDetailActivity;->setContentView(Landroid/view/View;)V

    .line 179
    iget-object v1, v0, Lcom/khatapulse/app/CardDetailActivity;->bottomBar:Landroid/widget/LinearLayout;

    invoke-static {v0, v4, v1}, Lcom/khatapulse/app/ui/UiInsetsHelper;->applyEdgeToEdgeInsets(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;)V

    .line 180
    invoke-direct {v0}, Lcom/khatapulse/app/CardDetailActivity;->refreshUi()V

    .line 181
    return-void
.end method
