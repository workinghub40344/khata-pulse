.class Lcom/khatapulse/app/pulse/PulseSecurityGate$5;
.super Ljava/lang/Object;
.source "PulseSecurityGate.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/pulse/PulseSecurityGate;->showPinVerifyDialog(Landroid/app/Activity;Lcom/khatapulse/app/PrefsManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$etPin:Landroid/widget/EditText;

.field final synthetic val$holder:[Landroid/app/AlertDialog;

.field final synthetic val$onVerified:Ljava/lang/Runnable;

.field final synthetic val$prefs:Lcom/khatapulse/app/PrefsManager;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Lcom/khatapulse/app/PrefsManager;[Landroid/app/AlertDialog;Ljava/lang/Runnable;Landroid/app/Activity;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 238
    iput-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$5;->val$etPin:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$5;->val$prefs:Lcom/khatapulse/app/PrefsManager;

    iput-object p3, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$5;->val$holder:[Landroid/app/AlertDialog;

    iput-object p4, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$5;->val$onVerified:Ljava/lang/Runnable;

    iput-object p5, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$5;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 241
    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$5;->val$etPin:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 242
    iget-object v0, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$5;->val$prefs:Lcom/khatapulse/app/PrefsManager;

    invoke-static {v0, p1}, Lcom/khatapulse/app/LockSecurityHelper;->verifyAndMigratePin(Lcom/khatapulse/app/PrefsManager;Ljava/lang/String;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_2a

    .line 243
    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$5;->val$holder:[Landroid/app/AlertDialog;

    aget-object p1, p1, v0

    if-eqz p1, :cond_24

    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$5;->val$holder:[Landroid/app/AlertDialog;

    aget-object p1, p1, v0

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 244
    :cond_24
    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$5;->val$onVerified:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_35

    .line 246
    :cond_2a
    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$5;->val$activity:Landroid/app/Activity;

    const-string v1, "Galat PIN!"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 248
    :goto_35
    return-void
.end method
