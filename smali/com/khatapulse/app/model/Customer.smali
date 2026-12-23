.class public Lcom/khatapulse/app/model/Customer;
.super Ljava/lang/Object;
.source "Customer.java"


# instance fields
.field public createdAt:J

.field public id:J

.field public lastEntryAt:J

.field public lastReason:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public netBalance:D

.field public phone:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    return-void
.end method

.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;DLjava/lang/String;JJ)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-wide p1, p0, Lcom/khatapulse/app/model/Customer;->id:J

    .line 23
    iput-object p3, p0, Lcom/khatapulse/app/model/Customer;->name:Ljava/lang/String;

    .line 24
    iput-object p4, p0, Lcom/khatapulse/app/model/Customer;->phone:Ljava/lang/String;

    .line 25
    iput-wide p5, p0, Lcom/khatapulse/app/model/Customer;->netBalance:D

    .line 26
    iput-object p7, p0, Lcom/khatapulse/app/model/Customer;->lastReason:Ljava/lang/String;

    .line 27
    iput-wide p8, p0, Lcom/khatapulse/app/model/Customer;->lastEntryAt:J

    .line 28
    iput-wide p10, p0, Lcom/khatapulse/app/model/Customer;->createdAt:J

    .line 29
    return-void
.end method
