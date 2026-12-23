.class Lcom/khatapulse/app/CreditCardActivity$2;
.super Ljava/lang/Object;
.source "CreditCardActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CreditCardActivity;->syncSmsNow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/CreditCardActivity;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CreditCardActivity;)V
    .registers 2

    .line 136
    iput-object p1, p0, Lcom/khatapulse/app/CreditCardActivity$2;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 139
    iget-object v0, p0, Lcom/khatapulse/app/CreditCardActivity$2;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    invoke-static {v0}, Lcom/khatapulse/app/pulse/SmsSyncHelper;->syncInbox(Landroid/content/Context;)Lcom/khatapulse/app/pulse/SmsSyncHelper$SyncResult;

    move-result-object v0

    .line 140
    iget-object v1, p0, Lcom/khatapulse/app/CreditCardActivity$2;->this$0:Lcom/khatapulse/app/CreditCardActivity;

    new-instance v2, Lcom/khatapulse/app/CreditCardActivity$2$1;

    invoke-direct {v2, p0, v0}, Lcom/khatapulse/app/CreditCardActivity$2$1;-><init>(Lcom/khatapulse/app/CreditCardActivity$2;Lcom/khatapulse/app/pulse/SmsSyncHelper$SyncResult;)V

    invoke-virtual {v1, v2}, Lcom/khatapulse/app/CreditCardActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 149
    return-void
.end method
