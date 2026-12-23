.class Lcom/khatapulse/app/pulse/PulseMainHook$3$1;
.super Ljava/lang/Object;
.source "PulseMainHook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/pulse/PulseMainHook$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/pulse/PulseMainHook$3;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/pulse/PulseMainHook$3;)V
    .registers 2

    .line 117
    iput-object p1, p0, Lcom/khatapulse/app/pulse/PulseMainHook$3$1;->this$0:Lcom/khatapulse/app/pulse/PulseMainHook$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 120
    iget-object v0, p0, Lcom/khatapulse/app/pulse/PulseMainHook$3$1;->this$0:Lcom/khatapulse/app/pulse/PulseMainHook$3;

    iget-object v0, v0, Lcom/khatapulse/app/pulse/PulseMainHook$3;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->recreate()V

    .line 121
    return-void
.end method
