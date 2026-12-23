.class public Lcom/khatapulse/app/CreditCardActivity;
.super Landroid/app/Activity;
.source "CreditCardActivity.java"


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

.field private tvAllCyclesTotal:Landroid/widget/TextView;

.field private tvPendingCount:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgetdb(Lcom/khatapulse/app/CreditCardActivity;)Lcom/khatapulse/app/pulse/PulseDatabase;
    .registers 1

    iget-object p0, p0, Lcom/khatapulse/app/CreditCardActivity;->db:Lcom/khatapulse/app/pulse/PulseDatabase;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetselectMode(Lcom/khatapulse/app/CreditCardActivity;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/khatapulse/app/CreditCardActivity;->selectMode:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetselectedIds(Lcom/khatapulse/app/CreditCardActivity;)Ljava/util/Set;
    .registers 1

    iget-object p0, p0, Lcom/khatapulse/app/CreditCardActivity;->selectedIds:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputselectMode(Lcom/khatapulse/app/CreditCardActivity;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/khatapulse/app/CreditCardActivity;->selectMode:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshUi(Lcom/khatapulse/app/CreditCardActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/khatapulse/app/CreditCardActivity;->refreshUi()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowAddCardDialog(Lcom/khatapulse/app/CreditCardActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/khatapulse/app/CreditCardActivity;->showAddCardDialog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msyncSmsNow(Lcom/khatapulse/app/CreditCardActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/khatapulse/app/CreditCardActivity;->syncSmsNow()V

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 34
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 41
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/khatapulse/app/CreditCardActivity;->selectMode:Z

    .line 42
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/khatapulse/app/CreditCardActivity;->selectedIds:Ljava/util/Set;

    return-void
.end method

.method private refreshUi()V
    .registers 17

    .line 154
    move-object/from16 v0, p0

    invoke-static {v0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v1

    .line 155
    iget-object v2, v0, Lcom/khatapulse/app/CreditCardActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 156
    iget-object v2, v0, Lcom/khatapulse/app/CreditCardActivity;->db:Lcom/khatapulse/app/pulse/PulseDatabase;

    invoke-virtual {v2}, Lcom/khatapulse/app/pulse/PulseDatabase;->getAllCreditCards()Ljava/util/List;

    move-result-object v2

    .line 158
    nop

    .line 159
    nop

    .line 160
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    move v7, v6

    :goto_1b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    .line 161
    iget-wide v9, v8, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->cycleTotal:D

    add-double/2addr v4, v9

    .line 162
    iget v8, v8, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->pendingReasonCount:I

    add-int/2addr v7, v8

    .line 163
    goto :goto_1b

    .line 164
    :cond_2e
    iget-object v3, v0, Lcom/khatapulse/app/CreditCardActivity;->tvAllCyclesTotal:Landroid/widget/TextView;

    invoke-static {v4, v5}, Lcom/khatapulse/app/pulse/PulseUiUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 165
    iget-object v3, v0, Lcom/khatapulse/app/CreditCardActivity;->tvPendingCount:Landroid/widget/TextView;

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 167
    iget-boolean v3, v0, Lcom/khatapulse/app/CreditCardActivity;->selectMode:Z

    const/16 v4, 0x8

    const/16 v5, 0x18

    if-eqz v3, :cond_91

    .line 168
    iget-object v3, v0, Lcom/khatapulse/app/CreditCardActivity;->btnBottomCancel:Landroid/widget/TextView;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 169
    iget-object v3, v0, Lcom/khatapulse/app/CreditCardActivity;->btnBottomCancel:Landroid/widget/TextView;

    new-instance v7, Lcom/khatapulse/app/CreditCardActivity$3;

    invoke-direct {v7, v0}, Lcom/khatapulse/app/CreditCardActivity$3;-><init>(Lcom/khatapulse/app/CreditCardActivity;)V

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 177
    iget-object v3, v0, Lcom/khatapulse/app/CreditCardActivity;->btnBottomAction:Landroid/widget/TextView;

    iget-object v7, v0, Lcom/khatapulse/app/CreditCardActivity;->selectedIds:Ljava/util/Set;

    invoke-interface {v7}, Ljava/util/Set;->size()I

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Delete Cards ("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ")"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 178
    iget-object v3, v0, Lcom/khatapulse/app/CreditCardActivity;->btnBottomAction:Landroid/widget/TextView;

    const-string v7, "#dc2626"

    invoke-static {v0, v7, v5}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedBg(Landroid/app/Activity;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 179
    iget-object v3, v0, Lcom/khatapulse/app/CreditCardActivity;->btnBottomAction:Landroid/widget/TextView;

    new-instance v7, Lcom/khatapulse/app/CreditCardActivity$4;

    invoke-direct {v7, v0, v2}, Lcom/khatapulse/app/CreditCardActivity$4;-><init>(Lcom/khatapulse/app/CreditCardActivity;Ljava/util/List;)V

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_b2

    .line 202
    :cond_91
    iget-object v3, v0, Lcom/khatapulse/app/CreditCardActivity;->btnBottomCancel:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 203
    iget-object v3, v0, Lcom/khatapulse/app/CreditCardActivity;->btnBottomAction:Landroid/widget/TextView;

    const-string v7, "+ Add Credit Card"

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 204
    iget-object v3, v0, Lcom/khatapulse/app/CreditCardActivity;->btnBottomAction:Landroid/widget/TextView;

    iget-object v7, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    invoke-static {v0, v7, v5}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedBg(Landroid/app/Activity;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 205
    iget-object v3, v0, Lcom/khatapulse/app/CreditCardActivity;->btnBottomAction:Landroid/widget/TextView;

    new-instance v7, Lcom/khatapulse/app/CreditCardActivity$5;

    invoke-direct {v7, v0}, Lcom/khatapulse/app/CreditCardActivity$5;-><init>(Lcom/khatapulse/app/CreditCardActivity;)V

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 213
    :goto_b2
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 214
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 215
    const/16 v7, 0x10

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 216
    const/4 v8, 0x4

    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-static {v0, v4}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v4

    invoke-virtual {v3, v8, v6, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 218
    const/16 v4, 0xb

    iget-object v8, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textMuted:Ljava/lang/String;

    const-string v9, "MY CREDIT CARDS (TAP TO OPEN)"

    const/4 v10, 0x1

    invoke-static {v0, v9, v4, v8, v10}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    .line 219
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v8, v6, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 220
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 222
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    const/16 v8, 0xc

    const/16 v12, 0xe

    if-nez v4, :cond_127

    .line 223
    iget-boolean v4, v0, Lcom/khatapulse/app/CreditCardActivity;->selectMode:Z

    if-eqz v4, :cond_f5

    const-string v4, "Done"

    goto :goto_f7

    :cond_f5
    const-string v4, "Select"

    :goto_f7
    iget-object v13, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    invoke-static {v0, v4, v8, v13, v10}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    .line 224
    iget-object v13, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primarySoftBg:Ljava/lang/String;

    iget-object v14, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primarySoftStroke:Ljava/lang/String;

    invoke-static {v0, v13, v14, v12}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 225
    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v13

    const/4 v14, 0x6

    invoke-static {v0, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v15

    .line 226
    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v11

    invoke-static {v0, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v14

    .line 225
    invoke-virtual {v4, v13, v15, v11, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 227
    new-instance v11, Lcom/khatapulse/app/CreditCardActivity$6;

    invoke-direct {v11, v0}, Lcom/khatapulse/app/CreditCardActivity$6;-><init>(Lcom/khatapulse/app/CreditCardActivity;)V

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 235
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 237
    :cond_127
    iget-object v4, v0, Lcom/khatapulse/app/CreditCardActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 239
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const/16 v4, 0xa

    if-eqz v3, :cond_155

    .line 240
    const-string v2, "Abhi koi Credit Card add nahi hai.\nNeeche \'+ Add Credit Card\' dabakar Card Name, Last 4 Digits aur Bill Generation Day (jaise 21) dalein."

    iget-object v1, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textMuted:Ljava/lang/String;

    invoke-static {v0, v2, v12, v1, v6}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 243
    invoke-static {v0, v4}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v2

    invoke-static {v0, v5}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v3

    .line 244
    invoke-static {v0, v4}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v4

    invoke-static {v0, v5}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v5

    .line 243
    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 245
    iget-object v2, v0, Lcom/khatapulse/app/CreditCardActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 246
    return-void

    .line 249
    :cond_155
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_159
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_293

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;

    .line 250
    iget v5, v3, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->billDay:I

    invoke-static {v5, v6}, Lcom/khatapulse/app/pulse/PulseDatabase;->getBillingCycle(II)Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;

    move-result-object v5

    .line 251
    iget-object v11, v0, Lcom/khatapulse/app/CreditCardActivity;->selectedIds:Ljava/util/Set;

    iget-wide v13, v3, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->id:J

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-interface {v11, v13}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    .line 253
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 254
    invoke-virtual {v13, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 255
    nop

    .line 257
    if-eqz v11, :cond_185

    iget-object v14, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primarySoftBg:Ljava/lang/String;

    goto :goto_187

    :cond_185
    iget-object v14, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardBg:Ljava/lang/String;

    .line 258
    :goto_187
    if-eqz v11, :cond_18c

    iget-object v15, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    goto :goto_18e

    :cond_18c
    iget-object v15, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardStroke:Ljava/lang/String;

    .line 255
    :goto_18e
    invoke-static {v0, v14, v15, v12}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 260
    invoke-static {v0, v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v14

    invoke-static {v0, v12}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v15

    .line 261
    invoke-static {v0, v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-static {v0, v12}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v7

    .line 260
    invoke-virtual {v13, v14, v15, v8, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 262
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 264
    invoke-static {v0, v4}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 265
    invoke-virtual {v13, v7}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 267
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 268
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 269
    iget-boolean v8, v0, Lcom/khatapulse/app/CreditCardActivity;->selectMode:Z

    if-eqz v8, :cond_1cb

    if-eqz v11, :cond_1c8

    const-string v8, "\u2611  "

    goto :goto_1cd

    :cond_1c8
    const-string v8, "\u2610  "

    goto :goto_1cd

    :cond_1cb
    const-string v8, ""

    :goto_1cd
    iget-object v11, v3, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->cardName:Ljava/lang/String;

    iget-object v14, v3, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->last4:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v11, "  \u2022  XX"

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 270
    iget-object v11, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textPrimary:Ljava/lang/String;

    const/16 v14, 0x10

    invoke-static {v0, v8, v14, v11, v10}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v8

    .line 271
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v11, v6, v9, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 272
    iget-wide v14, v3, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->cycleTotal:D

    invoke-static {v14, v15}, Lcom/khatapulse/app/pulse/PulseUiUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v11

    const/16 v14, 0x11

    iget-object v15, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->negative:Ljava/lang/String;

    invoke-static {v0, v11, v14, v15, v10}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v11

    .line 273
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 274
    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 275
    invoke-virtual {v13, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 277
    iget-object v5, v5, Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;->label:Ljava/lang/String;

    iget v7, v3, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->billDay:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Cycle: "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, " (Bill Day: "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "th)"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 278
    iget v7, v3, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->pendingReasonCount:I

    if-lez v7, :cond_25f

    .line 279
    iget v7, v3, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->pendingReasonCount:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "  \u2022  "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " reason pending"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 281
    :cond_25f
    nop

    .line 283
    iget v7, v3, Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;->pendingReasonCount:I

    if-lez v7, :cond_267

    iget-object v7, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->warning:Ljava/lang/String;

    goto :goto_269

    :cond_267
    iget-object v7, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textMuted:Ljava/lang/String;

    .line 281
    :goto_269
    const/16 v8, 0xc

    invoke-static {v0, v5, v8, v7, v6}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v5

    .line 285
    const/4 v7, 0x5

    invoke-static {v0, v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-virtual {v5, v6, v7, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 286
    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 288
    new-instance v5, Lcom/khatapulse/app/CreditCardActivity$7;

    invoke-direct {v5, v0, v3}, Lcom/khatapulse/app/CreditCardActivity$7;-><init>(Lcom/khatapulse/app/CreditCardActivity;Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;)V

    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 302
    new-instance v5, Lcom/khatapulse/app/CreditCardActivity$8;

    invoke-direct {v5, v0, v3}, Lcom/khatapulse/app/CreditCardActivity$8;-><init>(Lcom/khatapulse/app/CreditCardActivity;Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;)V

    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 311
    iget-object v3, v0, Lcom/khatapulse/app/CreditCardActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 312
    const/16 v7, 0x10

    goto/16 :goto_159

    .line 313
    :cond_293
    return-void
.end method

.method private showAddCardDialog()V
    .registers 11

    .line 316
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 317
    const/4 v0, 0x1

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 319
    const-string v1, "Card Name (e.g. Kotak League)"

    const/16 v2, 0x2001

    invoke-static {p0, v1, v2}, Lcom/khatapulse/app/pulse/PulseUiUtils;->styledInput(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v6

    .line 322
    const-string v1, "Last 4 Digits (e.g. 4321)"

    const/4 v2, 0x2

    invoke-static {p0, v1, v2}, Lcom/khatapulse/app/pulse/PulseUiUtils;->styledInput(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v7

    .line 325
    const-string v1, "Bill Generation Day (1-28, e.g. 21)"

    invoke-static {p0, v1, v2}, Lcom/khatapulse/app/pulse/PulseUiUtils;->styledInput(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v8

    .line 329
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 330
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 331
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 333
    new-array v9, v0, [Landroid/app/AlertDialog;

    .line 334
    nop

    .line 340
    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v0

    iget-object v0, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    new-instance v4, Lcom/khatapulse/app/CreditCardActivity$9;

    move-object v5, p0

    invoke-direct/range {v4 .. v9}, Lcom/khatapulse/app/CreditCardActivity$9;-><init>(Lcom/khatapulse/app/CreditCardActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;[Landroid/app/AlertDialog;)V

    .line 334
    const-string v1, "Add Credit Card"

    const-string v2, "Bill generation date ke hisaab se har mahine ka cycle alag track hoga."

    move-object v7, v4

    const-string v4, "Save Card"

    const/4 v6, 0x1

    move-object v5, v0

    move-object v0, p0

    invoke-static/range {v0 .. v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->showCardDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/app/AlertDialog;

    move-result-object v1

    const/4 v0, 0x0

    aput-object v1, v9, v0

    .line 362
    return-void
.end method

.method private syncSmsNow()V
    .registers 3

    .line 136
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/khatapulse/app/CreditCardActivity$2;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/CreditCardActivity$2;-><init>(Lcom/khatapulse/app/CreditCardActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 150
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 151
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 18

    .line 46
    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 47
    invoke-static {v0}, Lcom/khatapulse/app/pulse/PulseTheme;->applyWindowColors(Landroid/app/Activity;)V

    .line 48
    invoke-static {v0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v1

    .line 49
    invoke-static {v0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getInstance(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseDatabase;

    move-result-object v2

    iput-object v2, v0, Lcom/khatapulse/app/CreditCardActivity;->db:Lcom/khatapulse/app/pulse/PulseDatabase;

    .line 51
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 52
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 53
    iget-object v4, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->pageBg:Ljava/lang/String;

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 55
    new-instance v4, Lcom/khatapulse/app/CreditCardActivity$1;

    invoke-direct {v4, v0}, Lcom/khatapulse/app/CreditCardActivity$1;-><init>(Lcom/khatapulse/app/CreditCardActivity;)V

    const-string v5, "Credit Cards"

    const-string v6, "Sync SMS"

    invoke-static {v0, v5, v6, v4}, Lcom/khatapulse/app/pulse/PulseUiUtils;->buildHeader(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 61
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 63
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 64
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 65
    iget-object v7, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->heroBg:Ljava/lang/String;

    const/16 v8, 0x10

    invoke-static {v0, v7, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedBg(Landroid/app/Activity;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 66
    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v7

    const/16 v9, 0xe

    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v10

    .line 67
    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v11

    .line 66
    invoke-virtual {v5, v7, v10, v8, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 68
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/4 v10, -0x2

    invoke-direct {v7, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 70
    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v11

    const/4 v12, 0x4

    invoke-static {v0, v12}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v12

    .line 71
    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v13

    const/16 v14, 0xa

    invoke-static {v0, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v15

    .line 70
    invoke-virtual {v7, v11, v12, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 72
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 74
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 75
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 76
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v11, v6, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 77
    const-string v11, "CURRENT CYCLES TOTAL"

    const-string v13, "#94a3b8"

    invoke-static {v0, v11, v14, v13, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v11

    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 78
    const-string v11, "#fb7185"

    const-string v15, "\u20b90"

    const/16 v9, 0x16

    invoke-static {v0, v15, v9, v11, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v11

    iput-object v11, v0, Lcom/khatapulse/app/CreditCardActivity;->tvAllCyclesTotal:Landroid/widget/TextView;

    .line 79
    iget-object v11, v0, Lcom/khatapulse/app/CreditCardActivity;->tvAllCyclesTotal:Landroid/widget/TextView;

    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 81
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 82
    invoke-virtual {v11, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 83
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v6, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v15}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 84
    const-string v10, "PENDING REASONS"

    invoke-static {v0, v10, v14, v13, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 85
    const-string v10, "0"

    const-string v13, "#fbbf24"

    invoke-static {v0, v10, v9, v13, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lcom/khatapulse/app/CreditCardActivity;->tvPendingCount:Landroid/widget/TextView;

    .line 86
    iget-object v9, v0, Lcom/khatapulse/app/CreditCardActivity;->tvPendingCount:Landroid/widget/TextView;

    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 88
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 89
    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 90
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 92
    new-instance v5, Landroid/widget/ScrollView;

    invoke-direct {v5, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 93
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v8, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v7}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v7, v0, Lcom/khatapulse/app/CreditCardActivity;->listContainer:Landroid/widget/LinearLayout;

    .line 96
    iget-object v7, v0, Lcom/khatapulse/app/CreditCardActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 97
    iget-object v7, v0, Lcom/khatapulse/app/CreditCardActivity;->listContainer:Landroid/widget/LinearLayout;

    const/16 v8, 0xe

    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v9

    .line 98
    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v11

    .line 97
    invoke-virtual {v7, v9, v6, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 99
    iget-object v7, v0, Lcom/khatapulse/app/CreditCardActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 100
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 102
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 103
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 104
    iget-object v7, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardBg:Ljava/lang/String;

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 105
    const/16 v8, 0xe

    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-static {v0, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v9

    .line 106
    invoke-static {v0, v8}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-static {v0, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v11

    .line 105
    invoke-virtual {v5, v7, v9, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 108
    const-string v7, "Cancel"

    iget-object v9, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textPrimary:Ljava/lang/String;

    invoke-static {v0, v7, v8, v9, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/khatapulse/app/CreditCardActivity;->btnBottomCancel:Landroid/widget/TextView;

    .line 109
    iget-object v7, v0, Lcom/khatapulse/app/CreditCardActivity;->btnBottomCancel:Landroid/widget/TextView;

    const/16 v8, 0x11

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 110
    iget-object v7, v0, Lcom/khatapulse/app/CreditCardActivity;->btnBottomCancel:Landroid/widget/TextView;

    iget-object v9, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->inputBg:Ljava/lang/String;

    iget-object v10, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardStroke:Ljava/lang/String;

    const/16 v11, 0x18

    invoke-static {v0, v9, v10, v11}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 111
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x30

    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-direct {v7, v6, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 112
    const/4 v10, 0x6

    invoke-static {v0, v10}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v10

    iput v10, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 113
    iget-object v10, v0, Lcom/khatapulse/app/CreditCardActivity;->btnBottomCancel:Landroid/widget/TextView;

    invoke-virtual {v10, v7}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    iget-object v7, v0, Lcom/khatapulse/app/CreditCardActivity;->btnBottomCancel:Landroid/widget/TextView;

    const/16 v10, 0x8

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 116
    const/16 v7, 0xf

    const-string v10, "#ffffff"

    const-string v13, "+ Add Credit Card"

    invoke-static {v0, v13, v7, v10, v3}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/khatapulse/app/CreditCardActivity;->btnBottomAction:Landroid/widget/TextView;

    .line 117
    iget-object v3, v0, Lcom/khatapulse/app/CreditCardActivity;->btnBottomAction:Landroid/widget/TextView;

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 118
    iget-object v3, v0, Lcom/khatapulse/app/CreditCardActivity;->btnBottomAction:Landroid/widget/TextView;

    iget-object v1, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    invoke-static {v0, v1, v11}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedBg(Landroid/app/Activity;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 119
    iget-object v1, v0, Lcom/khatapulse/app/CreditCardActivity;->btnBottomAction:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-direct {v3, v6, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    iget-object v1, v0, Lcom/khatapulse/app/CreditCardActivity;->btnBottomCancel:Landroid/widget/TextView;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 122
    iget-object v1, v0, Lcom/khatapulse/app/CreditCardActivity;->btnBottomAction:Landroid/widget/TextView;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 123
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 125
    invoke-virtual {v0, v2}, Lcom/khatapulse/app/CreditCardActivity;->setContentView(Landroid/view/View;)V

    .line 126
    invoke-static {v0, v4, v5}, Lcom/khatapulse/app/ui/UiInsetsHelper;->applyEdgeToEdgeInsets(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;)V

    .line 127
    return-void
.end method

.method protected onResume()V
    .registers 1

    .line 131
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 132
    invoke-direct {p0}, Lcom/khatapulse/app/CreditCardActivity;->refreshUi()V

    .line 133
    return-void
.end method
