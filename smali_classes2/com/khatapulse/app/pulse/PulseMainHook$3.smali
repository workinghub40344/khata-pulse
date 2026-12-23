.class Lcom/khatapulse/app/pulse/PulseMainHook$3;
.super Ljava/lang/Object;
.source "PulseMainHook.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/pulse/PulseMainHook;->injectNavigationBar(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 114
    iput-object p1, p0, Lcom/khatapulse/app/pulse/PulseMainHook$3;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 117
    iget-object p1, p0, Lcom/khatapulse/app/pulse/PulseMainHook$3;->val$activity:Landroid/app/Activity;

    new-instance v0, Lcom/khatapulse/app/pulse/PulseMainHook$3$1;

    invoke-direct {v0, p0}, Lcom/khatapulse/app/pulse/PulseMainHook$3$1;-><init>(Lcom/khatapulse/app/pulse/PulseMainHook$3;)V

    invoke-static {p1, v0}, Lcom/khatapulse/app/pulse/PulseTheme;->showThemePickerDialog(Landroid/app/Activity;Ljava/lang/Runnable;)V

    .line 123
    return-void
.end method
