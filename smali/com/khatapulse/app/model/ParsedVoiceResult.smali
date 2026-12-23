.class public Lcom/khatapulse/app/model/ParsedVoiceResult;
.super Ljava/lang/Object;
.source "ParsedVoiceResult.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;
    }
.end annotation


# static fields
.field public static final INTENT_ADD_ENTRY:Ljava/lang/String; = "ADD_ENTRY"

.field public static final INTENT_CLARIFY:Ljava/lang/String; = "CLARIFY"

.field public static final INTENT_QUERY_BALANCE:Ljava/lang/String; = "QUERY_BALANCE"

.field public static final INTENT_SHARE_WHATSAPP:Ljava/lang/String; = "SHARE_WHATSAPP"


# instance fields
.field public clarificationMessage:Ljava/lang/String;

.field public clarificationNeeded:Z

.field public entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;",
            ">;"
        }
    .end annotation
.end field

.field public intent:Ljava/lang/String;

.field public queryPerson:Ljava/lang/String;

.field public spokenTranscript:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const-string v0, "CLARIFY"

    iput-object v0, p0, Lcom/khatapulse/app/model/ParsedVoiceResult;->intent:Ljava/lang/String;

    .line 24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/khatapulse/app/model/ParsedVoiceResult;->entries:Ljava/util/List;

    .line 25
    const-string v0, ""

    iput-object v0, p0, Lcom/khatapulse/app/model/ParsedVoiceResult;->queryPerson:Ljava/lang/String;

    .line 26
    iput-object v0, p0, Lcom/khatapulse/app/model/ParsedVoiceResult;->spokenTranscript:Ljava/lang/String;

    .line 27
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/khatapulse/app/model/ParsedVoiceResult;->clarificationNeeded:Z

    .line 28
    iput-object v0, p0, Lcom/khatapulse/app/model/ParsedVoiceResult;->clarificationMessage:Ljava/lang/String;

    return-void
.end method
