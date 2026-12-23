.class Lcom/khatapulse/app/SettingsActivity$5;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/SettingsActivity;->setupListeners()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/SettingsActivity;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/SettingsActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 211
    iput-object p1, p0, Lcom/khatapulse/app/SettingsActivity$5;->this$0:Lcom/khatapulse/app/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 214
    iget-object p1, p0, Lcom/khatapulse/app/SettingsActivity$5;->this$0:Lcom/khatapulse/app/SettingsActivity;

    invoke-static {p1}, Lcom/khatapulse/app/SettingsActivity;->access$100(Lcom/khatapulse/app/SettingsActivity;)V

    .line 215
    iget-object p1, p0, Lcom/khatapulse/app/SettingsActivity$5;->this$0:Lcom/khatapulse/app/SettingsActivity;

    invoke-static {p1}, Lcom/khatapulse/app/SettingsActivity;->access$300(Lcom/khatapulse/app/SettingsActivity;)Lcom/khatapulse/app/tts/VoiceSpeaker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->speakTestMessage()V

    .line 216
    return-void
.end method
