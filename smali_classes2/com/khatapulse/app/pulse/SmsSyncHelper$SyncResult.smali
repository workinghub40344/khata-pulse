.class public Lcom/khatapulse/app/pulse/SmsSyncHelper$SyncResult;
.super Ljava/lang/Object;
.source "SmsSyncHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/khatapulse/app/pulse/SmsSyncHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SyncResult"
.end annotation


# instance fields
.field public cardMatched:I

.field public emiMatched:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
