.class Lcom/khatapulse/app/pulse/PulseMainHook$4;
.super Ljava/lang/Object;
.source "PulseMainHook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/pulse/PulseMainHook;->updateCardBadge(Landroid/app/Activity;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$btnCard:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 155
    iput-object p1, p0, Lcom/khatapulse/app/pulse/PulseMainHook$4;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/khatapulse/app/pulse/PulseMainHook$4;->val$btnCard:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 158
    iget-object v0, p0, Lcom/khatapulse/app/pulse/PulseMainHook$4;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getInstance(Landroid/content/Context;)Lcom/khatapulse/app/pulse/PulseDatabase;

    move-result-object v0

    invoke-virtual {v0}, Lcom/khatapulse/app/pulse/PulseDatabase;->getPendingReasonCount()I

    move-result v0

    .line 159
    iget-object v1, p0, Lcom/khatapulse/app/pulse/PulseMainHook$4;->val$activity:Landroid/app/Activity;

    new-instance v2, Lcom/khatapulse/app/pulse/PulseMainHook$4$1;

    invoke-direct {v2, p0, v0}, Lcom/khatapulse/app/pulse/PulseMainHook$4$1;-><init>(Lcom/khatapulse/app/pulse/PulseMainHook$4;I)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 169
    return-void
.end method
