.class public Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;
.super Ljava/lang/Object;
.source "PulseDatabase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/khatapulse/app/pulse/PulseDatabase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CardSpend"
.end annotation


# instance fields
.field public amount:D

.field public cardId:J

.field public cardLast4:Ljava/lang/String;

.field public cardName:Ljava/lang/String;

.field public id:J

.field public merchant:Ljava/lang/String;

.field public reason:Ljava/lang/String;

.field public smsSnippet:Ljava/lang/String;

.field public source:Ljava/lang/String;

.field public spentAt:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
