.class Lcom/khatapulse/app/pulse/PulseUpdateChecker$1;
.super Ljava/lang/Object;
.source "PulseUpdateChecker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/pulse/PulseUpdateChecker;->checkForUpdate(Landroid/app/Activity;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$currentVersion:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/app/Activity;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 45
    iput-object p1, p0, Lcom/khatapulse/app/pulse/PulseUpdateChecker$1;->val$currentVersion:Ljava/lang/String;

    iput-object p2, p0, Lcom/khatapulse/app/pulse/PulseUpdateChecker$1;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .line 48
    const-string v0, ""

    .line 50
    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Ljava/net/URL;

    const-string v3, "https://api.github.com/repos/workinghub40344/khata-pulse/releases/latest"

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 51
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_da

    .line 52
    :try_start_10
    const-string v1, "GET"

    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 53
    const/16 v1, 0x1f40

    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 54
    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 55
    const-string v1, "Accept"

    const-string v3, "application/vnd.github+json"

    invoke-virtual {v2, v1, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    const-string v1, "User-Agent"

    const-string v3, "KhataPulse-Android"

    invoke-virtual {v2, v1, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1
    :try_end_2f
    .catchall {:try_start_10 .. :try_end_2f} :catchall_d7

    const/16 v3, 0xc8

    if-eq v1, v3, :cond_39

    .line 103
    if-eqz v2, :cond_38

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 58
    :cond_38
    return-void

    .line 60
    :cond_39
    :try_start_39
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 61
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 63
    :goto_4c
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_56

    .line 64
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4c

    .line 66
    :cond_56
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 68
    new-instance v1, Lorg/json/JSONObject;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 69
    const-string v3, "tag_name"

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 70
    const-string v4, "body"

    invoke-virtual {v1, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 71
    const-string v5, "html_url"

    const-string v6, "https://github.com/workinghub40344/khata-pulse/releases/latest"

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 73
    const-string v6, "assets"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 74
    if-eqz v1, :cond_b8

    .line 75
    const/4 v6, 0x0

    :goto_87
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_b8

    .line 76
    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 77
    if-nez v7, :cond_94

    goto :goto_b5

    .line 78
    :cond_94
    const-string v8, "name"

    invoke-virtual {v7, v8, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    .line 79
    const-string v9, ".apk"

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_b5

    .line 80
    const-string v8, "browser_download_url"

    invoke-virtual {v7, v8, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 81
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_b5

    .line 82
    nop

    .line 83
    move-object v5, v7

    goto :goto_b8

    .line 75
    :cond_b5
    :goto_b5
    add-int/lit8 v6, v6, 0x1

    goto :goto_87

    .line 89
    :cond_b8
    :goto_b8
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d1

    iget-object v0, p0, Lcom/khatapulse/app/pulse/PulseUpdateChecker$1;->val$currentVersion:Ljava/lang/String;

    invoke-static {v3, v0}, Lcom/khatapulse/app/pulse/PulseUpdateChecker;->-$$Nest$smisNewerVersion(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d1

    .line 90
    nop

    .line 91
    iget-object v0, p0, Lcom/khatapulse/app/pulse/PulseUpdateChecker$1;->val$activity:Landroid/app/Activity;

    new-instance v1, Lcom/khatapulse/app/pulse/PulseUpdateChecker$1$1;

    invoke-direct {v1, p0, v3, v4, v5}, Lcom/khatapulse/app/pulse/PulseUpdateChecker$1$1;-><init>(Lcom/khatapulse/app/pulse/PulseUpdateChecker$1;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_d1
    .catchall {:try_start_39 .. :try_end_d1} :catchall_d7

    .line 103
    :cond_d1
    if-eqz v2, :cond_e0

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_e0

    .line 100
    :catchall_d7
    move-exception v0

    move-object v1, v2

    goto :goto_db

    :catchall_da
    move-exception v0

    .line 103
    :goto_db
    if-eqz v1, :cond_e0

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 105
    :cond_e0
    :goto_e0
    return-void
.end method
