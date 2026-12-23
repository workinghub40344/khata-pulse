.class Lcom/khatapulse/app/SettingsActivity$12;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/SettingsActivity;->showSetPinDialog(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/SettingsActivity;

.field final synthetic val$enableAfterSet:Z


# direct methods
.method constructor <init>(Lcom/khatapulse/app/SettingsActivity;Z)V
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

    .line 344
    iput-object p1, p0, Lcom/khatapulse/app/SettingsActivity$12;->this$0:Lcom/khatapulse/app/SettingsActivity;

    iput-boolean p2, p0, Lcom/khatapulse/app/SettingsActivity$12;->val$enableAfterSet:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 347
    iget-boolean p1, p0, Lcom/khatapulse/app/SettingsActivity$12;->val$enableAfterSet:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/khatapulse/app/SettingsActivity$12;->this$0:Lcom/khatapulse/app/SettingsActivity;

    invoke-static {p1}, Lcom/khatapulse/app/SettingsActivity;->access$400(Lcom/khatapulse/app/SettingsActivity;)Lcom/khatapulse/app/PrefsManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/khatapulse/app/PrefsManager;->getAppLockPin()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 348
    iget-object p1, p0, Lcom/khatapulse/app/SettingsActivity$12;->this$0:Lcom/khatapulse/app/SettingsActivity;

    invoke-static {p1}, Lcom/khatapulse/app/SettingsActivity;->access$600(Lcom/khatapulse/app/SettingsActivity;)Landroid/widget/CheckBox;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 350
    :cond_0
    return-void
.end method
