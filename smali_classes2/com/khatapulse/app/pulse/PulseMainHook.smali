.class public final Lcom/khatapulse/app/pulse/PulseMainHook;
.super Ljava/lang/Object;
.source "PulseMainHook.java"


# static fields
.field private static final REQ_PULSE_PERMS:I = 0x66

.field private static final TAG_PULSE_BAR:I = 0x70554c53


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildNavButton(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;F)Landroid/widget/TextView;
    .registers 7

    .line 136
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 137
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 138
    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 139
    const/4 p0, 0x2

    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 140
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 141
    const/16 p0, 0x11

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    .line 142
    new-instance p0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 143
    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 144
    if-eqz p4, :cond_3b

    .line 145
    const/high16 p2, 0x3f800000    # 1.0f

    mul-float/2addr p2, p5

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {p4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p0, p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 147
    :cond_3b
    mul-float/2addr p5, p1

    invoke-virtual {p0, p5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 148
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 149
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setClickable(Z)V

    .line 150
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 151
    return-object v0
.end method

.method private static injectNavigationBar(Landroid/app/Activity;)V
    .registers 15

    .line 63
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 64
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-nez v1, :cond_c

    return-void

    .line 65
    :cond_c
    check-cast v0, Landroid/view/ViewGroup;

    .line 66
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-nez v1, :cond_15

    return-void

    .line 67
    :cond_15
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 68
    instance-of v2, v0, Landroid/widget/LinearLayout;

    if-nez v2, :cond_1f

    return-void

    .line 69
    :cond_1f
    check-cast v0, Landroid/widget/LinearLayout;

    .line 71
    const v2, 0x70554c53

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_2f

    return-void

    .line 73
    :cond_2f
    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v3

    .line 74
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v10, v4, Landroid/util/DisplayMetrics;->density:F

    .line 75
    const/high16 v4, 0x41600000    # 14.0f

    mul-float/2addr v4, v10

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 76
    const/high16 v5, 0x41000000    # 8.0f

    mul-float/2addr v5, v10

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 77
    const/high16 v6, 0x42400000    # 48.0f

    mul-float/2addr v6, v10

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v11

    .line 79
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 80
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 81
    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 82
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 84
    invoke-virtual {v2, v4, v5, v4, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 85
    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 87
    iget-object v7, v3, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    const-string v8, "#ffffff"

    const/4 v9, 0x0

    const-string v6, "EMI Tracker"

    move-object v5, p0

    invoke-static/range {v5 .. v10}, Lcom/khatapulse/app/pulse/PulseMainHook;->buildNavButton(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object p0

    .line 88
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v1, v11, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 89
    const/high16 v6, 0x40800000    # 4.0f

    mul-float v13, v10, v6

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 90
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 91
    new-instance v2, Lcom/khatapulse/app/pulse/PulseMainHook$1;

    invoke-direct {v2, v5}, Lcom/khatapulse/app/pulse/PulseMainHook$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 98
    iget-object v7, v3, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->heroBg:Ljava/lang/String;

    const-string v8, "#ffffff"

    iget-object v9, v3, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardStroke:Ljava/lang/String;

    const-string v6, "Credit Cards"

    invoke-static/range {v5 .. v10}, Lcom/khatapulse/app/pulse/PulseMainHook;->buildNavButton(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v2

    .line 99
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v1, v11, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 100
    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 101
    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 102
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 103
    new-instance v1, Lcom/khatapulse/app/pulse/PulseMainHook$2;

    invoke-direct {v1, v5}, Lcom/khatapulse/app/pulse/PulseMainHook$2;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 110
    iget-object v7, v3, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardBg:Ljava/lang/String;

    iget-object v8, v3, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textPrimary:Ljava/lang/String;

    iget-object v9, v3, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardStroke:Ljava/lang/String;

    const-string v6, "Theme"

    invoke-static/range {v5 .. v10}, Lcom/khatapulse/app/pulse/PulseMainHook;->buildNavButton(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v1

    .line 111
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42980000    # 76.0f

    mul-float/2addr v10, v4

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-direct {v3, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 112
    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 113
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    new-instance v3, Lcom/khatapulse/app/pulse/PulseMainHook$3;

    invoke-direct {v3, v5}, Lcom/khatapulse/app/pulse/PulseMainHook$3;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 126
    invoke-virtual {v12, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 127
    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 128
    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 130
    const/4 p0, 0x2

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    invoke-static {p0, v1}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 131
    invoke-virtual {v0, v12, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 132
    invoke-static {v5, v2}, Lcom/khatapulse/app/pulse/PulseMainHook;->updateCardBadge(Landroid/app/Activity;Landroid/widget/TextView;)V

    .line 133
    return-void
.end method

.method public static onMainCreated(Landroid/app/Activity;)V
    .registers 2

    .line 33
    if-nez p0, :cond_3

    return-void

    .line 34
    :cond_3
    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseTheme;->applyToMainActivity(Landroid/app/Activity;)V

    .line 35
    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseSecurityGate;->ensureMandatoryAppLock(Landroid/app/Activity;)V

    .line 36
    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseNotifier;->ensureChannels(Landroid/content/Context;)V

    .line 37
    invoke-static {p0}, Lcom/khatapulse/app/pulse/ReminderScheduler;->scheduleDailyReminders(Landroid/content/Context;)V

    .line 38
    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseMainHook;->requestPulsePermissionsIfNeeded(Landroid/app/Activity;)V

    .line 39
    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseMainHook;->injectNavigationBar(Landroid/app/Activity;)V

    .line 40
    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseMainHook;->runBackgroundSync(Landroid/app/Activity;)V

    .line 41
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/khatapulse/app/pulse/PulseUpdateChecker;->checkForUpdate(Landroid/app/Activity;Z)V

    .line 42
    return-void
.end method

.method private static requestPulsePermissionsIfNeeded(Landroid/app/Activity;)V
    .registers 4

    .line 45
    nop

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 47
    const-string v1, "android.permission.READ_SMS"

    invoke-virtual {p0, v1}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_11

    .line 48
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 50
    :cond_11
    const-string v1, "android.permission.RECEIVE_SMS"

    invoke-virtual {p0, v1}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_1c

    .line 51
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 53
    :cond_1c
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_2d

    .line 54
    const-string v1, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v1}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_2d

    .line 55
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 57
    :cond_2d
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_41

    .line 58
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/16 v1, 0x66

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    .line 60
    :cond_41
    return-void
.end method

.method private static runBackgroundSync(Landroid/app/Activity;)V
    .registers 3

    .line 174
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/khatapulse/app/pulse/PulseMainHook$5;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/pulse/PulseMainHook$5;-><init>(Landroid/app/Activity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 179
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 180
    return-void
.end method

.method private static updateCardBadge(Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 4

    .line 155
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/khatapulse/app/pulse/PulseMainHook$4;

    invoke-direct {v1, p0, p1}, Lcom/khatapulse/app/pulse/PulseMainHook$4;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 170
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 171
    return-void
.end method
