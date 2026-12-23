.class Lcom/khatapulse/app/MainActivity$13$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/MainActivity$13;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/khatapulse/app/MainActivity$13;

.field final synthetic val$result:Lcom/khatapulse/app/model/ParsedVoiceResult;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/MainActivity$13;Lcom/khatapulse/app/model/ParsedVoiceResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 445
    iput-object p1, p0, Lcom/khatapulse/app/MainActivity$13$1;->this$1:Lcom/khatapulse/app/MainActivity$13;

    iput-object p2, p0, Lcom/khatapulse/app/MainActivity$13$1;->val$result:Lcom/khatapulse/app/model/ParsedVoiceResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 448
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$13$1;->this$1:Lcom/khatapulse/app/MainActivity$13;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$13;->this$0:Lcom/khatapulse/app/MainActivity;

    iget-object v1, p0, Lcom/khatapulse/app/MainActivity$13$1;->val$result:Lcom/khatapulse/app/model/ParsedVoiceResult;

    invoke-static {v0, v1}, Lcom/khatapulse/app/MainActivity;->access$1900(Lcom/khatapulse/app/MainActivity;Lcom/khatapulse/app/model/ParsedVoiceResult;)V

    .line 449
    return-void
.end method
