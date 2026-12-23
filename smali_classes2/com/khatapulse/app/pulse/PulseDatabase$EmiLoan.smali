.class public Lcom/khatapulse/app/pulse/PulseDatabase$EmiLoan;
.super Ljava/lang/Object;
.source "PulseDatabase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/khatapulse/app/pulse/PulseDatabase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EmiLoan"
.end annotation


# instance fields
.field public active:Z

.field public dueDay:I

.field public expectedAmount:D

.field public id:J

.field public lastPaidAmount:D

.field public lastPaidAt:J

.field public loanName:Ljava/lang/String;

.field public loanNumber:Ljava/lang/String;

.field public paidThisMonth:Z

.field public totalPaidAmount:D

.field public totalPaidCount:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
