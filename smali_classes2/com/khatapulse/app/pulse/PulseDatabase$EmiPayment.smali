.class public Lcom/khatapulse/app/pulse/PulseDatabase$EmiPayment;
.super Ljava/lang/Object;
.source "PulseDatabase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/khatapulse/app/pulse/PulseDatabase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EmiPayment"
.end annotation


# instance fields
.field public amount:D

.field public id:J

.field public loanId:J

.field public loanName:Ljava/lang/String;

.field public loanNumber:Ljava/lang/String;

.field public paidAt:J

.field public reason:Ljava/lang/String;

.field public smsSnippet:Ljava/lang/String;

.field public source:Ljava/lang/String;

.field public yearMonth:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
