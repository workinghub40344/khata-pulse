.class public Lcom/khatapulse/app/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# static fields
.field private static final REQ_RECORD_AUDIO:I = 0x65


# instance fields
.field private adapter:Lcom/khatapulse/app/ui/CustomerAdapter;

.field private btnCancelVoice:Landroid/widget/TextView;

.field private btnManualAdd:Landroid/widget/LinearLayout;

.field private btnVoiceRecord:Landroid/widget/LinearLayout;

.field private chipAll:Landroid/widget/TextView;

.field private chipClear:Landroid/widget/TextView;

.field private chipGet:Landroid/widget/TextView;

.field private chipGive:Landroid/widget/TextView;

.field private currentFilter:I

.field private db:Lcom/khatapulse/app/db/DatabaseHelper;

.field private etSearch:Landroid/widget/EditText;

.field private final executor:Ljava/util/concurrent/ExecutorService;

.field private isProcessingAi:Z

.field private ivMicIcon:Landroid/widget/ImageView;

.field private llVoiceStatus:Landroid/widget/LinearLayout;

.field private lvCustomers:Landroid/widget/ListView;

.field private final mainHandler:Landroid/os/Handler;

.field private prefs:Lcom/khatapulse/app/PrefsManager;

.field private recorder:Lcom/khatapulse/app/ai/AudioRecorderHelper;

.field private speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

.field private tvClearSearch:Landroid/widget/TextView;

.field private tvEmpty:Landroid/widget/TextView;

.field private tvTotalGet:Landroid/widget/TextView;

.field private tvTotalGive:Landroid/widget/TextView;

.field private tvVoiceBtnLabel:Landroid/widget/TextView;

.field private tvVoiceStatusText:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 46
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 54
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/khatapulse/app/MainActivity;->executor:Ljava/util/concurrent/ExecutorService;

    .line 55
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/khatapulse/app/MainActivity;->mainHandler:Landroid/os/Handler;

    .line 74
    const/4 v0, 0x0

    iput v0, p0, Lcom/khatapulse/app/MainActivity;->currentFilter:I

    .line 75
    iput-boolean v0, p0, Lcom/khatapulse/app/MainActivity;->isProcessingAi:Z

    return-void
.end method

.method static synthetic access$000(Lcom/khatapulse/app/MainActivity;Lcom/khatapulse/app/model/Customer;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/khatapulse/app/MainActivity;->speakCustomerInfo(Lcom/khatapulse/app/model/Customer;)V

    return-void
.end method

.method static synthetic access$100(Lcom/khatapulse/app/MainActivity;)Lcom/khatapulse/app/db/DatabaseHelper;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/khatapulse/app/MainActivity;->db:Lcom/khatapulse/app/db/DatabaseHelper;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/khatapulse/app/MainActivity;)Landroid/widget/EditText;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/khatapulse/app/MainActivity;->etSearch:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/khatapulse/app/MainActivity;)Lcom/khatapulse/app/ui/CustomerAdapter;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/khatapulse/app/MainActivity;->adapter:Lcom/khatapulse/app/ui/CustomerAdapter;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/khatapulse/app/MainActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/khatapulse/app/MainActivity;->handleVoiceButtonTap()V

    return-void
.end method

.method static synthetic access$1300(Lcom/khatapulse/app/MainActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/khatapulse/app/MainActivity;->resetVoiceButtonUi()V

    return-void
.end method

.method static synthetic access$1400(Lcom/khatapulse/app/MainActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/khatapulse/app/MainActivity;->refreshLedger()V

    return-void
.end method

.method static synthetic access$1502(Lcom/khatapulse/app/MainActivity;I)I
    .locals 0

    .line 46
    iput p1, p0, Lcom/khatapulse/app/MainActivity;->currentFilter:I

    return p1
.end method

.method static synthetic access$1600(Lcom/khatapulse/app/MainActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/khatapulse/app/MainActivity;->updateChipStyles()V

    return-void
.end method

.method static synthetic access$1700(I)Ljava/lang/String;
    .locals 0

    .line 46
    invoke-static {p0}, Lcom/khatapulse/app/MainActivity;->formatTimer(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1800(Lcom/khatapulse/app/MainActivity;[B)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/khatapulse/app/MainActivity;->sendAudioToGemini([B)V

    return-void
.end method

.method static synthetic access$1900(Lcom/khatapulse/app/MainActivity;Lcom/khatapulse/app/model/ParsedVoiceResult;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/khatapulse/app/MainActivity;->onGeminiParsed(Lcom/khatapulse/app/model/ParsedVoiceResult;)V

    return-void
.end method

.method static synthetic access$200(Lcom/khatapulse/app/MainActivity;)Lcom/khatapulse/app/tts/VoiceSpeaker;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/khatapulse/app/MainActivity;->speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/khatapulse/app/MainActivity;)Landroid/os/Handler;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/khatapulse/app/MainActivity;->mainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$2100(Lcom/khatapulse/app/MainActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/khatapulse/app/MainActivity;->finishAiProcessing()V

    return-void
.end method

.method static synthetic access$2200(Lcom/khatapulse/app/MainActivity;Ljava/util/List;ILjava/lang/String;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2, p3}, Lcom/khatapulse/app/MainActivity;->showQueuedEntryConfirmation(Ljava/util/List;ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$2300(Lcom/khatapulse/app/MainActivity;)Lcom/khatapulse/app/PrefsManager;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/khatapulse/app/MainActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    return-object p0
.end method

.method static synthetic access$2400(Lcom/khatapulse/app/MainActivity;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/khatapulse/app/MainActivity;->executor:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method static synthetic access$300(Lcom/khatapulse/app/MainActivity;)Lcom/khatapulse/app/ai/AudioRecorderHelper;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/khatapulse/app/MainActivity;->recorder:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    return-object p0
.end method

.method static synthetic access$400(Lcom/khatapulse/app/MainActivity;)Z
    .locals 0

    .line 46
    iget-boolean p0, p0, Lcom/khatapulse/app/MainActivity;->isProcessingAi:Z

    return p0
.end method

.method static synthetic access$500(Lcom/khatapulse/app/MainActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/khatapulse/app/MainActivity;->llVoiceStatus:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$600(Lcom/khatapulse/app/MainActivity;)Landroid/widget/TextView;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/khatapulse/app/MainActivity;->tvVoiceStatusText:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$700(Lcom/khatapulse/app/MainActivity;)Landroid/widget/TextView;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/khatapulse/app/MainActivity;->btnCancelVoice:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$800(Lcom/khatapulse/app/MainActivity;)Landroid/widget/TextView;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/khatapulse/app/MainActivity;->tvClearSearch:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$900(Lcom/khatapulse/app/MainActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/khatapulse/app/MainActivity;->refreshCustomerRowsOnly()V

    return-void
.end method

.method private bindViews()V
    .locals 2

    .line 126
    const v0, 0x7f03004d

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/khatapulse/app/MainActivity;->tvTotalGet:Landroid/widget/TextView;

    .line 127
    const v0, 0x7f03004e

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/khatapulse/app/MainActivity;->tvTotalGive:Landroid/widget/TextView;

    .line 128
    const v0, 0x7f03002d

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/khatapulse/app/MainActivity;->etSearch:Landroid/widget/EditText;

    .line 129
    const v0, 0x7f03003d

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/khatapulse/app/MainActivity;->tvClearSearch:Landroid/widget/TextView;

    .line 130
    const v0, 0x7f030024

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/khatapulse/app/MainActivity;->chipAll:Landroid/widget/TextView;

    .line 131
    const v0, 0x7f030026

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/khatapulse/app/MainActivity;->chipGet:Landroid/widget/TextView;

    .line 132
    const v0, 0x7f030027

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/khatapulse/app/MainActivity;->chipGive:Landroid/widget/TextView;

    .line 133
    const v0, 0x7f030025

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/khatapulse/app/MainActivity;->chipClear:Landroid/widget/TextView;

    .line 134
    const v0, 0x7f030035

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/khatapulse/app/MainActivity;->lvCustomers:Landroid/widget/ListView;

    .line 135
    const v0, 0x7f030046

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/khatapulse/app/MainActivity;->tvEmpty:Landroid/widget/TextView;

    .line 137
    const v0, 0x7f030034

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/khatapulse/app/MainActivity;->llVoiceStatus:Landroid/widget/LinearLayout;

    .line 138
    const v0, 0x7f030056

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/khatapulse/app/MainActivity;->tvVoiceStatusText:Landroid/widget/TextView;

    .line 139
    const v0, 0x7f030005

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/khatapulse/app/MainActivity;->btnCancelVoice:Landroid/widget/TextView;

    .line 140
    const v0, 0x7f03001e

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/khatapulse/app/MainActivity;->btnVoiceRecord:Landroid/widget/LinearLayout;

    .line 141
    const v0, 0x7f030032

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/khatapulse/app/MainActivity;->ivMicIcon:Landroid/widget/ImageView;

    .line 142
    const v0, 0x7f030055

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/khatapulse/app/MainActivity;->tvVoiceBtnLabel:Landroid/widget/TextView;

    .line 143
    const v0, 0x7f03000d

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/khatapulse/app/MainActivity;->btnManualAdd:Landroid/widget/LinearLayout;

    .line 145
    new-instance v0, Lcom/khatapulse/app/ui/CustomerAdapter;

    new-instance v1, Lcom/khatapulse/app/MainActivity$1;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/MainActivity$1;-><init>(Lcom/khatapulse/app/MainActivity;)V

    invoke-direct {v0, p0, v1}, Lcom/khatapulse/app/ui/CustomerAdapter;-><init>(Landroid/content/Context;Lcom/khatapulse/app/ui/CustomerAdapter$OnSpeakClickListener;)V

    iput-object v0, p0, Lcom/khatapulse/app/MainActivity;->adapter:Lcom/khatapulse/app/ui/CustomerAdapter;

    .line 151
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->lvCustomers:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/khatapulse/app/MainActivity;->adapter:Lcom/khatapulse/app/ui/CustomerAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 152
    return-void
.end method

.method private chipClick(I)Landroid/view/View$OnClickListener;
    .locals 1

    .line 290
    new-instance v0, Lcom/khatapulse/app/MainActivity$11;

    invoke-direct {v0, p0, p1}, Lcom/khatapulse/app/MainActivity$11;-><init>(Lcom/khatapulse/app/MainActivity;I)V

    return-object v0
.end method

.method private finishAiProcessing()V
    .locals 2

    .line 469
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/khatapulse/app/MainActivity;->isProcessingAi:Z

    .line 470
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->btnVoiceRecord:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    .line 471
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->llVoiceStatus:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 472
    return-void
.end method

.method private static formatTimer(I)Ljava/lang/String;
    .locals 5

    .line 659
    div-int/lit8 v0, p0, 0x3c

    .line 660
    rem-int/lit8 p0, p0, 0x3c

    .line 661
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "0"

    const/16 v3, 0xa

    if-ge v0, v3, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-ge p0, v3, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_1
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    :goto_1
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private handleVoiceButtonTap()V
    .locals 2

    .line 342
    iget-boolean v0, p0, Lcom/khatapulse/app/MainActivity;->isProcessingAi:Z

    if-eqz v0, :cond_0

    .line 343
    return-void

    .line 345
    :cond_0
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->recorder:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    invoke-virtual {v0}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->isRecording()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 346
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->recorder:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    invoke-virtual {v0}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->stopAndGetWav()[B

    move-result-object v0

    .line 347
    invoke-direct {p0}, Lcom/khatapulse/app/MainActivity;->resetVoiceButtonUi()V

    .line 348
    if-nez v0, :cond_1

    .line 349
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->llVoiceStatus:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 350
    const-string v0, "Awaaz bahut chhoti thi, kripya dobara bolein."

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 351
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 352
    return-void

    .line 354
    :cond_1
    invoke-direct {p0, v0}, Lcom/khatapulse/app/MainActivity;->sendAudioToGemini([B)V

    .line 355
    return-void

    .line 358
    :cond_2
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_3

    .line 359
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x65

    invoke-virtual {p0, v0, v1}, Lcom/khatapulse/app/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 360
    return-void

    .line 362
    :cond_3
    invoke-direct {p0}, Lcom/khatapulse/app/MainActivity;->startVoiceRecording()V

    .line 363
    return-void
.end method

.method private onGeminiParsed(Lcom/khatapulse/app/model/ParsedVoiceResult;)V
    .locals 13

    .line 475
    invoke-direct {p0}, Lcom/khatapulse/app/MainActivity;->finishAiProcessing()V

    .line 477
    const-string v0, "SHARE_WHATSAPP"

    iget-object v1, p1, Lcom/khatapulse/app/model/ParsedVoiceResult;->intent:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, " \u0928\u093e\u092e \u0915\u0940 \u0915\u094b\u0908 \u090f\u0902\u091f\u094d\u0930\u0940 \u0916\u093e\u0924\u0947 \u092e\u0947\u0902 \u0928\u0939\u0940\u0902 \u092e\u093f\u0932\u0940\u0964"

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    .line 478
    iget-object p1, p1, Lcom/khatapulse/app/model/ParsedVoiceResult;->queryPerson:Ljava/lang/String;

    .line 479
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->db:Lcom/khatapulse/app/db/DatabaseHelper;

    invoke-virtual {v0, p1}, Lcom/khatapulse/app/db/DatabaseHelper;->findCustomerByName(Ljava/lang/String;)Lcom/khatapulse/app/model/Customer;

    move-result-object v0

    .line 480
    if-eqz v0, :cond_0

    .line 481
    iget-object p1, p0, Lcom/khatapulse/app/MainActivity;->db:Lcom/khatapulse/app/db/DatabaseHelper;

    iget-wide v1, v0, Lcom/khatapulse/app/model/Customer;->id:J

    .line 482
    invoke-virtual {p1, v1, v2}, Lcom/khatapulse/app/db/DatabaseHelper;->getTransactionsForCustomer(J)Ljava/util/List;

    move-result-object p1

    .line 481
    invoke-static {p0, v0, p1}, Lcom/khatapulse/app/ui/WhatsAppShareHelper;->shareCustomerLedger(Landroid/content/Context;Lcom/khatapulse/app/model/Customer;Ljava/util/List;)V

    goto :goto_2

    .line 484
    :cond_0
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 486
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 485
    :cond_2
    :goto_0
    const-string p1, "\u0915\u093f\u0938\u0915\u093e \u0939\u093f\u0938\u093e\u092c WhatsApp \u092a\u0930 \u092d\u0947\u091c\u0928\u093e \u0939\u0948, \u0928\u093e\u092e \u092c\u0924\u093e\u0907\u090f\u0964"

    .line 487
    :goto_1
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-virtual {v0, p1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->speakRaw(Ljava/lang/String;)V

    .line 488
    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 490
    :goto_2
    return-void

    .line 493
    :cond_3
    const-string v0, "QUERY_BALANCE"

    iget-object v3, p1, Lcom/khatapulse/app/model/ParsedVoiceResult;->intent:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 494
    iget-object p1, p1, Lcom/khatapulse/app/model/ParsedVoiceResult;->queryPerson:Ljava/lang/String;

    .line 495
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->db:Lcom/khatapulse/app/db/DatabaseHelper;

    invoke-virtual {v0, p1}, Lcom/khatapulse/app/db/DatabaseHelper;->findCustomerByName(Ljava/lang/String;)Lcom/khatapulse/app/model/Customer;

    move-result-object v0

    .line 496
    if-eqz v0, :cond_4

    .line 497
    invoke-direct {p0, v0}, Lcom/khatapulse/app/MainActivity;->speakCustomerInfo(Lcom/khatapulse/app/model/Customer;)V

    .line 498
    iget-object p1, p0, Lcom/khatapulse/app/MainActivity;->etSearch:Landroid/widget/EditText;

    iget-object v0, v0, Lcom/khatapulse/app/model/Customer;->name:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_5

    .line 500
    :cond_4
    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_3

    .line 502
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_4

    .line 501
    :cond_6
    :goto_3
    const-string p1, "\u0928\u093e\u092e \u0938\u092e\u091d \u0928\u0939\u0940\u0902 \u0906\u092f\u093e\u0964"

    .line 503
    :goto_4
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-virtual {v0, p1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->speakRaw(Ljava/lang/String;)V

    .line 504
    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 506
    :goto_5
    return-void

    .line 509
    :cond_7
    iget-boolean v0, p1, Lcom/khatapulse/app/model/ParsedVoiceResult;->clarificationNeeded:Z

    if-nez v0, :cond_c

    iget-object v0, p1, Lcom/khatapulse/app/model/ParsedVoiceResult;->entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    goto/16 :goto_8

    .line 522
    :cond_8
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-virtual {v0}, Lcom/khatapulse/app/PrefsManager;->isConfirmBeforeSave()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_b

    .line 523
    iget-object v0, p1, Lcom/khatapulse/app/model/ParsedVoiceResult;->entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;

    .line 524
    iget-object v3, p0, Lcom/khatapulse/app/MainActivity;->db:Lcom/khatapulse/app/db/DatabaseHelper;

    iget-object v4, v2, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->personName:Ljava/lang/String;

    iget-object v5, v2, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->direction:Ljava/lang/String;

    iget-wide v6, v2, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->amount:D

    iget-object v8, v2, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->reason:Ljava/lang/String;

    iget-wide v9, v2, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->entryTimestamp:J

    const-string v11, "VOICE"

    iget-object v12, p1, Lcom/khatapulse/app/model/ParsedVoiceResult;->spokenTranscript:Ljava/lang/String;

    invoke-virtual/range {v3 .. v12}, Lcom/khatapulse/app/db/DatabaseHelper;->addTransaction(Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;JLjava/lang/String;Ljava/lang/String;)J

    .line 526
    goto :goto_6

    .line 527
    :cond_9
    invoke-direct {p0}, Lcom/khatapulse/app/MainActivity;->refreshLedger()V

    .line 528
    iget-object p1, p1, Lcom/khatapulse/app/model/ParsedVoiceResult;->entries:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;

    .line 529
    const-string v0, "GAVE"

    iget-object v2, p1, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->direction:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const-string v0, "\u0926\u093f\u090f"

    goto :goto_7

    :cond_a
    const-string v0, "\u092e\u093f\u0932\u0947"

    .line 530
    :goto_7
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p1, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->personName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u0915\u0940 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p1, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->amount:D

    .line 531
    invoke-static {v3, v4}, Lcom/khatapulse/app/tts/HindiNumberConverter;->formatRupeesInHindi(D)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u0915\u0940 \u090f\u0902\u091f\u094d\u0930\u0940 \u0938\u0947\u0935 \u0939\u094b \u0917\u0908 \u0939\u0948\u0964"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 533
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-virtual {v0, p1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->speakRaw(Ljava/lang/String;)V

    .line 534
    const-string p1, "Entry save ho gayi!"

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 535
    return-void

    .line 538
    :cond_b
    iget-object v0, p1, Lcom/khatapulse/app/model/ParsedVoiceResult;->entries:Ljava/util/List;

    iget-object p1, p1, Lcom/khatapulse/app/model/ParsedVoiceResult;->spokenTranscript:Ljava/lang/String;

    invoke-direct {p0, v0, v1, p1}, Lcom/khatapulse/app/MainActivity;->showQueuedEntryConfirmation(Ljava/util/List;ILjava/lang/String;)V

    .line 539
    return-void

    .line 510
    :cond_c
    :goto_8
    iget-object v0, p1, Lcom/khatapulse/app/model/ParsedVoiceResult;->clarificationMessage:Ljava/lang/String;

    if-eqz v0, :cond_e

    iget-object v0, p1, Lcom/khatapulse/app/model/ParsedVoiceResult;->clarificationMessage:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_9

    .line 512
    :cond_d
    iget-object v0, p1, Lcom/khatapulse/app/model/ParsedVoiceResult;->clarificationMessage:Ljava/lang/String;

    goto :goto_a

    .line 511
    :cond_e
    :goto_9
    const-string v0, "Awaaz saaf nahi aayi. Kripya dobara bolein ya Manual button dabayein."

    .line 513
    :goto_a
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 514
    const-string v2, "Dobara Bolein"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 515
    iget-object v2, p1, Lcom/khatapulse/app/model/ParsedVoiceResult;->spokenTranscript:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_f

    .line 516
    const-string p1, ""

    goto :goto_b

    :cond_f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\n\nSuna: \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object p1, p1, Lcom/khatapulse/app/model/ParsedVoiceResult;->spokenTranscript:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "\""

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_b
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 515
    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 517
    const-string v0, "OK"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 518
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 519
    return-void
.end method

.method private refreshCustomerRowsOnly()V
    .locals 3

    .line 327
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->etSearch:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 328
    iget-object v1, p0, Lcom/khatapulse/app/MainActivity;->db:Lcom/khatapulse/app/db/DatabaseHelper;

    iget v2, p0, Lcom/khatapulse/app/MainActivity;->currentFilter:I

    invoke-virtual {v1, v0, v2}, Lcom/khatapulse/app/db/DatabaseHelper;->getCustomers(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0

    .line 329
    iget-object v1, p0, Lcom/khatapulse/app/MainActivity;->adapter:Lcom/khatapulse/app/ui/CustomerAdapter;

    invoke-virtual {v1, v0}, Lcom/khatapulse/app/ui/CustomerAdapter;->setItems(Ljava/util/List;)V

    .line 330
    iget-object v1, p0, Lcom/khatapulse/app/MainActivity;->tvEmpty:Landroid/widget/TextView;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 331
    return-void
.end method

.method private refreshLedger()V
    .locals 4

    .line 320
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->db:Lcom/khatapulse/app/db/DatabaseHelper;

    invoke-virtual {v0}, Lcom/khatapulse/app/db/DatabaseHelper;->getTotalSummary()[D

    move-result-object v0

    .line 321
    iget-object v1, p0, Lcom/khatapulse/app/MainActivity;->tvTotalGet:Landroid/widget/TextView;

    const/4 v2, 0x0

    aget-wide v2, v0, v2

    invoke-static {v2, v3}, Lcom/khatapulse/app/ui/FormatUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 322
    iget-object v1, p0, Lcom/khatapulse/app/MainActivity;->tvTotalGive:Landroid/widget/TextView;

    const/4 v2, 0x1

    aget-wide v2, v0, v2

    invoke-static {v2, v3}, Lcom/khatapulse/app/ui/FormatUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 323
    invoke-direct {p0}, Lcom/khatapulse/app/MainActivity;->refreshCustomerRowsOnly()V

    .line 324
    return-void
.end method

.method private resetVoiceButtonUi()V
    .locals 2

    .line 423
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->btnVoiceRecord:Landroid/widget/LinearLayout;

    const v1, 0x7f020003

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 424
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->ivMicIcon:Landroid/widget/ImageView;

    const v1, 0x7f02000d

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 425
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->tvVoiceBtnLabel:Landroid/widget/TextView;

    const-string v1, "Bolkar Entry Karein"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 426
    return-void
.end method

.method private sendAudioToGemini([B)V
    .locals 7

    .line 429
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/khatapulse/app/MainActivity;->isProcessingAi:Z

    .line 430
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->llVoiceStatus:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 431
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->tvVoiceStatusText:Landroid/widget/TextView;

    const-string v2, "\u23f3 Gemini AI samajh raha hai..."

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 432
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->btnCancelVoice:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 433
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->btnVoiceRecord:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    .line 435
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-virtual {v0}, Lcom/khatapulse/app/PrefsManager;->getApiKey()Ljava/lang/String;

    move-result-object v3

    .line 436
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-virtual {v0}, Lcom/khatapulse/app/PrefsManager;->getModel()Ljava/lang/String;

    move-result-object v4

    .line 437
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->db:Lcom/khatapulse/app/db/DatabaseHelper;

    invoke-virtual {v0}, Lcom/khatapulse/app/db/DatabaseHelper;->getAllCustomerNames()Ljava/util/List;

    move-result-object v6

    .line 439
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->executor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/khatapulse/app/MainActivity$13;

    move-object v2, p0

    move-object v5, p1

    invoke-direct/range {v1 .. v6}, Lcom/khatapulse/app/MainActivity$13;-><init>(Lcom/khatapulse/app/MainActivity;Ljava/lang/String;Ljava/lang/String;[BLjava/util/List;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 466
    return-void
.end method

.method private setupListeners()V
    .locals 2

    .line 155
    const v0, 0x7f030010

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    .line 156
    new-instance v1, Lcom/khatapulse/app/MainActivity$2;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/MainActivity$2;-><init>(Lcom/khatapulse/app/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 163
    const v0, 0x7f030016

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    .line 164
    new-instance v1, Lcom/khatapulse/app/MainActivity$3;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/MainActivity$3;-><init>(Lcom/khatapulse/app/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 172
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

    new-instance v1, Lcom/khatapulse/app/MainActivity$4;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/MainActivity$4;-><init>(Lcom/khatapulse/app/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/khatapulse/app/tts/VoiceSpeaker;->setListener(Lcom/khatapulse/app/tts/VoiceSpeaker$SpeechStateListener;)V

    .line 201
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->etSearch:Landroid/widget/EditText;

    new-instance v1, Lcom/khatapulse/app/MainActivity$5;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/MainActivity$5;-><init>(Lcom/khatapulse/app/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 217
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->tvClearSearch:Landroid/widget/TextView;

    new-instance v1, Lcom/khatapulse/app/MainActivity$6;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/MainActivity$6;-><init>(Lcom/khatapulse/app/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 224
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->chipAll:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/khatapulse/app/MainActivity;->chipClick(I)Landroid/view/View$OnClickListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 225
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->chipGet:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lcom/khatapulse/app/MainActivity;->chipClick(I)Landroid/view/View$OnClickListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 226
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->chipGive:Landroid/widget/TextView;

    const/4 v1, 0x2

    invoke-direct {p0, v1}, Lcom/khatapulse/app/MainActivity;->chipClick(I)Landroid/view/View$OnClickListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 227
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->chipClear:Landroid/widget/TextView;

    const/4 v1, 0x3

    invoke-direct {p0, v1}, Lcom/khatapulse/app/MainActivity;->chipClick(I)Landroid/view/View$OnClickListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 229
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->lvCustomers:Landroid/widget/ListView;

    new-instance v1, Lcom/khatapulse/app/MainActivity$7;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/MainActivity$7;-><init>(Lcom/khatapulse/app/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 239
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->btnVoiceRecord:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/khatapulse/app/MainActivity$8;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/MainActivity$8;-><init>(Lcom/khatapulse/app/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 246
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->btnCancelVoice:Landroid/widget/TextView;

    new-instance v1, Lcom/khatapulse/app/MainActivity$9;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/MainActivity$9;-><init>(Lcom/khatapulse/app/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 260
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->btnManualAdd:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/khatapulse/app/MainActivity$10;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/MainActivity$10;-><init>(Lcom/khatapulse/app/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 287
    return-void
.end method

.method private showApiKeyOnboardingDialog()V
    .locals 6

    .line 579
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 580
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 581
    const/16 v2, 0x30

    const/16 v3, 0x18

    const/16 v4, 0x8

    invoke-virtual {v0, v2, v3, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 583
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 584
    const-string v5, "Voice AI aur Natural Indian Awaaz chalane ke liye apni personal Gemini API key daalein.\n\n(Google AI Studio \u2014 aistudio.google.com \u2014 se apni free API key le sakte hain.)"

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 585
    const/high16 v5, 0x41500000    # 13.0f

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 586
    const v5, 0x7f010010

    invoke-virtual {p0, v5}, Lcom/khatapulse/app/MainActivity;->getColor(I)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 587
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 589
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 590
    const-string v5, "Gemini API Key yahan paste karein"

    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 591
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 592
    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 593
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 595
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 596
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 597
    const/4 v3, 0x4

    const/16 v5, 0xc

    invoke-virtual {v1, v3, v5, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 598
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 599
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 601
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 602
    const-string v4, "Gemini API Key Setup"

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 603
    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 604
    const-string v3, "Save & Test Karein"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 605
    const-string v3, "Baad Mein (Offline)"

    invoke-virtual {v0, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 606
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 608
    new-instance v3, Lcom/khatapulse/app/MainActivity$15;

    invoke-direct {v3, p0, v0, v2, v1}, Lcom/khatapulse/app/MainActivity$15;-><init>(Lcom/khatapulse/app/MainActivity;Landroid/app/AlertDialog;Landroid/widget/EditText;Landroid/widget/TextView;)V

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 655
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 656
    return-void
.end method

.method private showQueuedEntryConfirmation(Ljava/util/List;ILjava/lang/String;)V
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;",
            ">;I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 545
    move/from16 v0, p2

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 546
    return-void

    .line 548
    :cond_0
    invoke-interface/range {p1 .. p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;

    .line 549
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_1

    .line 550
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Entry Confirm Karein ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v3, v0, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v4, v2

    goto :goto_0

    .line 551
    :cond_1
    const-string v2, "Entry Confirm Karein"

    move-object v4, v2

    .line 553
    :goto_0
    iget-object v5, v1, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->personName:Ljava/lang/String;

    iget-object v7, v1, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->direction:Ljava/lang/String;

    iget-wide v8, v1, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->amount:D

    iget-object v10, v1, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->reason:Ljava/lang/String;

    iget-wide v11, v1, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->entryTimestamp:J

    new-instance v14, Lcom/khatapulse/app/MainActivity$14;

    move-object/from16 v1, p1

    move-object/from16 v13, p3

    invoke-direct {v14, p0, v13, v1, v0}, Lcom/khatapulse/app/MainActivity$14;-><init>(Lcom/khatapulse/app/MainActivity;Ljava/lang/String;Ljava/util/List;I)V

    const/4 v6, 0x0

    move-object v3, p0

    invoke-static/range {v3 .. v14}, Lcom/khatapulse/app/ui/EntryDialogHelper;->showEntryDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;DLjava/lang/String;JLjava/lang/String;Lcom/khatapulse/app/ui/EntryDialogHelper$OnEntrySavedListener;)V

    .line 576
    return-void
.end method

.method private speakCustomerInfo(Lcom/khatapulse/app/model/Customer;)V
    .locals 3

    .line 334
    if-nez p1, :cond_0

    .line 335
    return-void

    .line 337
    :cond_0
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->db:Lcom/khatapulse/app/db/DatabaseHelper;

    iget-wide v1, p1, Lcom/khatapulse/app/model/Customer;->id:J

    invoke-virtual {v0, v1, v2}, Lcom/khatapulse/app/db/DatabaseHelper;->getTransactionsForCustomer(J)Ljava/util/List;

    move-result-object v0

    .line 338
    iget-object v1, p0, Lcom/khatapulse/app/MainActivity;->speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-virtual {v1, p1, v0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->speakCustomerLedger(Lcom/khatapulse/app/model/Customer;Ljava/util/List;)Ljava/lang/String;

    .line 339
    return-void
.end method

.method private startVoiceRecording()V
    .locals 3

    .line 380
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-virtual {v0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->stop()V

    .line 381
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-virtual {v0}, Lcom/khatapulse/app/PrefsManager;->getApiKey()Ljava/lang/String;

    move-result-object v0

    .line 382
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 383
    invoke-direct {p0}, Lcom/khatapulse/app/MainActivity;->showApiKeyOnboardingDialog()V

    .line 384
    return-void

    .line 387
    :cond_0
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->recorder:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    new-instance v1, Lcom/khatapulse/app/MainActivity$12;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/MainActivity$12;-><init>(Lcom/khatapulse/app/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->start(Lcom/khatapulse/app/ai/AudioRecorderHelper$Callback;)V

    .line 413
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->btnVoiceRecord:Landroid/widget/LinearLayout;

    const v1, 0x7f020006

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 414
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->ivMicIcon:Landroid/widget/ImageView;

    const v1, 0x7f020014

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 415
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->tvVoiceBtnLabel:Landroid/widget/TextView;

    const-string v1, "Stop & Samjhein"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 416
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->llVoiceStatus:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 417
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->tvVoiceStatusText:Landroid/widget/TextView;

    const-string v2, "Sun rahe hain... 00:00 (Bolein...)"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 418
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->btnCancelVoice:Landroid/widget/TextView;

    const-string v2, "Cancel"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 419
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->btnCancelVoice:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 420
    return-void
.end method

.method private styleChip(Landroid/widget/TextView;Z)V
    .locals 1

    .line 308
    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 309
    const p2, 0x7f020001

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 310
    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 311
    const/4 p2, 0x1

    invoke-virtual {p1, v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    goto :goto_0

    .line 313
    :cond_0
    const p2, 0x7f020002

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 314
    const p2, 0x7f010010

    invoke-virtual {p0, p2}, Lcom/khatapulse/app/MainActivity;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 315
    const/4 p2, 0x0

    invoke-virtual {p1, v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 317
    :goto_0
    return-void
.end method

.method private updateChipStyles()V
    .locals 5

    .line 301
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->chipAll:Landroid/widget/TextView;

    iget v1, p0, Lcom/khatapulse/app/MainActivity;->currentFilter:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-direct {p0, v0, v1}, Lcom/khatapulse/app/MainActivity;->styleChip(Landroid/widget/TextView;Z)V

    .line 302
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->chipGet:Landroid/widget/TextView;

    iget v1, p0, Lcom/khatapulse/app/MainActivity;->currentFilter:I

    if-ne v1, v3, :cond_1

    move v1, v3

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-direct {p0, v0, v1}, Lcom/khatapulse/app/MainActivity;->styleChip(Landroid/widget/TextView;Z)V

    .line 303
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->chipGive:Landroid/widget/TextView;

    iget v1, p0, Lcom/khatapulse/app/MainActivity;->currentFilter:I

    const/4 v4, 0x2

    if-ne v1, v4, :cond_2

    move v1, v3

    goto :goto_2

    :cond_2
    move v1, v2

    :goto_2
    invoke-direct {p0, v0, v1}, Lcom/khatapulse/app/MainActivity;->styleChip(Landroid/widget/TextView;Z)V

    .line 304
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->chipClear:Landroid/widget/TextView;

    iget v1, p0, Lcom/khatapulse/app/MainActivity;->currentFilter:I

    const/4 v4, 0x3

    if-ne v1, v4, :cond_3

    move v2, v3

    :cond_3
    invoke-direct {p0, v0, v2}, Lcom/khatapulse/app/MainActivity;->styleChip(Landroid/widget/TextView;Z)V

    .line 305
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 79
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 80
    const p1, 0x7f040002

    invoke-virtual {p0, p1}, Lcom/khatapulse/app/MainActivity;->setContentView(I)V

    .line 81
    nop

    .line 83
    const p1, 0x7f03002f

    invoke-virtual {p0, p1}, Lcom/khatapulse/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 84
    const v0, 0x7f030001

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 81
    invoke-static {p0, p1, v0}, Lcom/khatapulse/app/ui/UiInsetsHelper;->applyEdgeToEdgeInsets(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;)V

    .line 86
    invoke-static {p0}, Lcom/khatapulse/app/db/DatabaseHelper;->getInstance(Landroid/content/Context;)Lcom/khatapulse/app/db/DatabaseHelper;

    move-result-object p1

    iput-object p1, p0, Lcom/khatapulse/app/MainActivity;->db:Lcom/khatapulse/app/db/DatabaseHelper;

    .line 87
    new-instance p1, Lcom/khatapulse/app/PrefsManager;

    invoke-direct {p1, p0}, Lcom/khatapulse/app/PrefsManager;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/khatapulse/app/MainActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    .line 88
    new-instance p1, Lcom/khatapulse/app/ai/AudioRecorderHelper;

    invoke-direct {p1}, Lcom/khatapulse/app/ai/AudioRecorderHelper;-><init>()V

    iput-object p1, p0, Lcom/khatapulse/app/MainActivity;->recorder:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    .line 89
    new-instance p1, Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-direct {p1, p0}, Lcom/khatapulse/app/tts/VoiceSpeaker;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/khatapulse/app/MainActivity;->speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

    .line 91
    invoke-direct {p0}, Lcom/khatapulse/app/MainActivity;->bindViews()V

    .line 92
    invoke-direct {p0}, Lcom/khatapulse/app/MainActivity;->setupListeners()V

    invoke-static {p0}, Lcom/khatapulse/app/pulse/PulseMainHook;->onMainCreated(Landroid/app/Activity;)V

    invoke-static {p0}, Lcom/khatapulse/app/LockSecurityHelper;->shouldRequireLock(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 93
    invoke-direct {p0}, Lcom/khatapulse/app/MainActivity;->refreshLedger()V

    .line 95
    iget-object p1, p0, Lcom/khatapulse/app/MainActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-virtual {p1}, Lcom/khatapulse/app/PrefsManager;->getApiKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 96
    invoke-direct {p0}, Lcom/khatapulse/app/MainActivity;->showApiKeyOnboardingDialog()V

    .line 98
    :cond_0
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 115
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 116
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->recorder:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    if-eqz v0, :cond_0

    .line 117
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->recorder:Lcom/khatapulse/app/ai/AudioRecorderHelper;

    invoke-virtual {v0}, Lcom/khatapulse/app/ai/AudioRecorderHelper;->cancel()V

    .line 119
    :cond_0
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

    if-eqz v0, :cond_1

    .line 120
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-virtual {v0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->shutdown()V

    .line 122
    :cond_1
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 123
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 367
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 368
    const/16 p2, 0x65

    if-ne p1, p2, :cond_1

    .line 369
    array-length p1, p3

    if-lez p1, :cond_0

    const/4 p1, 0x0

    aget p1, p3, p1

    if-nez p1, :cond_0

    .line 370
    invoke-direct {p0}, Lcom/khatapulse/app/MainActivity;->startVoiceRecording()V

    goto :goto_0

    .line 372
    :cond_0
    const-string p1, "Bolkar entry karne ke liye Mic permission zaroori hai."

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 374
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 377
    :cond_1
    :goto_0
    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 102
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-static {p0}, Lcom/khatapulse/app/LockSecurityHelper;->applyFlagSecure(Landroid/app/Activity;)V

    invoke-static {p0}, Lcom/khatapulse/app/LockSecurityHelper;->launchLockIfNeeded(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 107
    :cond_0
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

    if-eqz v0, :cond_1

    .line 108
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity;->speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-virtual {v0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->applyLanguage()V

    .line 110
    :cond_1
    invoke-direct {p0}, Lcom/khatapulse/app/MainActivity;->refreshLedger()V

    .line 111
    return-void
.end method
