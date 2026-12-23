.class Lcom/khatapulse/app/AppLockActivity$1;
.super Ljava/lang/Object;
.source "AppLockActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/AppLockActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/AppLockActivity;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/AppLockActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 38
    iput-object p1, p0, Lcom/khatapulse/app/AppLockActivity$1;->this$0:Lcom/khatapulse/app/AppLockActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 41
    iget-object p1, p0, Lcom/khatapulse/app/AppLockActivity$1;->this$0:Lcom/khatapulse/app/AppLockActivity;

    invoke-static {p1}, Lcom/khatapulse/app/AppLockActivity;->access$000(Lcom/khatapulse/app/AppLockActivity;)V

    .line 42
    return-void
.end method
