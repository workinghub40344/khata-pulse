.class Lcom/khatapulse/app/pulse/PulseSecurityGate$3;
.super Ljava/lang/Object;
.source "PulseSecurityGate.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/pulse/PulseSecurityGate;->verifyIdentity(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$accentHex:Ljava/lang/String;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$hasPin:Z

.field final synthetic val$onVerified:Ljava/lang/Runnable;

.field final synthetic val$prefs:Lcom/khatapulse/app/PrefsManager;

.field final synthetic val$subtitle:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(ZLandroid/app/Activity;Lcom/khatapulse/app/PrefsManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 172
    iput-boolean p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$3;->val$hasPin:Z

    iput-object p2, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$3;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$3;->val$prefs:Lcom/khatapulse/app/PrefsManager;

    iput-object p4, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$3;->val$title:Ljava/lang/String;

    iput-object p5, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$3;->val$subtitle:Ljava/lang/String;

    iput-object p6, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$3;->val$accentHex:Ljava/lang/String;

    iput-object p7, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$3;->val$onVerified:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 9

    .line 175
    iget-boolean p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$3;->val$hasPin:Z

    if-eqz p1, :cond_13

    .line 176
    iget-object v0, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$3;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$3;->val$prefs:Lcom/khatapulse/app/PrefsManager;

    iget-object v2, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$3;->val$title:Ljava/lang/String;

    iget-object v3, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$3;->val$subtitle:Ljava/lang/String;

    iget-object v4, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$3;->val$accentHex:Ljava/lang/String;

    iget-object v5, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$3;->val$onVerified:Ljava/lang/Runnable;

    invoke-static/range {v0 .. v5}, Lcom/khatapulse/app/pulse/PulseSecurityGate;->-$$Nest$smshowPinVerifyDialog(Landroid/app/Activity;Lcom/khatapulse/app/PrefsManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 178
    :cond_13
    return-void
.end method
