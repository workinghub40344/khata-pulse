.class public final Lcom/khatapulse/app/PrefsManager;
.super Ljava/lang/Object;
.source "PrefsManager.java"


# static fields
.field public static final DEFAULT_API_KEY:Ljava/lang/String; = ""

.field public static final DEFAULT_MODEL:Ljava/lang/String; = "gemini-3.5-flash-lite"

.field public static final DEFAULT_TTS_LANG:Ljava/lang/String; = "hi-IN"

.field private static final KEY_API_KEY:Ljava/lang/String; = "gemini_api_key"

.field private static final KEY_APP_LOCK_ENABLED:Ljava/lang/String; = "app_lock_enabled"

.field private static final KEY_APP_LOCK_PIN:Ljava/lang/String; = "app_lock_pin"

.field private static final KEY_BIOMETRIC_ENABLED:Ljava/lang/String; = "biometric_enabled"

.field private static final KEY_CONFIRM_SAVE:Ljava/lang/String; = "confirm_before_save"

.field private static final KEY_MODEL:Ljava/lang/String; = "gemini_model"

.field private static final KEY_SPEAKER_MODE:Ljava/lang/String; = "speaker_voice_mode"

.field private static final KEY_TTS_LANG:Ljava/lang/String; = "tts_language"

.field private static final PREFS_NAME:Ljava/lang/String; = "udhaar_khata_prefs"

.field public static final VOICE_MODE_AI_FEMALE:Ljava/lang/String; = "AI_KORE"

.field public static final VOICE_MODE_AI_MALE:Ljava/lang/String; = "AI_PUCK"

.field public static final VOICE_MODE_OFFLINE:Ljava/lang/String; = "OFFLINE_TTS"


# instance fields
.field private final prefs:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 34
    const-string v0, "udhaar_khata_prefs"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/khatapulse/app/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    .line 35
    return-void
.end method


# virtual methods
.method public getApiKey()Ljava/lang/String;
    .locals 3

    .line 38
    iget-object v0, p0, Lcom/khatapulse/app/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "gemini_api_key"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 39
    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    :goto_0
    return-object v2
.end method

.method public getAppLockPin()Ljava/lang/String;
    .locals 3

    .line 89
    iget-object v0, p0, Lcom/khatapulse/app/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "app_lock_pin"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 90
    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object v2, v0

    :goto_0
    return-object v2
.end method

.method public getModel()Ljava/lang/String;
    .locals 3

    .line 47
    iget-object v0, p0, Lcom/khatapulse/app/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "gemini_model"

    const-string v2, "gemini-3.5-flash-lite"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 48
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    :cond_1
    :goto_0
    return-object v2
.end method

.method public getSpeakerMode()Ljava/lang/String;
    .locals 3

    .line 72
    iget-object v0, p0, Lcom/khatapulse/app/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "speaker_voice_mode"

    const-string v2, "OFFLINE_TTS"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 73
    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object v2, v0

    :goto_0
    return-object v2
.end method

.method public getTtsLang()Ljava/lang/String;
    .locals 3

    .line 64
    iget-object v0, p0, Lcom/khatapulse/app/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "tts_language"

    const-string v2, "hi-IN"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isAppLockEnabled()Z
    .locals 3

    .line 81
    iget-object v0, p0, Lcom/khatapulse/app/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "app_lock_enabled"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isBiometricEnabled()Z
    .locals 3

    .line 98
    iget-object v0, p0, Lcom/khatapulse/app/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "biometric_enabled"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isConfirmBeforeSave()Z
    .locals 3

    .line 56
    iget-object v0, p0, Lcom/khatapulse/app/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "confirm_before_save"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public setApiKey(Ljava/lang/String;)V
    .locals 2

    .line 43
    iget-object v0, p0, Lcom/khatapulse/app/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_0
    const-string v1, "gemini_api_key"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 44
    return-void
.end method

.method public setAppLockEnabled(Z)V
    .locals 2

    .line 85
    iget-object v0, p0, Lcom/khatapulse/app/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "app_lock_enabled"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 86
    return-void
.end method

.method public setAppLockPin(Ljava/lang/String;)V
    .locals 2

    .line 94
    iget-object v0, p0, Lcom/khatapulse/app/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-static {p1}, Lcom/khatapulse/app/LockSecurityHelper;->hashPinIfNeeded(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "app_lock_pin"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 95
    return-void
.end method

.method public setBiometricEnabled(Z)V
    .locals 2

    .line 102
    iget-object v0, p0, Lcom/khatapulse/app/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "biometric_enabled"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 103
    return-void
.end method

.method public setConfirmBeforeSave(Z)V
    .locals 2

    .line 60
    iget-object v0, p0, Lcom/khatapulse/app/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "confirm_before_save"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 61
    return-void
.end method

.method public setModel(Ljava/lang/String;)V
    .locals 2

    .line 52
    iget-object v0, p0, Lcom/khatapulse/app/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "gemini_model"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 53
    return-void
.end method

.method public setSpeakerMode(Ljava/lang/String;)V
    .locals 2

    .line 77
    iget-object v0, p0, Lcom/khatapulse/app/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "speaker_voice_mode"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 78
    return-void
.end method

.method public setTtsLang(Ljava/lang/String;)V
    .locals 2

    .line 68
    iget-object v0, p0, Lcom/khatapulse/app/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "tts_language"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 69
    return-void
.end method
