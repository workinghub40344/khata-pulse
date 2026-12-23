.class Lcom/khatapulse/app/CustomerDetailActivity$1;
.super Ljava/lang/Object;
.source "CustomerDetailActivity.java"

# interfaces
.implements Lcom/khatapulse/app/ui/TransactionAdapter$OnTxSpeakListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CustomerDetailActivity;->bindViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/CustomerDetailActivity;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CustomerDetailActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 134
    iput-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$1;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSpeakTransaction(Lcom/khatapulse/app/model/Transaction;)V
    .locals 2

    .line 137
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$1;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$000(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/model/Customer;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 138
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity$1;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$100(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/tts/VoiceSpeaker;

    move-result-object v0

    iget-object v1, p0, Lcom/khatapulse/app/CustomerDetailActivity$1;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-static {v1}, Lcom/khatapulse/app/CustomerDetailActivity;->access$000(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/model/Customer;

    move-result-object v1

    iget-object v1, v1, Lcom/khatapulse/app/model/Customer;->name:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->speakSingleTransaction(Ljava/lang/String;Lcom/khatapulse/app/model/Transaction;)Ljava/lang/String;

    .line 140
    :cond_0
    return-void
.end method
