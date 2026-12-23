.class Lcom/khatapulse/app/SettingsActivity$11$1;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/SettingsActivity$11;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/khatapulse/app/SettingsActivity$11;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/SettingsActivity$11;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 274
    iput-object p1, p0, Lcom/khatapulse/app/SettingsActivity$11$1;->this$1:Lcom/khatapulse/app/SettingsActivity$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 277
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 278
    const-string p2, "android.intent.category.OPENABLE"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 279
    const-string p2, "*/*"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 280
    const/4 v0, 0x1

    sput-boolean v0, Lcom/khatapulse/app/UdhaarApp;->suppressNextBackgroundLock:Z

    iget-object p2, p0, Lcom/khatapulse/app/SettingsActivity$11$1;->this$1:Lcom/khatapulse/app/SettingsActivity$11;

    iget-object p2, p2, Lcom/khatapulse/app/SettingsActivity$11;->this$0:Lcom/khatapulse/app/SettingsActivity;

    const/16 v0, 0x12f

    invoke-virtual {p2, p1, v0}, Lcom/khatapulse/app/SettingsActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 281
    return-void
.end method
