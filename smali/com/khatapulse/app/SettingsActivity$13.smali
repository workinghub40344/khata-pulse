.class Lcom/khatapulse/app/SettingsActivity$13;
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

.field final synthetic val$etNewPin:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/SettingsActivity;Landroid/widget/EditText;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 321
    iput-object p1, p0, Lcom/khatapulse/app/SettingsActivity$13;->this$0:Lcom/khatapulse/app/SettingsActivity;

    iput-object p2, p0, Lcom/khatapulse/app/SettingsActivity$13;->val$etNewPin:Landroid/widget/EditText;

    iput-boolean p3, p0, Lcom/khatapulse/app/SettingsActivity$13;->val$enableAfterSet:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 324
    iget-object p1, p0, Lcom/khatapulse/app/SettingsActivity$13;->val$etNewPin:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 325
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    .line 334
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity$13;->this$0:Lcom/khatapulse/app/SettingsActivity;

    .line 325
    const/4 v1, 0x0

    const/4 v2, 0x4

    if-eq p2, v2, :cond_1

    .line 326
    const-string p1, "Kripya poore 4 ank (digits) ka PIN daalein"

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 328
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 329
    iget-boolean p1, p0, Lcom/khatapulse/app/SettingsActivity$13;->val$enableAfterSet:Z

    if-eqz p1, :cond_0

    .line 330
    iget-object p1, p0, Lcom/khatapulse/app/SettingsActivity$13;->this$0:Lcom/khatapulse/app/SettingsActivity;

    invoke-static {p1}, Lcom/khatapulse/app/SettingsActivity;->access$600(Lcom/khatapulse/app/SettingsActivity;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 332
    :cond_0
    return-void

    .line 334
    :cond_1
    invoke-static {v0}, Lcom/khatapulse/app/SettingsActivity;->access$400(Lcom/khatapulse/app/SettingsActivity;)Lcom/khatapulse/app/PrefsManager;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/khatapulse/app/PrefsManager;->setAppLockPin(Ljava/lang/String;)V

    .line 335
    iget-boolean p1, p0, Lcom/khatapulse/app/SettingsActivity$13;->val$enableAfterSet:Z

    const/4 p2, 0x1

    if-eqz p1, :cond_2

    .line 336
    iget-object p1, p0, Lcom/khatapulse/app/SettingsActivity$13;->this$0:Lcom/khatapulse/app/SettingsActivity;

    invoke-static {p1}, Lcom/khatapulse/app/SettingsActivity;->access$400(Lcom/khatapulse/app/SettingsActivity;)Lcom/khatapulse/app/PrefsManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/khatapulse/app/PrefsManager;->setAppLockEnabled(Z)V

    .line 337
    iget-object p1, p0, Lcom/khatapulse/app/SettingsActivity$13;->this$0:Lcom/khatapulse/app/SettingsActivity;

    invoke-static {p1}, Lcom/khatapulse/app/SettingsActivity;->access$600(Lcom/khatapulse/app/SettingsActivity;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 339
    :cond_2
    sput-boolean p2, Lcom/khatapulse/app/AppLockActivity;->isSessionUnlocked:Z

    .line 340
    iget-object p1, p0, Lcom/khatapulse/app/SettingsActivity$13;->this$0:Lcom/khatapulse/app/SettingsActivity;

    invoke-static {p1}, Lcom/khatapulse/app/SettingsActivity;->access$700(Lcom/khatapulse/app/SettingsActivity;)V

    .line 341
    iget-object p1, p0, Lcom/khatapulse/app/SettingsActivity$13;->this$0:Lcom/khatapulse/app/SettingsActivity;

    const-string p2, "PIN set ho gaya!"

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 342
    return-void
.end method
