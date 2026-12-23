.class public Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;
.super Ljava/lang/Object;
.source "ParsedVoiceResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/khatapulse/app/model/ParsedVoiceResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EntryItem"
.end annotation


# instance fields
.field public amount:D

.field public direction:Ljava/lang/String;

.field public entryTimestamp:J

.field public personName:Ljava/lang/String;

.field public reason:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const-string v0, ""

    iput-object v0, p0, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->personName:Ljava/lang/String;

    .line 17
    const-string v1, "GAVE"

    iput-object v1, p0, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->direction:Ljava/lang/String;

    .line 18
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->amount:D

    .line 19
    iput-object v0, p0, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->reason:Ljava/lang/String;

    .line 20
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->entryTimestamp:J

    return-void
.end method
