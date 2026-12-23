.class public interface abstract Lcom/khatapulse/app/tts/VoiceSpeaker$SpeechStateListener;
.super Ljava/lang/Object;
.source "VoiceSpeaker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/khatapulse/app/tts/VoiceSpeaker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "SpeechStateListener"
.end annotation


# virtual methods
.method public abstract onSpeakingFinished()V
.end method

.method public abstract onSpeakingLoading(Ljava/lang/String;)V
.end method

.method public abstract onSpeakingStarted(Ljava/lang/String;)V
.end method
