.class public interface abstract Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;
.super Ljava/lang/Object;
.source "AudioRecorderHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/khatapulse/app/ai/AudioRecorderHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Callback"
.end annotation


# virtual methods
.method public abstract onAutoStop([B)V
.end method

.method public abstract onError(Ljava/lang/String;)V
.end method

.method public abstract onProgress(II)V
.end method
