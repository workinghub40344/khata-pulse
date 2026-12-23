.class public Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;
.super Ljava/lang/Object;
.source "PulseTheme.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/khatapulse/app/pulse/PulseTheme;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ThemeColors"
.end annotation


# instance fields
.field public final cardBg:Ljava/lang/String;

.field public final cardStroke:Ljava/lang/String;

.field public final heroBg:Ljava/lang/String;

.field public final inputBg:Ljava/lang/String;

.field public final inputStroke:Ljava/lang/String;

.field public final isDark:Z

.field public final name:Ljava/lang/String;

.field public final negative:Ljava/lang/String;

.field public final pageBg:Ljava/lang/String;

.field public final positive:Ljava/lang/String;

.field public final primary:Ljava/lang/String;

.field public final primarySoftBg:Ljava/lang/String;

.field public final primarySoftStroke:Ljava/lang/String;

.field public final subtitle:Ljava/lang/String;

.field public final textMuted:Ljava/lang/String;

.field public final textPrimary:Ljava/lang/String;

.field public final warning:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 18

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->name:Ljava/lang/String;

    .line 51
    iput-object p2, p0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->subtitle:Ljava/lang/String;

    .line 52
    iput-object p3, p0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->pageBg:Ljava/lang/String;

    .line 53
    iput-object p4, p0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardBg:Ljava/lang/String;

    .line 54
    iput-object p5, p0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->cardStroke:Ljava/lang/String;

    .line 55
    iput-object p6, p0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->heroBg:Ljava/lang/String;

    .line 56
    iput-object p7, p0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primary:Ljava/lang/String;

    .line 57
    iput-object p8, p0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primarySoftBg:Ljava/lang/String;

    .line 58
    iput-object p9, p0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->primarySoftStroke:Ljava/lang/String;

    .line 59
    iput-object p10, p0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textPrimary:Ljava/lang/String;

    .line 60
    iput-object p11, p0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->textMuted:Ljava/lang/String;

    .line 61
    iput-object p12, p0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->inputBg:Ljava/lang/String;

    .line 62
    iput-object p13, p0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->inputStroke:Ljava/lang/String;

    .line 63
    iput-object p14, p0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->positive:Ljava/lang/String;

    .line 64
    iput-object p15, p0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->negative:Ljava/lang/String;

    .line 65
    move-object/from16 p1, p16

    iput-object p1, p0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->warning:Ljava/lang/String;

    .line 66
    move/from16 p1, p17

    iput-boolean p1, p0, Lcom/khatapulse/app/pulse/PulseTheme$ThemeColors;->isDark:Z

    .line 67
    return-void
.end method
