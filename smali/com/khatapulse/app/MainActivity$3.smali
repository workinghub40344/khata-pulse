.class Lcom/khatapulse/app/MainActivity$3;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/MainActivity;->setupListeners()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/MainActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 164
    iput-object p1, p0, Lcom/khatapulse/app/MainActivity$3;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 167
    iget-object p1, p0, Lcom/khatapulse/app/MainActivity$3;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-static {p1}, Lcom/khatapulse/app/MainActivity;->access$100(Lcom/khatapulse/app/MainActivity;)Lcom/khatapulse/app/db/DatabaseHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/khatapulse/app/db/DatabaseHelper;->getTotalSummary()[D

    move-result-object p1

    .line 168
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$3;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-static {v0}, Lcom/khatapulse/app/MainActivity;->access$200(Lcom/khatapulse/app/MainActivity;)Lcom/khatapulse/app/tts/VoiceSpeaker;

    move-result-object v0

    const/4 v1, 0x0

    aget-wide v1, p1, v1

    const/4 v3, 0x1

    aget-wide v3, p1, v3

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/khatapulse/app/tts/VoiceSpeaker;->speakTotalSummary(DD)Ljava/lang/String;

    .line 169
    return-void
.end method
