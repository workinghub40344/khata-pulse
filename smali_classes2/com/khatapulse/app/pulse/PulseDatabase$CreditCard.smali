.class public Lcom/khatapulse/app/pulse/PulseDatabase$CreditCard;
.super Ljava/lang/Object;
.source "PulseDatabase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/khatapulse/app/pulse/PulseDatabase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CreditCard"
.end annotation


# instance fields
.field public active:Z

.field public billDay:I

.field public cardName:Ljava/lang/String;

.field public cycleTotal:D

.field public id:J

.field public last4:Ljava/lang/String;

.field public pendingReasonCount:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
