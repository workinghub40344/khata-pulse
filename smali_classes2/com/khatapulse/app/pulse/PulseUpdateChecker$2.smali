.class Lcom/khatapulse/app/pulse/PulseUpdateChecker$2;
.super Ljava/lang/Object;
.source "PulseUpdateChecker.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/pulse/PulseUpdateChecker;->showUpdateDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$downloadUrl:Ljava/lang/String;

.field final synthetic val$holder:[Landroid/app/AlertDialog;


# direct methods
.method constructor <init>([Landroid/app/AlertDialog;Ljava/lang/String;Landroid/app/Activity;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 131
    iput-object p1, p0, Lcom/khatapulse/app/pulse/PulseUpdateChecker$2;->val$holder:[Landroid/app/AlertDialog;

    iput-object p2, p0, Lcom/khatapulse/app/pulse/PulseUpdateChecker$2;->val$downloadUrl:Ljava/lang/String;

    iput-object p3, p0, Lcom/khatapulse/app/pulse/PulseUpdateChecker$2;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 134
    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseUpdateChecker$2;->val$holder:[Landroid/app/AlertDialog;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    if-eqz p1, :cond_e

    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseUpdateChecker$2;->val$holder:[Landroid/app/AlertDialog;

    aget-object p1, p1, v0

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 136
    :cond_e
    :try_start_e
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    iget-object v1, p0, Lcom/khatapulse/app/pulse/PulseUpdateChecker$2;->val$downloadUrl:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 137
    iget-object v0, p0, Lcom/khatapulse/app/pulse/PulseUpdateChecker$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_20
    .catchall {:try_start_e .. :try_end_20} :catchall_21

    goto :goto_22

    .line 138
    :catchall_21
    move-exception p1

    :goto_22
    nop

    .line 139
    return-void
.end method
