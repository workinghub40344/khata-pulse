.class Lcom/khatapulse/app/pulse/PulseSecurityGate$4$1;
.super Ljava/lang/Object;
.source "PulseSecurityGate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/pulse/PulseSecurityGate$4;->onAuthenticationError(ILjava/lang/CharSequence;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/pulse/PulseSecurityGate$4;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/pulse/PulseSecurityGate$4;)V
    .registers 2

    .line 193
    iput-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4$1;->this$0:Lcom/khatapulse/app/pulse/PulseSecurityGate$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 196
    iget-object v0, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4$1;->this$0:Lcom/khatapulse/app/pulse/PulseSecurityGate$4;

    iget-object v1, v0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4$1;->this$0:Lcom/khatapulse/app/pulse/PulseSecurityGate$4;

    iget-object v2, v0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4;->val$prefs:Lcom/khatapulse/app/PrefsManager;

    iget-object v0, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4$1;->this$0:Lcom/khatapulse/app/pulse/PulseSecurityGate$4;

    iget-object v3, v0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4;->val$title:Ljava/lang/String;

    iget-object v0, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4$1;->this$0:Lcom/khatapulse/app/pulse/PulseSecurityGate$4;

    iget-object v4, v0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4;->val$subtitle:Ljava/lang/String;

    iget-object v0, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4$1;->this$0:Lcom/khatapulse/app/pulse/PulseSecurityGate$4;

    iget-object v5, v0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4;->val$accentHex:Ljava/lang/String;

    iget-object v0, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4$1;->this$0:Lcom/khatapulse/app/pulse/PulseSecurityGate$4;

    iget-object v6, v0, Lcom/khatapulse/app/pulse/PulseSecurityGate$4;->val$onVerified:Ljava/lang/Runnable;

    invoke-static/range {v1 .. v6}, Lcom/khatapulse/app/pulse/PulseSecurityGate;->-$$Nest$smshowPinVerifyDialog(Landroid/app/Activity;Lcom/khatapulse/app/PrefsManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 197
    return-void
.end method
