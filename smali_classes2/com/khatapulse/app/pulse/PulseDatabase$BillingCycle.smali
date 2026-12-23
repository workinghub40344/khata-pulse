.class public Lcom/khatapulse/app/pulse/PulseDatabase$BillingCycle;
.super Ljava/lang/Object;
.source "PulseDatabase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/khatapulse/app/pulse/PulseDatabase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BillingCycle"
.end annotation


# instance fields
.field public endMs:J

.field public label:Ljava/lang/String;

.field public startMs:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
