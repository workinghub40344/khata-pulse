.class Lcom/khatapulse/app/pulse/PulseSecurityGate$1;
.super Ljava/lang/Object;
.source "PulseSecurityGate.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/pulse/PulseSecurityGate;->ensureMandatoryAppLock(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$etPin1:Landroid/widget/EditText;

.field final synthetic val$etPin2:Landroid/widget/EditText;

.field final synthetic val$fpAvail:Z

.field final synthetic val$holder:[Landroid/app/AlertDialog;

.field final synthetic val$prefs:Lcom/khatapulse/app/PrefsManager;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/Activity;Lcom/khatapulse/app/PrefsManager;Z[Landroid/app/AlertDialog;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 87
    iput-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$1;->val$etPin1:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$1;->val$etPin2:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$1;->val$activity:Landroid/app/Activity;

    iput-object p4, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$1;->val$prefs:Lcom/khatapulse/app/PrefsManager;

    iput-boolean p5, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$1;->val$fpAvail:Z

    iput-object p6, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$1;->val$holder:[Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .line 90
    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$1;->val$etPin1:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 91
    iget-object v0, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$1;->val$etPin2:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 92
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-ge v1, v2, :cond_30

    .line 93
    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$1;->val$activity:Landroid/app/Activity;

    const-string v0, "Kam se kam 4 digit ka PIN dalein"

    invoke-static {p1, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 94
    return-void

    .line 96
    :cond_30
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_42

    .line 97
    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$1;->val$activity:Landroid/app/Activity;

    const-string v0, "Dono PIN match nahi ho rahe"

    invoke-static {p1, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 98
    return-void

    .line 100
    :cond_42
    iget-object v0, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$1;->val$prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-static {p1}, Lcom/khatapulse/app/LockSecurityHelper;->hashPinIfNeeded(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/khatapulse/app/PrefsManager;->setAppLockPin(Ljava/lang/String;)V

    .line 101
    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$1;->val$prefs:Lcom/khatapulse/app/PrefsManager;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/khatapulse/app/PrefsManager;->setAppLockEnabled(Z)V

    .line 102
    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$1;->val$prefs:Lcom/khatapulse/app/PrefsManager;

    iget-boolean v1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$1;->val$fpAvail:Z

    invoke-virtual {p1, v1}, Lcom/khatapulse/app/PrefsManager;->setBiometricEnabled(Z)V

    .line 103
    sput-boolean v0, Lcom/khatapulse/app/AppLockActivity;->isSessionUnlocked:Z

    .line 104
    invoke-static {v3}, Lcom/khatapulse/app/pulse/PulseSecurityGate;->-$$Nest$sfputmandatoryPromptShowing(Z)V

    .line 105
    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$1;->val$holder:[Landroid/app/AlertDialog;

    aget-object p1, p1, v3

    if-eqz p1, :cond_6a

    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$1;->val$holder:[Landroid/app/AlertDialog;

    aget-object p1, p1, v3

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 106
    :cond_6a
    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$1;->val$activity:Landroid/app/Activity;

    .line 107
    iget-boolean v0, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$1;->val$fpAvail:Z

    if-eqz v0, :cond_73

    const-string v0, "PIN + Fingerprint Security Enabled"

    goto :goto_75

    :cond_73
    const-string v0, "PIN Security Enabled"

    .line 106
    :goto_75
    invoke-static {p1, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 108
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 109
    return-void
.end method
