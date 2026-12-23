.class public Lcom/khatapulse/app/CustomerDetailActivity;
.super Landroid/app/Activity;
.source "CustomerDetailActivity.java"


# static fields
.field private static final EPSILON:D = 0.005

.field public static final EXTRA_CUSTOMER_ID:Ljava/lang/String; = "customer_id"

.field private static final REQ_MIC_DETAIL:I = 0xca


# instance fields
.field private adapter:Lcom/khatapulse/app/ui/TransactionAdapter;

.field private btnDetailCancelVoice:Landroid/widget/TextView;

.field private btnDetailVoice:Landroid/widget/LinearLayout;

.field private currentTransactions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/khatapulse/app/model/Transaction;",
            ">;"
        }
    .end annotation
.end field

.field private customer:Lcom/khatapulse/app/model/Customer;

.field private customerId:J

.field private db:Lcom/khatapulse/app/db/DatabaseHelper;

.field private final executor:Ljava/util/concurrent/ExecutorService;

.field private isProcessingAi:Z

.field private ivDetailMicIcon:Landroid/widget/ImageView;

.field private llDetailVoiceStatus:Landroid/widget/LinearLayout;

.field private lvTransactions:Landroid/widget/ListView;

.field private final mainHandler:Landroid/os/Handler;

.field private prefs:Lcom/khatapulse/app/PrefsManager;

.field private recorder:Lcom/khatapulse/app/ai/AudioRecorderHelper;

.field private speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

.field private tvDetailBalance:Landroid/widget/TextView;

.field private tvDetailBalanceLabel:Landroid/widget/TextView;

.field private tvDetailEmpty:Landroid/widget/TextView;

.field private tvDetailMeta:Landroid/widget/TextView;

.field private tvDetailName:Landroid/widget/TextView;

.field private tvDetailVoiceBtn:Landroid/widget/TextView;

.field private tvDetailVoiceText:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 42
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 56
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->executor:Ljava/util/concurrent/ExecutorService;

    .line 57
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->mainHandler:Landroid/os/Handler;

    .line 74
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->isProcessingAi:Z

    return-void
.end method

.method static synthetic access$000(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/model/Customer;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    return-object p0
.end method

.method static synthetic access$100(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/tts/VoiceSpeaker;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/khatapulse/app/CustomerDetailActivity;Ljava/lang/String;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Lcom/khatapulse/app/CustomerDetailActivity;->openManualDialog(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/khatapulse/app/CustomerDetailActivity;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/khatapulse/app/CustomerDetailActivity;->handleVoiceTap()V

    return-void
.end method

.method static synthetic access$1200(Lcom/khatapulse/app/CustomerDetailActivity;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/khatapulse/app/CustomerDetailActivity;->resetVoiceUi()V

    return-void
.end method

.method static synthetic access$1300(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/ui/TransactionAdapter;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->adapter:Lcom/khatapulse/app/ui/TransactionAdapter;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/khatapulse/app/CustomerDetailActivity;Lcom/khatapulse/app/model/Transaction;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Lcom/khatapulse/app/CustomerDetailActivity;->showTransactionActionDialog(Lcom/khatapulse/app/model/Transaction;)V

    return-void
.end method

.method static synthetic access$1500(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/db/DatabaseHelper;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->db:Lcom/khatapulse/app/db/DatabaseHelper;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/khatapulse/app/CustomerDetailActivity;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/khatapulse/app/CustomerDetailActivity;->loadCustomerData()V

    return-void
.end method

.method static synthetic access$1700(Lcom/khatapulse/app/CustomerDetailActivity;)J
    .locals 2

    .line 42
    iget-wide v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customerId:J

    return-wide v0
.end method

.method static synthetic access$1702(Lcom/khatapulse/app/CustomerDetailActivity;J)J
    .locals 0

    .line 42
    iput-wide p1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customerId:J

    return-wide p1
.end method

.method static synthetic access$1800(Lcom/khatapulse/app/CustomerDetailActivity;[B)V
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Lcom/khatapulse/app/CustomerDetailActivity;->sendAudioToGemini([B)V

    return-void
.end method

.method static synthetic access$1900(Lcom/khatapulse/app/CustomerDetailActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->btnDetailVoice:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$200(Lcom/khatapulse/app/CustomerDetailActivity;)Ljava/util/List;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->currentTransactions:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/khatapulse/app/CustomerDetailActivity;Lcom/khatapulse/app/model/ParsedVoiceResult;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Lcom/khatapulse/app/CustomerDetailActivity;->handleParsedResult(Lcom/khatapulse/app/model/ParsedVoiceResult;)V

    return-void
.end method

.method static synthetic access$2100(Lcom/khatapulse/app/CustomerDetailActivity;)Landroid/os/Handler;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->mainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$300(Lcom/khatapulse/app/CustomerDetailActivity;)Lcom/khatapulse/app/ai/AudioRecorderHelper;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->recorder:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    return-object p0
.end method

.method static synthetic access$400(Lcom/khatapulse/app/CustomerDetailActivity;)Z
    .locals 0

    .line 42
    iget-boolean p0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->isProcessingAi:Z

    return p0
.end method

.method static synthetic access$402(Lcom/khatapulse/app/CustomerDetailActivity;Z)Z
    .locals 0

    .line 42
    iput-boolean p1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->isProcessingAi:Z

    return p1
.end method

.method static synthetic access$500(Lcom/khatapulse/app/CustomerDetailActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->llDetailVoiceStatus:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$600(Lcom/khatapulse/app/CustomerDetailActivity;)Landroid/widget/TextView;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->tvDetailVoiceText:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$700(Lcom/khatapulse/app/CustomerDetailActivity;)Landroid/widget/TextView;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->btnDetailCancelVoice:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$800(Lcom/khatapulse/app/CustomerDetailActivity;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/khatapulse/app/CustomerDetailActivity;->showEditCustomerDialog()V

    return-void
.end method

.method static synthetic access$900(Lcom/khatapulse/app/CustomerDetailActivity;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/khatapulse/app/CustomerDetailActivity;->confirmDeleteCustomer()V

    return-void
.end method

.method private bindViews()V
    .locals 2

    .line 120
    const v0, 0x7f030043

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/CustomerDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->tvDetailName:Landroid/widget/TextView;

    .line 121
    const v0, 0x7f030042

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/CustomerDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->tvDetailMeta:Landroid/widget/TextView;

    .line 122
    const v0, 0x7f030040

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/CustomerDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->tvDetailBalanceLabel:Landroid/widget/TextView;

    .line 123
    const v0, 0x7f03003f

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/CustomerDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->tvDetailBalance:Landroid/widget/TextView;

    .line 124
    const v0, 0x7f030036

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/CustomerDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->lvTransactions:Landroid/widget/ListView;

    .line 125
    const v0, 0x7f030041

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/CustomerDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->tvDetailEmpty:Landroid/widget/TextView;

    .line 127
    const v0, 0x7f030033

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/CustomerDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->llDetailVoiceStatus:Landroid/widget/LinearLayout;

    .line 128
    const v0, 0x7f030045

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/CustomerDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->tvDetailVoiceText:Landroid/widget/TextView;

    .line 129
    const v0, 0x7f030007

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/CustomerDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->btnDetailCancelVoice:Landroid/widget/TextView;

    .line 130
    const v0, 0x7f030008

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/CustomerDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->btnDetailVoice:Landroid/widget/LinearLayout;

    .line 131
    const v0, 0x7f030031

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/CustomerDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->ivDetailMicIcon:Landroid/widget/ImageView;

    .line 132
    const v0, 0x7f030044

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/CustomerDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->tvDetailVoiceBtn:Landroid/widget/TextView;

    .line 134
    new-instance v0, Lcom/khatapulse/app/ui/TransactionAdapter;

    new-instance v1, Lcom/khatapulse/app/CustomerDetailActivity$1;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/CustomerDetailActivity$1;-><init>(Lcom/khatapulse/app/CustomerDetailActivity;)V

    invoke-direct {v0, p0, v1}, Lcom/khatapulse/app/ui/TransactionAdapter;-><init>(Landroid/content/Context;Lcom/khatapulse/app/ui/TransactionAdapter$OnTxSpeakListener;)V

    iput-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->adapter:Lcom/khatapulse/app/ui/TransactionAdapter;

    .line 142
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->lvTransactions:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->adapter:Lcom/khatapulse/app/ui/TransactionAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 143
    return-void
.end method

.method private confirmDeleteCustomer()V
    .locals 3

    .line 419
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    if-nez v0, :cond_0

    .line 420
    return-void

    .line 422
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    iget-object v2, v2, Lcom/khatapulse/app/model/Customer;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ko Delete Karein?"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 423
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Isse "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    iget-object v2, v2, Lcom/khatapulse/app/model/Customer;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ki saari entries permanently delete ho jaayengi."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 424
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/khatapulse/app/CustomerDetailActivity$16;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/CustomerDetailActivity$16;-><init>(Lcom/khatapulse/app/CustomerDetailActivity;)V

    .line 425
    const-string v2, "Haan, Delete Karein"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 432
    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 433
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 434
    return-void
.end method

.method private handleParsedResult(Lcom/khatapulse/app/model/ParsedVoiceResult;)V
    .locals 13

    .line 558
    const-string v0, "SHARE_WHATSAPP"

    iget-object v1, p1, Lcom/khatapulse/app/model/ParsedVoiceResult;->intent:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 559
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    if-eqz p1, :cond_0

    .line 560
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->currentTransactions:Ljava/util/List;

    invoke-static {p0, p1, v0}, Lcom/khatapulse/app/ui/WhatsAppShareHelper;->shareCustomerLedger(Landroid/content/Context;Lcom/khatapulse/app/model/Customer;Ljava/util/List;)V

    .line 562
    :cond_0
    return-void

    .line 564
    :cond_1
    const-string v0, "QUERY_BALANCE"

    iget-object v1, p1, Lcom/khatapulse/app/model/ParsedVoiceResult;->intent:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 565
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    iget-object v1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->currentTransactions:Ljava/util/List;

    invoke-virtual {p1, v0, v1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->speakCustomerLedger(Lcom/khatapulse/app/model/Customer;Ljava/util/List;)Ljava/lang/String;

    .line 566
    return-void

    .line 568
    :cond_2
    iget-boolean v0, p1, Lcom/khatapulse/app/model/ParsedVoiceResult;->clarificationNeeded:Z

    if-nez v0, :cond_6

    iget-object v0, p1, Lcom/khatapulse/app/model/ParsedVoiceResult;->entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    .line 577
    :cond_3
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->db:Lcom/khatapulse/app/db/DatabaseHelper;

    iget-object v1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-static {p0, v0, v1, p1}, Lcom/khatapulse/app/DetailQueueHelper;->handleParsedEntries(Lcom/khatapulse/app/CustomerDetailActivity;Lcom/khatapulse/app/db/DatabaseHelper;Lcom/khatapulse/app/PrefsManager;Lcom/khatapulse/app/model/ParsedVoiceResult;)V

    .line 613
    return-void

    .line 569
    :cond_6
    :goto_0
    nop

    .line 570
    iget-object v0, p1, Lcom/khatapulse/app/model/ParsedVoiceResult;->clarificationMessage:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 571
    const-string p1, "Awaaz saaf nahi aayi, dobara bolein."

    goto :goto_1

    .line 572
    :cond_7
    iget-object p1, p1, Lcom/khatapulse/app/model/ParsedVoiceResult;->clarificationMessage:Ljava/lang/String;

    :goto_1
    nop

    .line 569
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 573
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 574
    return-void
.end method

.method private handleVoiceTap()V
    .locals 2

    .line 437
    iget-boolean v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->isProcessingAi:Z

    if-eqz v0, :cond_0

    .line 438
    return-void

    .line 440
    :cond_0
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->recorder:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    invoke-virtual {v0}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->isRecording()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 441
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->recorder:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    invoke-virtual {v0}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->stopAndGetWav()[B

    move-result-object v0

    .line 442
    invoke-direct {p0}, Lcom/khatapulse/app/CustomerDetailActivity;->resetVoiceUi()V

    .line 443
    if-nez v0, :cond_1

    .line 444
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->llDetailVoiceStatus:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 445
    const-string v0, "Awaaz bahut chhoti thi."

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 446
    return-void

    .line 448
    :cond_1
    invoke-direct {p0, v0}, Lcom/khatapulse/app/CustomerDetailActivity;->sendAudioToGemini([B)V

    .line 449
    return-void

    .line 452
    :cond_2
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/CustomerDetailActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_3

    .line 453
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xca

    invoke-virtual {p0, v0, v1}, Lcom/khatapulse/app/CustomerDetailActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 454
    return-void

    .line 456
    :cond_3
    invoke-direct {p0}, Lcom/khatapulse/app/CustomerDetailActivity;->startVoiceRecording()V

    .line 457
    return-void
.end method

.method private loadCustomerData()V
    .locals 4

    .line 261
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->db:Lcom/khatapulse/app/db/DatabaseHelper;

    iget-wide v1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customerId:J

    invoke-virtual {v0, v1, v2}, Lcom/khatapulse/app/db/DatabaseHelper;->getCustomerById(J)Lcom/khatapulse/app/model/Customer;

    move-result-object v0

    iput-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    .line 262
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    if-nez v0, :cond_0

    .line 263
    invoke-virtual {p0}, Lcom/khatapulse/app/CustomerDetailActivity;->finish()V

    .line 264
    return-void

    .line 266
    :cond_0
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->db:Lcom/khatapulse/app/db/DatabaseHelper;

    iget-wide v1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customerId:J

    invoke-virtual {v0, v1, v2}, Lcom/khatapulse/app/db/DatabaseHelper;->getTransactionsForCustomer(J)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->currentTransactions:Ljava/util/List;

    .line 267
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->adapter:Lcom/khatapulse/app/ui/TransactionAdapter;

    iget-object v1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->currentTransactions:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/khatapulse/app/ui/TransactionAdapter;->setItems(Ljava/util/List;)V

    .line 268
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->tvDetailEmpty:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->currentTransactions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 270
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->tvDetailName:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    iget-object v1, v1, Lcom/khatapulse/app/model/Customer;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 271
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->currentTransactions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Entries"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 272
    iget-object v1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    iget-object v1, v1, Lcom/khatapulse/app/model/Customer;->phone:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    iget-object v1, v1, Lcom/khatapulse/app/model/Customer;->phone:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 273
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    iget-object v2, v2, Lcom/khatapulse/app/model/Customer;->phone:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u2022 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 275
    :cond_2
    iget-object v1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->tvDetailMeta:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 277
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    iget-wide v0, v0, Lcom/khatapulse/app/model/Customer;->netBalance:D

    const-wide v2, 0x3f747ae147ae147bL    # 0.005

    cmpl-double v0, v0, v2

    if-lez v0, :cond_3

    .line 278
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->tvDetailBalanceLabel:Landroid/widget/TextView;

    const-string v1, "Lene Hain (You\'ll Get)"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 279
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->tvDetailBalance:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    iget-wide v1, v1, Lcom/khatapulse/app/model/Customer;->netBalance:D

    invoke-static {v1, v2}, Lcom/khatapulse/app/ui/FormatUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 280
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->tvDetailBalance:Landroid/widget/TextView;

    const v1, 0x7f010007

    invoke-virtual {p0, v1}, Lcom/khatapulse/app/CustomerDetailActivity;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 281
    :cond_3
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    iget-wide v0, v0, Lcom/khatapulse/app/model/Customer;->netBalance:D

    const-wide v2, -0x408b851eb851eb85L    # -0.005

    cmpg-double v0, v0, v2

    .line 286
    iget-object v1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->tvDetailBalanceLabel:Landroid/widget/TextView;

    .line 281
    if-gez v0, :cond_4

    .line 282
    const-string v0, "Dene Hain (You\'ll Give)"

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 283
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->tvDetailBalance:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    iget-wide v1, v1, Lcom/khatapulse/app/model/Customer;->netBalance:D

    invoke-static {v1, v2}, Lcom/khatapulse/app/ui/FormatUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 284
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->tvDetailBalance:Landroid/widget/TextView;

    const v1, 0x7f01000c

    invoke-virtual {p0, v1}, Lcom/khatapulse/app/CustomerDetailActivity;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 286
    :cond_4
    const-string v0, "Hisaab Clear Hai"

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 287
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->tvDetailBalance:Landroid/widget/TextView;

    const-string v1, "\u20b90"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 288
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->tvDetailBalance:Landroid/widget/TextView;

    const v1, 0x7f01000e

    invoke-virtual {p0, v1}, Lcom/khatapulse/app/CustomerDetailActivity;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 290
    :goto_1
    return-void
.end method

.method private openManualDialog(Ljava/lang/String;)V
    .locals 13

    .line 293
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    if-nez v0, :cond_0

    .line 294
    return-void

    .line 296
    :cond_0
    const-string v0, "GAVE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 297
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    iget-object v1, v1, Lcom/khatapulse/app/model/Customer;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ko Diye (+ Lene)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    goto :goto_0

    .line 298
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    iget-object v1, v1, Lcom/khatapulse/app/model/Customer;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ne Diye (- Mile)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    .line 300
    :goto_0
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    iget-object v3, v0, Lcom/khatapulse/app/model/Customer;->name:Ljava/lang/String;

    .line 308
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    new-instance v12, Lcom/khatapulse/app/CustomerDetailActivity$13;

    invoke-direct {v12, p0}, Lcom/khatapulse/app/CustomerDetailActivity$13;-><init>(Lcom/khatapulse/app/CustomerDetailActivity;)V

    .line 300
    const/4 v4, 0x1

    const-wide/16 v6, 0x0

    const-string v8, ""

    const-string v11, ""

    move-object v1, p0

    move-object v5, p1

    invoke-static/range {v1 .. v12}, Lcom/khatapulse/app/ui/EntryDialogHelper;->showEntryDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;DLjava/lang/String;JLjava/lang/String;Lcom/khatapulse/app/ui/EntryDialogHelper$OnEntrySavedListener;)V

    .line 321
    return-void
.end method

.method private resetVoiceUi()V
    .locals 2

    .line 509
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->btnDetailVoice:Landroid/widget/LinearLayout;

    const v1, 0x7f020003

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 510
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->ivDetailMicIcon:Landroid/widget/ImageView;

    const v1, 0x7f02000d

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 511
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->tvDetailVoiceBtn:Landroid/widget/TextView;

    const-string v1, "Bolkar"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 512
    return-void
.end method

.method private sendAudioToGemini([B)V
    .locals 8

    .line 515
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->isProcessingAi:Z

    .line 516
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->llDetailVoiceStatus:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 517
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->tvDetailVoiceText:Landroid/widget/TextView;

    const-string v2, "\u23f3 Gemini AI samajh raha hai..."

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 518
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->btnDetailCancelVoice:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 519
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->btnDetailVoice:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    .line 521
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-virtual {v0}, Lcom/khatapulse/app/PrefsManager;->getApiKey()Ljava/lang/String;

    move-result-object v3

    .line 522
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-virtual {v0}, Lcom/khatapulse/app/PrefsManager;->getModel()Ljava/lang/String;

    move-result-object v4

    .line 523
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->db:Lcom/khatapulse/app/db/DatabaseHelper;

    invoke-virtual {v0}, Lcom/khatapulse/app/db/DatabaseHelper;->getAllCustomerNames()Ljava/util/List;

    move-result-object v6

    .line 524
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    iget-object v0, v0, Lcom/khatapulse/app/model/Customer;->name:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    move-object v7, v0

    .line 526
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->executor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/khatapulse/app/CustomerDetailActivity$18;

    move-object v2, p0

    move-object v5, p1

    invoke-direct/range {v1 .. v7}, Lcom/khatapulse/app/CustomerDetailActivity$18;-><init>(Lcom/khatapulse/app/CustomerDetailActivity;Ljava/lang/String;Ljava/lang/String;[BLjava/util/List;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 555
    return-void
.end method

.method private setupListeners()V
    .locals 3

    .line 146
    const v0, 0x7f030004

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/CustomerDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/khatapulse/app/CustomerDetailActivity$2;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/CustomerDetailActivity$2;-><init>(Lcom/khatapulse/app/CustomerDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 153
    new-instance v0, Lcom/khatapulse/app/CustomerDetailActivity$3;

    invoke-direct {v0, p0}, Lcom/khatapulse/app/CustomerDetailActivity$3;-><init>(Lcom/khatapulse/app/CustomerDetailActivity;)V

    .line 161
    const v1, 0x7f030012

    invoke-virtual {p0, v1}, Lcom/khatapulse/app/CustomerDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/khatapulse/app/CustomerDetailActivity$4;

    invoke-direct {v2, p0}, Lcom/khatapulse/app/CustomerDetailActivity$4;-><init>(Lcom/khatapulse/app/CustomerDetailActivity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 170
    const v1, 0x7f030014

    invoke-virtual {p0, v1}, Lcom/khatapulse/app/CustomerDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 171
    const v1, 0x7f030013

    invoke-virtual {p0, v1}, Lcom/khatapulse/app/CustomerDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 173
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

    new-instance v1, Lcom/khatapulse/app/CustomerDetailActivity$5;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/CustomerDetailActivity$5;-><init>(Lcom/khatapulse/app/CustomerDetailActivity;)V

    invoke-virtual {v0, v1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->setListener(Lcom/khatapulse/app/tts/VoiceSpeaker$SpeechStateListener;)V

    .line 202
    const v0, 0x7f030009

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/CustomerDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/khatapulse/app/CustomerDetailActivity$6;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/CustomerDetailActivity$6;-><init>(Lcom/khatapulse/app/CustomerDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 209
    const v0, 0x7f030006

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/CustomerDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/khatapulse/app/CustomerDetailActivity$7;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/CustomerDetailActivity$7;-><init>(Lcom/khatapulse/app/CustomerDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 216
    const v0, 0x7f030002

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/CustomerDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/khatapulse/app/CustomerDetailActivity$8;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/CustomerDetailActivity$8;-><init>(Lcom/khatapulse/app/CustomerDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 223
    const v0, 0x7f030003

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/CustomerDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/khatapulse/app/CustomerDetailActivity$9;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/CustomerDetailActivity$9;-><init>(Lcom/khatapulse/app/CustomerDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 230
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->btnDetailVoice:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/khatapulse/app/CustomerDetailActivity$10;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/CustomerDetailActivity$10;-><init>(Lcom/khatapulse/app/CustomerDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 237
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->btnDetailCancelVoice:Landroid/widget/TextView;

    new-instance v1, Lcom/khatapulse/app/CustomerDetailActivity$11;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/CustomerDetailActivity$11;-><init>(Lcom/khatapulse/app/CustomerDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 251
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->lvTransactions:Landroid/widget/ListView;

    new-instance v1, Lcom/khatapulse/app/CustomerDetailActivity$12;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/CustomerDetailActivity$12;-><init>(Lcom/khatapulse/app/CustomerDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 258
    return-void
.end method

.method private showEditCustomerDialog()V
    .locals 5

    .line 380
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    if-nez v0, :cond_0

    .line 381
    return-void

    .line 383
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 384
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 385
    const/16 v1, 0x18

    const/16 v2, 0xc

    const/16 v3, 0x30

    invoke-virtual {v0, v3, v1, v3, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 387
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 388
    const-string v2, "Naam"

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/16 v2, 0x2001

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 389
    iget-object v2, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    iget-object v2, v2, Lcom/khatapulse/app/model/Customer;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 390
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 392
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 393
    const-string v3, "Phone Number (optional)"

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 394
    iget-object v3, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customer:Lcom/khatapulse/app/model/Customer;

    iget-object v3, v3, Lcom/khatapulse/app/model/Customer;->phone:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 395
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 397
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 398
    const-string v4, "Customer Details Edit"

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 399
    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v3, Lcom/khatapulse/app/CustomerDetailActivity$15;

    invoke-direct {v3, p0, v1, v2}, Lcom/khatapulse/app/CustomerDetailActivity$15;-><init>(Lcom/khatapulse/app/CustomerDetailActivity;Landroid/widget/EditText;Landroid/widget/EditText;)V

    .line 400
    const-string v1, "Save"

    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 414
    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 415
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 416
    return-void
.end method

.method private showTransactionActionDialog(Lcom/khatapulse/app/model/Transaction;)V
    .locals 5

    .line 324
    const-string v0, "Edit Karein"

    const-string v1, "Delete Karein"

    const-string v2, "\ud83d\udd0a Bolkar Suno (Read Reason & Date)"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 329
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v3, p1, Lcom/khatapulse/app/model/Transaction;->amount:D

    .line 330
    invoke-static {v3, v4}, Lcom/khatapulse/app/ui/FormatUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u2022 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p1, Lcom/khatapulse/app/model/Transaction;->entryTimestamp:J

    invoke-static {v3, v4}, Lcom/khatapulse/app/ui/FormatUtils;->formatDateTime(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/khatapulse/app/CustomerDetailActivity$14;

    invoke-direct {v2, p0, p1}, Lcom/khatapulse/app/CustomerDetailActivity$14;-><init>(Lcom/khatapulse/app/CustomerDetailActivity;Lcom/khatapulse/app/model/Transaction;)V

    .line 331
    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 376
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 377
    return-void
.end method

.method private startVoiceRecording()V
    .locals 3

    .line 469
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-virtual {v0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->stop()V

    .line 470
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-virtual {v0}, Lcom/khatapulse/app/PrefsManager;->getApiKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 471
    const-string v0, "Settings mein Gemini API key daalein."

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 472
    return-void

    .line 474
    :cond_0
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->recorder:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    new-instance v1, Lcom/khatapulse/app/CustomerDetailActivity$17;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/CustomerDetailActivity$17;-><init>(Lcom/khatapulse/app/CustomerDetailActivity;)V

    invoke-virtual {v0, v1}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->start(Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;)V

    .line 499
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->btnDetailVoice:Landroid/widget/LinearLayout;

    const v1, 0x7f020006

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 500
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->ivDetailMicIcon:Landroid/widget/ImageView;

    const v1, 0x7f020014

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 501
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->tvDetailVoiceBtn:Landroid/widget/TextView;

    const-string v1, "Stop"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 502
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->llDetailVoiceStatus:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 503
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->tvDetailVoiceText:Landroid/widget/TextView;

    const-string v2, "Bolein (jaise: 500 aur diye rashan ke liye)..."

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 504
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->btnDetailCancelVoice:Landroid/widget/TextView;

    const-string v2, "Cancel"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 505
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->btnDetailCancelVoice:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 506
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 78
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 79
    const p1, 0x7f040001

    invoke-virtual {p0, p1}, Lcom/khatapulse/app/CustomerDetailActivity;->setContentView(I)V

    .line 80
    nop

    .line 82
    const p1, 0x7f03002e

    invoke-virtual {p0, p1}, Lcom/khatapulse/app/CustomerDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 83
    const/high16 v0, 0x7f030000

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/CustomerDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 80
    invoke-static {p0, p1, v0}, Lcom/khatapulse/app/ui/UiInsetsHelper;->applyEdgeToEdgeInsets(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;)V

    .line 85
    invoke-virtual {p0}, Lcom/khatapulse/app/CustomerDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "customer_id"

    const-wide/16 v1, -0x1

    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customerId:J

    .line 86
    iget-wide v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->customerId:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-gez p1, :cond_0

    .line 87
    invoke-virtual {p0}, Lcom/khatapulse/app/CustomerDetailActivity;->finish()V

    .line 88
    return-void

    .line 91
    :cond_0
    invoke-static {p0}, Lcom/khatapulse/app/db/DatabaseHelper;->getInstance(Landroid/content/Context;)Lcom/khatapulse/app/db/DatabaseHelper;

    move-result-object p1

    iput-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->db:Lcom/khatapulse/app/db/DatabaseHelper;

    .line 92
    new-instance p1, Lcom/khatapulse/app/PrefsManager;

    invoke-direct {p1, p0}, Lcom/khatapulse/app/PrefsManager;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    .line 93
    new-instance p1, Lcom/khatapulse/app/ai/AudioRecorderHelper;

    invoke-direct {p1}, Lcom/khatapulse/app/ai/AudioRecorderHelper;-><init>()V

    iput-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->recorder:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    .line 94
    new-instance p1, Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-direct {p1, p0}, Lcom/khatapulse/app/tts/VoiceSpeaker;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity;->speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

    .line 96
    invoke-direct {p0}, Lcom/khatapulse/app/CustomerDetailActivity;->bindViews()V

    .line 97
    invoke-direct {p0}, Lcom/khatapulse/app/CustomerDetailActivity;->setupListeners()V

    invoke-static {p0}, Lcom/khatapulse/app/LockSecurityHelper;->shouldRequireLock(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_skip_load

    .line 98
    invoke-direct {p0}, Lcom/khatapulse/app/CustomerDetailActivity;->loadCustomerData()V

    :cond_skip_load
    .line 99
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 109
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 110
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->recorder:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    if-eqz v0, :cond_0

    .line 111
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->recorder:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    invoke-virtual {v0}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->cancel()V

    .line 113
    :cond_0
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

    if-eqz v0, :cond_1

    .line 114
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-virtual {v0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->shutdown()V

    .line 116
    :cond_1
    iget-object v0, p0, Lcom/khatapulse/app/CustomerDetailActivity;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 117
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 461
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 462
    const/16 p2, 0xca

    if-ne p1, p2, :cond_0

    array-length p1, p3

    if-lez p1, :cond_0

    const/4 p1, 0x0

    aget p1, p3, p1

    if-nez p1, :cond_0

    .line 464
    invoke-direct {p0}, Lcom/khatapulse/app/CustomerDetailActivity;->startVoiceRecording()V

    .line 466
    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 103
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-static {p0}, Lcom/khatapulse/app/LockSecurityHelper;->applyFlagSecure(Landroid/app/Activity;)V

    invoke-static {p0}, Lcom/khatapulse/app/LockSecurityHelper;->launchLockIfNeeded(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_unlocked

    return-void

    :cond_unlocked
    .line 104
    invoke-direct {p0}, Lcom/khatapulse/app/CustomerDetailActivity;->loadCustomerData()V

    .line 105
    return-void
.end method
