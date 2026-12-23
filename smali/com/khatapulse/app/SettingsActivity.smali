.class public Lcom/khatapulse/app/SettingsActivity;
.super Landroid/app/Activity;
.source "SettingsActivity.java"


# static fields
.field private static final MODELS:[Ljava/lang/String;

.field private static final REQ_EXPORT_CSV:I = 0x12e

.field private static final REQ_EXPORT_JSON:I = 0x12d

.field private static final REQ_IMPORT_JSON:I = 0x12f

.field private static final SPEAKER_MODE_LABELS:[Ljava/lang/String;

.field private static final SPEAKER_MODE_VALUES:[Ljava/lang/String;

.field private static final TTS_LABELS:[Ljava/lang/String;

.field private static final TTS_TAGS:[Ljava/lang/String;


# instance fields
.field private btnSetPin:Landroid/widget/TextView;

.field private cbAppLockEnabled:Landroid/widget/CheckBox;

.field private cbBiometricEnabled:Landroid/widget/CheckBox;

.field private cbConfirmBeforeSave:Landroid/widget/CheckBox;

.field private cbShowApiKey:Landroid/widget/CheckBox;

.field private db:Lcom/khatapulse/app/db/DatabaseHelper;

.field private etApiKey:Landroid/widget/EditText;

.field private final executor:Ljava/util/concurrent/ExecutorService;

.field private final mainHandler:Landroid/os/Handler;

.field private prefs:Lcom/khatapulse/app/PrefsManager;

.field private spModel:Landroid/widget/Spinner;

.field private spSpeakerMode:Landroid/widget/Spinner;

.field private spTtsLang:Landroid/widget/Spinner;

.field private speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

.field private tvTestApiResult:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 46
    const-string v0, "gemini-flash-lite-latest"

    const-string v1, "gemini-flash-latest"

    const-string v2, "gemini-3.5-flash-lite"

    const-string v3, "gemini-3.5-flash"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/khatapulse/app/SettingsActivity;->MODELS:[Ljava/lang/String;

    .line 53
    const-string v0, "Hindi (hi-IN)"

    const-string v1, "Indian English (en-IN)"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/khatapulse/app/SettingsActivity;->TTS_LABELS:[Ljava/lang/String;

    .line 57
    const-string v0, "hi-IN"

    const-string v1, "en-IN"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/khatapulse/app/SettingsActivity;->TTS_TAGS:[Ljava/lang/String;

    .line 62
    const-string v0, "Natural AI Voice - Male (Indian Hindi)"

    const-string v1, "Fast Offline Phone Voice (Hindi)"

    const-string v2, "Natural AI Voice - Female (Indian Hindi)"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/khatapulse/app/SettingsActivity;->SPEAKER_MODE_LABELS:[Ljava/lang/String;

    .line 67
    const-string v0, "AI_PUCK"

    const-string v1, "OFFLINE_TTS"

    const-string v2, "AI_KORE"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/khatapulse/app/SettingsActivity;->SPEAKER_MODE_VALUES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 40
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 76
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->executor:Ljava/util/concurrent/ExecutorService;

    .line 77
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->mainHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/khatapulse/app/SettingsActivity;)Landroid/widget/EditText;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/khatapulse/app/SettingsActivity;->etApiKey:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$100(Lcom/khatapulse/app/SettingsActivity;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/khatapulse/app/SettingsActivity;->saveSettings()V

    return-void
.end method

.method static synthetic access$200(Lcom/khatapulse/app/SettingsActivity;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/khatapulse/app/SettingsActivity;->testGeminiConnection()V

    return-void
.end method

.method static synthetic access$300(Lcom/khatapulse/app/SettingsActivity;)Lcom/khatapulse/app/tts/VoiceSpeaker;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/khatapulse/app/SettingsActivity;->speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

    return-object p0
.end method

.method static synthetic access$400(Lcom/khatapulse/app/SettingsActivity;)Lcom/khatapulse/app/PrefsManager;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/khatapulse/app/SettingsActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    return-object p0
.end method

.method static synthetic access$500(Lcom/khatapulse/app/SettingsActivity;Z)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lcom/khatapulse/app/SettingsActivity;->showSetPinDialog(Z)V

    return-void
.end method

.method static synthetic access$600(Lcom/khatapulse/app/SettingsActivity;)Landroid/widget/CheckBox;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/khatapulse/app/SettingsActivity;->cbAppLockEnabled:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic access$700(Lcom/khatapulse/app/SettingsActivity;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/khatapulse/app/SettingsActivity;->updatePinButtonLabel()V

    return-void
.end method

.method static synthetic access$800(Lcom/khatapulse/app/SettingsActivity;)Landroid/widget/TextView;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/khatapulse/app/SettingsActivity;->tvTestApiResult:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$900(Lcom/khatapulse/app/SettingsActivity;)Landroid/os/Handler;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/khatapulse/app/SettingsActivity;->mainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method private bindViews()V
    .locals 3

    .line 118
    const v0, 0x7f030028

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->etApiKey:Landroid/widget/EditText;

    .line 119
    const v0, 0x7f030023

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->cbShowApiKey:Landroid/widget/CheckBox;

    .line 120
    const v0, 0x7f030038

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->spModel:Landroid/widget/Spinner;

    .line 121
    const v0, 0x7f030021

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->cbConfirmBeforeSave:Landroid/widget/CheckBox;

    .line 122
    const v0, 0x7f03004c

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->tvTestApiResult:Landroid/widget/TextView;

    .line 123
    const v0, 0x7f030039

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->spSpeakerMode:Landroid/widget/Spinner;

    .line 124
    const v0, 0x7f03003a

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->spTtsLang:Landroid/widget/Spinner;

    .line 125
    const v0, 0x7f03001f

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->cbAppLockEnabled:Landroid/widget/CheckBox;

    .line 126
    const v0, 0x7f030020

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->cbBiometricEnabled:Landroid/widget/CheckBox;

    .line 127
    const v0, 0x7f03000f

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->btnSetPin:Landroid/widget/TextView;

    .line 129
    new-instance v0, Landroid/widget/ArrayAdapter;

    sget-object v1, Lcom/khatapulse/app/SettingsActivity;->MODELS:[Ljava/lang/String;

    const v2, 0x1090009

    invoke-direct {v0, p0, v2, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 131
    iget-object v1, p0, Lcom/khatapulse/app/SettingsActivity;->spModel:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 133
    new-instance v0, Landroid/widget/ArrayAdapter;

    sget-object v1, Lcom/khatapulse/app/SettingsActivity;->SPEAKER_MODE_LABELS:[Ljava/lang/String;

    invoke-direct {v0, p0, v2, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 135
    iget-object v1, p0, Lcom/khatapulse/app/SettingsActivity;->spSpeakerMode:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 137
    new-instance v0, Landroid/widget/ArrayAdapter;

    sget-object v1, Lcom/khatapulse/app/SettingsActivity;->TTS_LABELS:[Ljava/lang/String;

    invoke-direct {v0, p0, v2, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 139
    iget-object v1, p0, Lcom/khatapulse/app/SettingsActivity;->spTtsLang:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 140
    return-void
.end method

.method private loadValues()V
    .locals 4

    .line 143
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->etApiKey:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/khatapulse/app/SettingsActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-virtual {v1}, Lcom/khatapulse/app/PrefsManager;->getApiKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 144
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->cbConfirmBeforeSave:Landroid/widget/CheckBox;

    iget-object v1, p0, Lcom/khatapulse/app/SettingsActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-virtual {v1}, Lcom/khatapulse/app/PrefsManager;->isConfirmBeforeSave()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 145
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->cbAppLockEnabled:Landroid/widget/CheckBox;

    iget-object v1, p0, Lcom/khatapulse/app/SettingsActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-virtual {v1}, Lcom/khatapulse/app/PrefsManager;->isAppLockEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 146
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->cbBiometricEnabled:Landroid/widget/CheckBox;

    iget-object v1, p0, Lcom/khatapulse/app/SettingsActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-virtual {v1}, Lcom/khatapulse/app/PrefsManager;->isBiometricEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 147
    invoke-direct {p0}, Lcom/khatapulse/app/SettingsActivity;->updatePinButtonLabel()V

    .line 149
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-virtual {v0}, Lcom/khatapulse/app/PrefsManager;->getModel()Ljava/lang/String;

    move-result-object v0

    .line 150
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    sget-object v3, Lcom/khatapulse/app/SettingsActivity;->MODELS:[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_1

    .line 151
    sget-object v3, Lcom/khatapulse/app/SettingsActivity;->MODELS:[Ljava/lang/String;

    aget-object v3, v3, v2

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 152
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->spModel:Landroid/widget/Spinner;

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 153
    goto :goto_1

    .line 150
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 157
    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-virtual {v0}, Lcom/khatapulse/app/PrefsManager;->getSpeakerMode()Ljava/lang/String;

    move-result-object v0

    .line 158
    move v2, v1

    :goto_2
    sget-object v3, Lcom/khatapulse/app/SettingsActivity;->SPEAKER_MODE_VALUES:[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_3

    .line 159
    sget-object v3, Lcom/khatapulse/app/SettingsActivity;->SPEAKER_MODE_VALUES:[Ljava/lang/String;

    aget-object v3, v3, v2

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 160
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->spSpeakerMode:Landroid/widget/Spinner;

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 161
    goto :goto_3

    .line 158
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 165
    :cond_3
    :goto_3
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-virtual {v0}, Lcom/khatapulse/app/PrefsManager;->getTtsLang()Ljava/lang/String;

    move-result-object v0

    .line 166
    nop

    :goto_4
    sget-object v2, Lcom/khatapulse/app/SettingsActivity;->TTS_TAGS:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_5

    .line 167
    sget-object v2, Lcom/khatapulse/app/SettingsActivity;->TTS_TAGS:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 168
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->spTtsLang:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 169
    goto :goto_5

    .line 166
    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 172
    :cond_5
    :goto_5
    return-void
.end method

.method private restoreJsonFromUri(Landroid/net/Uri;)V
    .locals 6

    .line 423
    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p0}, Lcom/khatapulse/app/SettingsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    .line 424
    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 425
    const-string p1, "File khuli nahi."

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 426
    return-void

    .line 428
    :cond_0
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 429
    const/16 v3, 0x1000

    new-array v3, v3, [B

    .line 431
    :goto_0
    invoke-virtual {p1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_1

    .line 432
    invoke-virtual {v2, v3, v1, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 434
    :cond_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 435
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 436
    iget-object v1, p0, Lcom/khatapulse/app/SettingsActivity;->db:Lcom/khatapulse/app/db/DatabaseHelper;

    invoke-virtual {v1, p1}, Lcom/khatapulse/app/db/DatabaseHelper;->importBackupJson(Ljava/lang/String;)I

    move-result p1

    .line 437
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Restore ho gaya! Total "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " entries wapas aa gayi."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 439
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 442
    goto :goto_1

    .line 440
    :catch_0
    move-exception p1

    .line 441
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Restore error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 443
    :goto_1
    return-void
.end method

.method private saveSettings()V
    .locals 3

    .line 290
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    iget-object v1, p0, Lcom/khatapulse/app/SettingsActivity;->etApiKey:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/khatapulse/app/PrefsManager;->setApiKey(Ljava/lang/String;)V

    .line 291
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    sget-object v1, Lcom/khatapulse/app/SettingsActivity;->MODELS:[Ljava/lang/String;

    iget-object v2, p0, Lcom/khatapulse/app/SettingsActivity;->spModel:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v2

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/khatapulse/app/PrefsManager;->setModel(Ljava/lang/String;)V

    .line 292
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    iget-object v1, p0, Lcom/khatapulse/app/SettingsActivity;->cbConfirmBeforeSave:Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/khatapulse/app/PrefsManager;->setConfirmBeforeSave(Z)V

    .line 293
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    sget-object v1, Lcom/khatapulse/app/SettingsActivity;->SPEAKER_MODE_VALUES:[Ljava/lang/String;

    iget-object v2, p0, Lcom/khatapulse/app/SettingsActivity;->spSpeakerMode:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v2

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/khatapulse/app/PrefsManager;->setSpeakerMode(Ljava/lang/String;)V

    .line 294
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    sget-object v1, Lcom/khatapulse/app/SettingsActivity;->TTS_TAGS:[Ljava/lang/String;

    iget-object v2, p0, Lcom/khatapulse/app/SettingsActivity;->spTtsLang:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v2

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/khatapulse/app/PrefsManager;->setTtsLang(Ljava/lang/String;)V

    .line 295
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    iget-object v1, p0, Lcom/khatapulse/app/SettingsActivity;->cbBiometricEnabled:Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/khatapulse/app/PrefsManager;->setBiometricEnabled(Z)V

    .line 296
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->cbAppLockEnabled:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-virtual {v0}, Lcom/khatapulse/app/PrefsManager;->getAppLockPin()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 297
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/khatapulse/app/PrefsManager;->setAppLockEnabled(Z)V

    goto :goto_0

    .line 298
    :cond_0
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->cbAppLockEnabled:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    if-nez v0, :cond_1

    .line 299
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/khatapulse/app/PrefsManager;->setAppLockEnabled(Z)V

    .line 301
    :cond_1
    :goto_0
    return-void
.end method

.method private setupListeners()V
    .locals 2

    .line 175
    const v0, 0x7f030011

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/khatapulse/app/SettingsActivity$1;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/SettingsActivity$1;-><init>(Lcom/khatapulse/app/SettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 182
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->cbShowApiKey:Landroid/widget/CheckBox;

    new-instance v1, Lcom/khatapulse/app/SettingsActivity$2;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/SettingsActivity$2;-><init>(Lcom/khatapulse/app/SettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 195
    const v0, 0x7f03000e

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/khatapulse/app/SettingsActivity$3;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/SettingsActivity$3;-><init>(Lcom/khatapulse/app/SettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 203
    const v0, 0x7f030017

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/khatapulse/app/SettingsActivity$4;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/SettingsActivity$4;-><init>(Lcom/khatapulse/app/SettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 211
    const v0, 0x7f030018

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/khatapulse/app/SettingsActivity$5;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/SettingsActivity$5;-><init>(Lcom/khatapulse/app/SettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 219
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->cbAppLockEnabled:Landroid/widget/CheckBox;

    new-instance v1, Lcom/khatapulse/app/SettingsActivity$6;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/SettingsActivity$6;-><init>(Lcom/khatapulse/app/SettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 230
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->cbBiometricEnabled:Landroid/widget/CheckBox;

    new-instance v1, Lcom/khatapulse/app/SettingsActivity$7;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/SettingsActivity$7;-><init>(Lcom/khatapulse/app/SettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 237
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->btnSetPin:Landroid/widget/TextView;

    new-instance v1, Lcom/khatapulse/app/SettingsActivity$8;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/SettingsActivity$8;-><init>(Lcom/khatapulse/app/SettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 244
    const v0, 0x7f03000b

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/khatapulse/app/SettingsActivity$9;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/SettingsActivity$9;-><init>(Lcom/khatapulse/app/SettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 256
    const v0, 0x7f03000a

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/khatapulse/app/SettingsActivity$10;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/SettingsActivity$10;-><init>(Lcom/khatapulse/app/SettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 268
    const v0, 0x7f03000c

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/khatapulse/app/SettingsActivity$11;

    invoke-direct {v1, p0}, Lcom/khatapulse/app/SettingsActivity$11;-><init>(Lcom/khatapulse/app/SettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 287
    return-void
.end method

.method private showSetPinDialog(Z)V
    .locals 4

    .line 312
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 313
    const-string v1, "4-digit PIN daalein (jaise: 1234)"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 314
    const/16 v1, 0x12

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 315
    const/4 v1, 0x1

    new-array v1, v1, [Landroid/text/InputFilter;

    new-instance v2, Landroid/text/InputFilter$LengthFilter;

    const/4 v3, 0x4

    invoke-direct {v2, v3}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 316
    const/16 v1, 0x28

    const/16 v2, 0x20

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 318
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 319
    const-string v2, "4-Digit PIN Set Karein"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 320
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/khatapulse/app/SettingsActivity$13;

    invoke-direct {v2, p0, v0, p1}, Lcom/khatapulse/app/SettingsActivity$13;-><init>(Lcom/khatapulse/app/SettingsActivity;Landroid/widget/EditText;Z)V

    .line 321
    const-string v0, "Save PIN"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/khatapulse/app/SettingsActivity$12;

    invoke-direct {v1, p0, p1}, Lcom/khatapulse/app/SettingsActivity$12;-><init>(Lcom/khatapulse/app/SettingsActivity;Z)V

    .line 344
    const-string p1, "Cancel"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 352
    invoke-virtual {p1, v3}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 353
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 354
    return-void
.end method

.method private testGeminiConnection()V
    .locals 4

    .line 357
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->etApiKey:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 358
    sget-object v1, Lcom/khatapulse/app/SettingsActivity;->MODELS:[Ljava/lang/String;

    iget-object v2, p0, Lcom/khatapulse/app/SettingsActivity;->spModel:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v2

    if-gez v2, :cond_model_ok

    const/4 v2, 0x0

    :cond_model_ok
    aget-object v1, v1, v2

    .line 359
    iget-object v2, p0, Lcom/khatapulse/app/SettingsActivity;->tvTestApiResult:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 360
    iget-object v2, p0, Lcom/khatapulse/app/SettingsActivity;->tvTestApiResult:Landroid/widget/TextView;

    const v3, 0x7f010010

    invoke-virtual {p0, v3}, Lcom/khatapulse/app/SettingsActivity;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 361
    iget-object v2, p0, Lcom/khatapulse/app/SettingsActivity;->tvTestApiResult:Landroid/widget/TextView;

    const-string v3, "Testing Gemini API..."

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 363
    iget-object v2, p0, Lcom/khatapulse/app/SettingsActivity;->executor:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/khatapulse/app/SettingsActivity$14;

    invoke-direct {v3, p0, v0, v1}, Lcom/khatapulse/app/SettingsActivity$14;-><init>(Lcom/khatapulse/app/SettingsActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 386
    return-void
.end method

.method private updatePinButtonLabel()V
    .locals 2

    .line 304
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-virtual {v0}, Lcom/khatapulse/app/PrefsManager;->getAppLockPin()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    .line 307
    iget-object v1, p0, Lcom/khatapulse/app/SettingsActivity;->btnSetPin:Landroid/widget/TextView;

    .line 304
    if-eqz v0, :cond_0

    .line 305
    const-string v0, "4-Digit PIN Set Karein"

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 307
    :cond_0
    const-string v0, "4-Digit PIN Change Karein (PIN Set Hai)"

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 309
    :goto_0
    return-void
.end method

.method private writeTextToUri(Landroid/net/Uri;Z)V
    .locals 3

    .line 406
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->db:Lcom/khatapulse/app/db/DatabaseHelper;

    const/4 v1, 0x1

    if-eqz p2, :cond_0

    :try_start_0
    invoke-virtual {v0}, Lcom/khatapulse/app/db/DatabaseHelper;->exportBackupJson()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/khatapulse/app/db/DatabaseHelper;->exportCsv()Ljava/lang/String;

    move-result-object v0

    .line 407
    :goto_0
    invoke-virtual {p0}, Lcom/khatapulse/app/SettingsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p1

    .line 408
    if-eqz p1, :cond_2

    .line 409
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 410
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 411
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    .line 412
    nop

    .line 413
    if-eqz p2, :cond_1

    const-string p1, "JSON Backup save ho gaya!"

    goto :goto_1

    :cond_1
    const-string p1, "CSV Excel file save ho gayi!"

    .line 412
    :goto_1
    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 414
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 418
    :cond_2
    goto :goto_2

    .line 416
    :catch_0
    move-exception p1

    .line 417
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Save error: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 419
    :goto_2
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 390
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 391
    const/4 v0, -0x1

    if-ne p2, v0, :cond_4

    if-eqz p3, :cond_4

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_0

    goto :goto_1

    .line 394
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    .line 395
    const/16 p3, 0x12d

    if-ne p1, p3, :cond_1

    .line 396
    const/4 p1, 0x1

    invoke-direct {p0, p2, p1}, Lcom/khatapulse/app/SettingsActivity;->writeTextToUri(Landroid/net/Uri;Z)V

    goto :goto_0

    .line 397
    :cond_1
    const/16 p3, 0x12e

    if-ne p1, p3, :cond_2

    .line 398
    const/4 p1, 0x0

    invoke-direct {p0, p2, p1}, Lcom/khatapulse/app/SettingsActivity;->writeTextToUri(Landroid/net/Uri;Z)V

    goto :goto_0

    .line 399
    :cond_2
    const/16 p3, 0x12f

    if-ne p1, p3, :cond_3

    .line 400
    invoke-direct {p0, p2}, Lcom/khatapulse/app/SettingsActivity;->restoreJsonFromUri(Landroid/net/Uri;)V

    .line 402
    :cond_3
    :goto_0
    return-void

    .line 392
    :cond_4
    :goto_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 92
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 93
    const p1, 0x7f040003

    invoke-virtual {p0, p1}, Lcom/khatapulse/app/SettingsActivity;->setContentView(I)V

    .line 94
    nop

    .line 96
    const p1, 0x7f030030

    invoke-virtual {p0, p1}, Lcom/khatapulse/app/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 97
    const v0, 0x7f030037

    invoke-virtual {p0, v0}, Lcom/khatapulse/app/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 94
    invoke-static {p0, p1, v0}, Lcom/khatapulse/app/ui/UiInsetsHelper;->applyEdgeToEdgeInsets(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;)V

    .line 99
    new-instance p1, Lcom/khatapulse/app/PrefsManager;

    invoke-direct {p1, p0}, Lcom/khatapulse/app/PrefsManager;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/khatapulse/app/SettingsActivity;->prefs:Lcom/khatapulse/app/PrefsManager;

    .line 100
    invoke-static {p0}, Lcom/khatapulse/app/db/DatabaseHelper;->getInstance(Landroid/content/Context;)Lcom/khatapulse/app/db/DatabaseHelper;

    move-result-object p1

    iput-object p1, p0, Lcom/khatapulse/app/SettingsActivity;->db:Lcom/khatapulse/app/db/DatabaseHelper;

    .line 101
    new-instance p1, Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-direct {p1, p0}, Lcom/khatapulse/app/tts/VoiceSpeaker;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/khatapulse/app/SettingsActivity;->speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

    .line 103
    invoke-direct {p0}, Lcom/khatapulse/app/SettingsActivity;->bindViews()V

    .line 104
    invoke-direct {p0}, Lcom/khatapulse/app/SettingsActivity;->loadValues()V

    .line 105
    invoke-direct {p0}, Lcom/khatapulse/app/SettingsActivity;->setupListeners()V

    .line 106
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 110
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 111
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

    if-eqz v0, :cond_0

    .line 112
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->speaker:Lcom/khatapulse/app/tts/VoiceSpeaker;

    invoke-virtual {v0}, Lcom/khatapulse/app/tts/VoiceSpeaker;->shutdown()V

    .line 114
    :cond_0
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 115
    return-void
.end method

.method protected onResume()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-static {p0}, Lcom/khatapulse/app/LockSecurityHelper;->applyFlagSecure(Landroid/app/Activity;)V

    invoke-static {p0}, Lcom/khatapulse/app/LockSecurityHelper;->launchLockIfNeeded(Landroid/app/Activity;)Z

    return-void
.end method
