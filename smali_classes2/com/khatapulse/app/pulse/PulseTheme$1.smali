.class Lcom/khatapulse/app/pulse/PulseTheme$1;
.super Ljava/lang/Object;
.source "PulseTheme.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/pulse/PulseTheme;->showThemePickerDialog(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$holder:[Landroid/app/AlertDialog;

.field final synthetic val$idx:I

.field final synthetic val$onPicked:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/app/Activity;I[Landroid/app/AlertDialog;Ljava/lang/Runnable;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 252
    iput-object p1, p0, Lcom/khatapulse/app/pulse/PulseTheme$1;->val$a:Landroid/app/Activity;

    iput p2, p0, Lcom/khatapulse/app/pulse/PulseTheme$1;->val$idx:I

    iput-object p3, p0, Lcom/khatapulse/app/pulse/PulseTheme$1;->val$holder:[Landroid/app/AlertDialog;

    iput-object p4, p0, Lcom/khatapulse/app/pulse/PulseTheme$1;->val$onPicked:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 255
    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseTheme$1;->val$a:Landroid/app/Activity;

    iget v0, p0, Lcom/khatapulse/app/pulse/PulseTheme$1;->val$idx:I

    invoke-static {p1, v0}, Lcom/khatapulse/app/pulse/PulseTheme;->setPresetIndex(Landroid/content/Context;I)V

    .line 256
    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseTheme$1;->val$holder:[Landroid/app/AlertDialog;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    if-eqz p1, :cond_15

    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseTheme$1;->val$holder:[Landroid/app/AlertDialog;

    aget-object p1, p1, v0

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 257
    :cond_15
    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseTheme$1;->val$onPicked:Ljava/lang/Runnable;

    if-eqz p1, :cond_1e

    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseTheme$1;->val$onPicked:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 258
    :cond_1e
    return-void
.end method
