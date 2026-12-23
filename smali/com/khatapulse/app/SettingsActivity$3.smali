.class Lcom/khatapulse/app/SettingsActivity$3;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/SettingsActivity;->setupListeners()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/SettingsActivity;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/SettingsActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 195
    iput-object p1, p0, Lcom/khatapulse/app/SettingsActivity$3;->this$0:Lcom/khatapulse/app/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 198
    iget-object p1, p0, Lcom/khatapulse/app/SettingsActivity$3;->this$0:Lcom/khatapulse/app/SettingsActivity;

    invoke-static {p1}, Lcom/khatapulse/app/SettingsActivity;->access$100(Lcom/khatapulse/app/SettingsActivity;)V

    .line 199
    iget-object p1, p0, Lcom/khatapulse/app/SettingsActivity$3;->this$0:Lcom/khatapulse/app/SettingsActivity;

    const-string v0, "Settings save ho gayi!"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 200
    return-void
.end method
