.class Lcom/khatapulse/app/pulse/PulseSecurityGate$2;
.super Ljava/lang/Object;
.source "PulseSecurityGate.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/pulse/PulseSecurityGate;->confirmDelete(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$etConfirm:Landroid/widget/EditText;

.field final synthetic val$holder:[Landroid/app/AlertDialog;

.field final synthetic val$onConfirmed:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/app/Activity;[Landroid/app/AlertDialog;Ljava/lang/Runnable;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 134
    iput-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$2;->val$etConfirm:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$2;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$2;->val$holder:[Landroid/app/AlertDialog;

    iput-object p4, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$2;->val$onConfirmed:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .line 137
    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$2;->val$etConfirm:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 138
    const-string v0, "deleteit"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_23

    .line 139
    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$2;->val$activity:Landroid/app/Activity;

    const-string v1, "Sahi word \'deleteit\' likhein"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 140
    return-void

    .line 142
    :cond_23
    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$2;->val$holder:[Landroid/app/AlertDialog;

    aget-object p1, p1, v0

    if-eqz p1, :cond_30

    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$2;->val$holder:[Landroid/app/AlertDialog;

    aget-object p1, p1, v0

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 143
    :cond_30
    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$2;->val$activity:Landroid/app/Activity;

    const-string v0, "#dc2626"

    iget-object v1, p0, Lcom/khatapulse/app/pulse/PulseSecurityGate$2;->val$onConfirmed:Ljava/lang/Runnable;

    const-string v2, "Confirm Delete"

    const-string v3, "Delete complete karne ke liye verify karein"

    invoke-static {p1, v2, v3, v0, v1}, Lcom/khatapulse/app/pulse/PulseSecurityGate;->verifyIdentity(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 144
    return-void
.end method
