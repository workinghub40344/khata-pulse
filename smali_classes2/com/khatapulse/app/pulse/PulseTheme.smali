.class public final Lcom/khatapulse/app/pulse/PulseTheme;
.super Ljava/lang/Object;
.source "PulseTheme.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;
    }
.end annotation


# static fields
.field private static final KEY_PRESET:Ljava/lang/String; = "theme_preset_idx"

.field private static final PREFS_NAME:Ljava/lang/String; = "khata_pulse_theme"

.field public static final PRESETS:[Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;


# direct methods
.method static constructor <clinit>()V
    .registers 24

    .line 70
    const/4 v0, 0x5

    new-array v0, v0, [Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    new-instance v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    const-string v17, "#b45309"

    const/16 v18, 0x0

    const-string v2, "Classic Light"

    const-string v3, "Clean light paper & cobalt blue"

    const-string v4, "#f5f5f7"

    const-string v5, "#ffffff"

    const-string v6, "#e6e6eb"

    const-string v7, "#141b24"

    const-string v8, "#1c69d4"

    const-string v9, "#eef4fc"

    const-string v10, "#bfdbfe"

    const-string v11, "#1d1d1f"

    const-string v12, "#6e6e73"

    const-string v13, "#f5f5f7"

    const-string v14, "#d1d5db"

    const-string v15, "#059669"

    const-string v16, "#dc2626"

    invoke-direct/range {v1 .. v18}, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v3, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    const-string v19, "#fbbf24"

    const/16 v20, 0x1

    const-string v4, "AMOLED Dark"

    const-string v5, "True pitch-black battery saver"

    const-string v6, "#000000"

    const-string v7, "#0d0d10"

    const-string v8, "#1f2026"

    const-string v9, "#14151a"

    const-string v10, "#3b82f6"

    const-string v11, "#111c33"

    const-string v12, "#1e3a8a"

    const-string v13, "#f8fafc"

    const-string v14, "#94a3b8"

    const-string v15, "#16171d"

    const-string v16, "#2c2e38"

    const-string v17, "#34d399"

    const-string v18, "#fb7185"

    invoke-direct/range {v3 .. v20}, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const/4 v1, 0x1

    aput-object v3, v0, v1

    new-instance v4, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    const-string v20, "#fbbf24"

    const/16 v21, 0x1

    const-string v5, "Midnight Indigo"

    const-string v6, "Deep slate blue & electric indigo"

    const-string v7, "#0b1120"

    const-string v8, "#131c31"

    const-string v9, "#24324d"

    const-string v10, "#1b2640"

    const-string v11, "#6366f1"

    const-string v12, "#1e1b4b"

    const-string v13, "#4338ca"

    const-string v14, "#f1f5f9"

    const-string v15, "#94a3b8"

    const-string v16, "#1e293b"

    const-string v17, "#334155"

    const-string v18, "#34d399"

    const-string v19, "#fb7185"

    invoke-direct/range {v4 .. v21}, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const/4 v1, 0x2

    aput-object v4, v0, v1

    new-instance v5, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    const-string v21, "#b45309"

    const/16 v22, 0x0

    const-string v6, "Emerald Mint"

    const-string v7, "Fresh mint & forest green"

    const-string v8, "#ecfdf5"

    const-string v9, "#ffffff"

    const-string v10, "#bbf7d0"

    const-string v11, "#064e3b"

    const-string v12, "#059669"

    const-string v13, "#d1fae5"

    const-string v14, "#6ee7b7"

    const-string v15, "#064e3b"

    const-string v16, "#047857"

    const-string v17, "#f0fdf4"

    const-string v18, "#a7f3d0"

    const-string v19, "#047857"

    const-string v20, "#dc2626"

    invoke-direct/range {v5 .. v22}, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const/4 v1, 0x3

    aput-object v5, v0, v1

    new-instance v6, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    const-string v22, "#d97706"

    const/16 v23, 0x0

    const-string v7, "Royal Sunset"

    const-string v8, "Warm ivory & vibrant saffron"

    const-string v9, "#fff7ed"

    const-string v10, "#ffffff"

    const-string v11, "#fed7aa"

    const-string v12, "#431407"

    const-string v13, "#ea580c"

    const-string v14, "#ffedd5"

    const-string v15, "#fdba74"

    const-string v16, "#1c1917"

    const-string v17, "#78716c"

    const-string v18, "#fffaf5"

    const-string v19, "#fdba74"

    const-string v20, "#059669"

    const-string v21, "#dc2626"

    invoke-direct/range {v6 .. v23}, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const/4 v1, 0x4

    aput-object v6, v0, v1

    sput-object v0, Lcom/khatapulse/app/pulse/PulseTheme;->PRESETS:[Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyToMainActivity(Landroid/app/Activity;)V
    .registers 8

    .line 136
    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v0

    .line 137
    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseTheme;->applyWindowColors(Landroid/app/Activity;)V

    .line 138
    const v1, 0x1020002

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 139
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-nez v2, :cond_13

    return-void

    .line 140
    :cond_13
    check-cast v1, Landroid/view/ViewGroup;

    .line 141
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-nez v2, :cond_1c

    return-void

    .line 142
    :cond_1c
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 143
    iget-object v3, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->pageBg:Ljava/lang/String;

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 145
    instance-of v3, v1, Landroid/view/ViewGroup;

    if-eqz v3, :cond_b1

    .line 146
    check-cast v1, Landroid/view/ViewGroup;

    .line 147
    nop

    :goto_31
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_b1

    .line 148
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 149
    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v4

    .line 150
    nop

    .line 152
    const/4 v5, -0x1

    const-string v6, ""

    if-eq v4, v5, :cond_50

    :try_start_45
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v4
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_4d} :catch_4f

    move-object v6, v4

    goto :goto_50

    .line 153
    :catch_4f
    move-exception v4

    :cond_50
    :goto_50
    nop

    .line 155
    const-string v4, "headerMain"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_66

    .line 156
    iget-object v4, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->pageBg:Ljava/lang/String;

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 157
    invoke-static {v3, v0}, Lcom/khatapulse/app/pulse/PulseTheme;->recolorTextViews(Landroid/view/View;Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;)V

    goto :goto_ae

    .line 158
    :cond_66
    const-string v4, "bottomBarMain"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_78

    .line 159
    iget-object v4, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardBg:Ljava/lang/String;

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_ae

    .line 160
    :cond_78
    const/4 v4, 0x1

    if-ne v2, v4, :cond_87

    .line 162
    iget-object v4, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->heroBg:Ljava/lang/String;

    const/16 v5, 0x10

    invoke-static {p0, v4, v5}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedBg(Landroid/app/Activity;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_ae

    .line 163
    :cond_87
    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_ae

    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    instance-of v4, v4, Ljava/lang/Integer;

    if-nez v4, :cond_ae

    .line 165
    invoke-static {v3}, Lcom/khatapulse/app/pulse/PulseTheme;->containsListView(Landroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_a7

    .line 166
    iget-object v4, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardBg:Ljava/lang/String;

    iget-object v5, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardStroke:Ljava/lang/String;

    const/16 v6, 0xe

    invoke-static {p0, v4, v5, v6}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_ae

    .line 167
    :cond_a7
    iget-boolean v4, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->isDark:Z

    if-eqz v4, :cond_ae

    .line 168
    invoke-static {v3, v0}, Lcom/khatapulse/app/pulse/PulseTheme;->recolorTextViews(Landroid/view/View;Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;)V

    .line 147
    :cond_ae
    :goto_ae
    add-int/lit8 v2, v2, 0x1

    goto :goto_31

    .line 173
    :cond_b1
    return-void
.end method

.method public static applyWindowColors(Landroid/app/Activity;)V
    .registers 4

    .line 123
    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v0

    .line 124
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 125
    if-eqz p0, :cond_2a

    .line 126
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    iget-object v2, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->pageBg:Ljava/lang/String;

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 127
    iget-object v1, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->pageBg:Ljava/lang/String;

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 128
    iget-object v0, v0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardBg:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 130
    :cond_2a
    return-void
.end method

.method private static containsListView(Landroid/view/View;)Z
    .registers 5

    .line 176
    instance-of v0, p0, Landroid/widget/ListView;

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    return v1

    .line 177
    :cond_6
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-eqz v0, :cond_22

    .line 178
    check-cast p0, Landroid/view/ViewGroup;

    .line 179
    move v0, v2

    :goto_e
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_22

    .line 180
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3}, Lcom/khatapulse/app/pulse/PulseTheme;->containsListView(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_1f

    return v1

    .line 179
    :cond_1f
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    .line 183
    :cond_22
    return v2
.end method

.method public static current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;
    .registers 2

    .line 119
    sget-object v0, Lcom/khatapulse/app/pulse/PulseTheme;->PRESETS:[Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseTheme;->getPresetIndex(Landroid/content/Context;)I

    move-result p0

    aget-object p0, v0, p0

    return-object p0
.end method

.method public static getPresetIndex(Landroid/content/Context;)I
    .registers 3

    .line 106
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "khata_pulse_theme"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 107
    const-string v0, "theme_preset_idx"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 108
    if-ltz p0, :cond_1a

    sget-object v0, Lcom/khatapulse/app/pulse/PulseTheme;->PRESETS:[Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    array-length v0, v0

    if-lt p0, v0, :cond_19

    goto :goto_1a

    .line 109
    :cond_19
    return p0

    .line 108
    :cond_1a
    :goto_1a
    return v1
.end method

.method private static recolorTextViews(Landroid/view/View;Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;)V
    .registers 4

    .line 187
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_3e

    .line 188
    check-cast p0, Landroid/widget/TextView;

    .line 189
    invoke-virtual {p0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v0

    .line 191
    iget-boolean v1, p1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->isDark:Z

    if-eqz v1, :cond_28

    const-string v1, "#1d1d1f"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    if-eq v0, v1, :cond_1e

    const-string v1, "#3c3c43"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    if-ne v0, v1, :cond_28

    .line 192
    :cond_1e
    iget-object p1, p1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textPrimary:Ljava/lang/String;

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_55

    .line 193
    :cond_28
    iget-boolean v1, p1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->isDark:Z

    if-eqz v1, :cond_55

    const-string v1, "#6e6e73"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    if-ne v0, v1, :cond_55

    .line 194
    iget-object p1, p1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textMuted:Ljava/lang/String;

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_55

    .line 196
    :cond_3e
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_55

    .line 197
    check-cast p0, Landroid/view/ViewGroup;

    .line 198
    const/4 v0, 0x0

    :goto_45
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_56

    .line 199
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/khatapulse/app/pulse/PulseTheme;->recolorTextViews(Landroid/view/View;Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;)V

    .line 198
    add-int/lit8 v0, v0, 0x1

    goto :goto_45

    .line 196
    :cond_55
    :goto_55
    nop

    .line 202
    :cond_56
    return-void
.end method

.method public static setPresetIndex(Landroid/content/Context;I)V
    .registers 4

    .line 113
    const/4 v0, 0x0

    if-ltz p1, :cond_8

    sget-object v1, Lcom/khatapulse/app/pulse/PulseTheme;->PRESETS:[Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    array-length v1, v1

    if-lt p1, v1, :cond_9

    :cond_8
    move p1, v0

    .line 114
    :cond_9
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "khata_pulse_theme"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 115
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "theme_preset_idx"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 116
    return-void
.end method

.method public static showThemePickerDialog(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .registers 18

    .line 205
    move-object/from16 v0, p0

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 206
    const/4 v1, 0x1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 208
    invoke-static {v0}, Lcom/khatapulse/app/pulse/PulseTheme;->getPresetIndex(Landroid/content/Context;)I

    move-result v2

    .line 209
    new-array v8, v1, [Landroid/app/AlertDialog;

    .line 211
    const/4 v9, 0x0

    move v4, v9

    :goto_13
    sget-object v5, Lcom/khatapulse/app/pulse/PulseTheme;->PRESETS:[Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    array-length v5, v5

    if-ge v4, v5, :cond_127

    .line 212
    nop

    .line 213
    sget-object v5, Lcom/khatapulse/app/pulse/PulseTheme;->PRESETS:[Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    aget-object v5, v5, v4

    .line 214
    if-ne v4, v2, :cond_21

    move v6, v1

    goto :goto_22

    :cond_21
    move v6, v9

    .line 216
    :goto_22
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 217
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 218
    const/16 v10, 0x10

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 219
    nop

    .line 221
    if-eqz v6, :cond_35

    iget-object v10, v5, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primarySoftBg:Ljava/lang/String;

    goto :goto_3b

    :cond_35
    invoke-static {v0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v10

    iget-object v10, v10, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->inputBg:Ljava/lang/String;

    .line 222
    :goto_3b
    if-eqz v6, :cond_40

    iget-object v11, v5, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    goto :goto_46

    :cond_40
    invoke-static {v0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v11

    iget-object v11, v11, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardStroke:Ljava/lang/String;

    .line 219
    :goto_46
    const/16 v12, 0xc

    invoke-static {v0, v10, v11, v12}, Lcom/khatapulse/app/pulse/PulseUiUtils;->roundedStrokeBg(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 224
    invoke-static {v0, v12}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-static {v0, v12}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v11

    .line 225
    invoke-static {v0, v12}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v13

    invoke-static {v0, v12}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v14

    .line 224
    invoke-virtual {v7, v10, v11, v13, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 226
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    const/4 v13, -0x2

    invoke-direct {v10, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 228
    const/16 v11, 0x8

    invoke-static {v0, v11}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 229
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 232
    new-instance v10, Landroid/view/View;

    invoke-direct {v10, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 233
    new-instance v11, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v11}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 234
    iget-object v14, v5, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->pageBg:Ljava/lang/String;

    invoke-static {v14}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v11, v14}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 235
    const/4 v14, 0x3

    invoke-static {v0, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v14

    iget-object v15, v5, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    invoke-static {v15}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v15

    invoke-virtual {v11, v14, v15}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 236
    const/16 v14, 0xe

    invoke-static {v0, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v11, v14}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 237
    invoke-virtual {v10, v11}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 238
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v14, 0x1c

    invoke-static {v0, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v15

    invoke-static {v0, v14}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v14

    invoke-direct {v11, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 239
    invoke-static {v0, v12}, Lcom/khatapulse/app/pulse/PulseUiUtils;->dp(Landroid/app/Activity;I)I

    move-result v12

    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 240
    invoke-virtual {v10, v11}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 242
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 243
    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 244
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v12, v9, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 245
    iget-object v12, v5, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->name:Ljava/lang/String;

    if-eqz v6, :cond_d3

    const-string v13, "  \u2713"

    goto :goto_d5

    :cond_d3
    const-string v13, ""

    :goto_d5
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 246
    if-eqz v6, :cond_eb

    iget-object v13, v5, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    goto :goto_f1

    :cond_eb
    invoke-static {v0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v13

    iget-object v13, v13, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textPrimary:Ljava/lang/String;

    .line 245
    :goto_f1
    const/16 v14, 0xf

    invoke-static {v0, v12, v14, v13, v1}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 247
    iget-object v12, v5, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->subtitle:Ljava/lang/String;

    .line 248
    if-eqz v6, :cond_101

    iget-object v5, v5, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    goto :goto_107

    :cond_101
    invoke-static {v0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v5

    iget-object v5, v5, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textMuted:Ljava/lang/String;

    .line 247
    :goto_107
    const/16 v6, 0xb

    invoke-static {v0, v12, v6, v5, v9}, Lcom/khatapulse/app/pulse/PulseUiUtils;->label(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v11, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 250
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 251
    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 252
    new-instance v5, Lcom/khatapulse/app/pulse/PulseTheme$1;

    move-object/from16 v6, p1

    invoke-direct {v5, v0, v4, v8, v6}, Lcom/khatapulse/app/pulse/PulseTheme$1;-><init>(Landroid/app/Activity;I[Landroid/app/AlertDialog;Ljava/lang/Runnable;)V

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 260
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 211
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_13

    .line 263
    :cond_127
    nop

    .line 269
    invoke-static {v0}, Lcom/khatapulse/app/pulse/PulseTheme;->current(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;

    move-result-object v1

    iget-object v5, v1, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    new-instance v7, Lcom/khatapulse/app/pulse/PulseTheme$2;

    invoke-direct {v7, v8}, Lcom/khatapulse/app/pulse/PulseTheme$2;-><init>([Landroid/app/AlertDialog;)V

    .line 263
    const-string v1, "Choose App Theme"

    const-string v2, "5 presets available \u2014 changes apply across KhataPulse."

    const-string v4, "Close"

    const/4 v6, 0x1

    invoke-static/range {v0 .. v7}, Lcom/khatapulse/app/pulse/PulseUiUtils;->showCardDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/app/AlertDialog;

    move-result-object v0

    aput-object v0, v8, v9

    .line 277
    return-void
.end method
