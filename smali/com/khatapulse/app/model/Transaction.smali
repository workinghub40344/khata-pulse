.class public Lcom/khatapulse/app/model/Transaction;
.super Ljava/lang/Object;
.source "Transaction.java"


# static fields
.field public static final TYPE_GAVE:Ljava/lang/String; = "GAVE"

.field public static final TYPE_RECEIVED:Ljava/lang/String; = "RECEIVED"


# instance fields
.field public amount:D

.field public createdAt:J

.field public customerId:J

.field public entryTimestamp:J

.field public id:J

.field public rawTranscript:Ljava/lang/String;

.field public reason:Ljava/lang/String;

.field public runningBalance:D

.field public source:Ljava/lang/String;

.field public type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    return-void
.end method
