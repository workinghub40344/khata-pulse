.class public Lcom/khatapulse/app/ai/GeminiClient$ApiException;
.super Ljava/lang/Exception;
.source "GeminiClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/khatapulse/app/ai/GeminiClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ApiException"
.end annotation


# instance fields
.field public final httpCode:I


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 385
    invoke-direct {p0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 386
    iput p1, p0, Lcom/khatapulse/app/ai/GeminiClient$ApiException;->httpCode:I

    .line 387
    return-void
.end method
