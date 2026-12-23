.class Lcom/khatapulse/app/SettingsActivity$6;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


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

    .line 219
    iput-object p1, p0, Lcom/khatapulse/app/SettingsActivity$6;->this$0:Lcom/khatapulse/app/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 222
    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/khatapulse/app/SettingsActivity$6;->this$0:Lcom/khatapulse/app/SettingsActivity;

    invoke-static {p1}, Lcom/khatapulse/app/SettingsActivity;->access$400(Lcom/khatapulse/app/SettingsActivity;)Lcom/khatapulse/app/PrefsManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/khatapulse/app/PrefsManager;->getAppLockPin()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 223
    iget-object p1, p0, Lcom/khatapulse/app/SettingsActivity$6;->this$0:Lcom/khatapulse/app/SettingsActivity;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/khatapulse/app/SettingsActivity;->access$500(Lcom/khatapulse/app/SettingsActivity;Z)V

    goto :goto_0

    .line 225
    :cond_0
    iget-object p1, p0, Lcom/khatapulse/app/SettingsActivity$6;->this$0:Lcom/khatapulse/app/SettingsActivity;

    invoke-static {p1}, Lcom/khatapulse/app/SettingsActivity;->access$400(Lcom/khatapulse/app/SettingsActivity;)Lcom/khatapulse/app/PrefsManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/khatapulse/app/PrefsManager;->setAppLockEnabled(Z)V

    iget-object p1, p0, Lcom/khatapulse/app/SettingsActivity$6;->this$0:Lcom/khatapulse/app/SettingsActivity;

    invoke-static {p1}, Lcom/khatapulse/app/LockSecurityHelper;->applyFlagSecure(Landroid/app/Activity;)V

    .line 227
    :goto_0
    return-void
.end method
