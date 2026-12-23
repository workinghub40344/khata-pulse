.class Lcom/khatapulse/app/SettingsActivity$2;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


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

    .line 182
    iput-object p1, p0, Lcom/khatapulse/app/SettingsActivity$2;->this$0:Lcom/khatapulse/app/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 185
    iget-object p1, p0, Lcom/khatapulse/app/SettingsActivity$2;->this$0:Lcom/khatapulse/app/SettingsActivity;

    invoke-static {p1}, Lcom/khatapulse/app/SettingsActivity;->access$000(Lcom/khatapulse/app/SettingsActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getSelectionEnd()I

    move-result p1

    .line 186
    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity$2;->this$0:Lcom/khatapulse/app/SettingsActivity;

    invoke-static {v0}, Lcom/khatapulse/app/SettingsActivity;->access$000(Lcom/khatapulse/app/SettingsActivity;)Landroid/widget/EditText;

    move-result-object v0

    if-eqz p2, :cond_0

    .line 187
    const/16 p2, 0x91

    goto :goto_0

    .line 188
    :cond_0
    const/16 p2, 0x81

    .line 186
    :goto_0
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setInputType(I)V

    .line 189
    if-ltz p1, :cond_1

    .line 190
    iget-object p2, p0, Lcom/khatapulse/app/SettingsActivity$2;->this$0:Lcom/khatapulse/app/SettingsActivity;

    invoke-static {p2}, Lcom/khatapulse/app/SettingsActivity;->access$000(Lcom/khatapulse/app/SettingsActivity;)Landroid/widget/EditText;

    move-result-object p2

    iget-object v0, p0, Lcom/khatapulse/app/SettingsActivity$2;->this$0:Lcom/khatapulse/app/SettingsActivity;

    invoke-static {v0}, Lcom/khatapulse/app/SettingsActivity;->access$000(Lcom/khatapulse/app/SettingsActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setSelection(I)V

    .line 192
    :cond_1
    return-void
.end method
