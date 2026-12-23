.class Lcom/khatapulse/app/ui/EntryDialogHelper$4$1;
.super Ljava/lang/Object;
.source "EntryDialogHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/ui/EntryDialogHelper$4;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$4;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/ui/EntryDialogHelper$4;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 132
    iput-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4$1;->this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9

    .line 135
    iget-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4$1;->this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$4;

    iget-object p1, p1, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$etName:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {p1}, Landroid/widget/AutoCompleteTextView;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 136
    iget-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4$1;->this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$4;

    iget-object p1, p1, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$etAmount:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 137
    iget-object v0, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4$1;->this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$4;

    iget-object v0, v0, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$etReason:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 139
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 140
    iget-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4$1;->this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$4;

    iget-object p1, p1, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$etName:Landroid/widget/AutoCompleteTextView;

    const-string v0, "Naam zaroori hai"

    invoke-virtual {p1, v0}, Landroid/widget/AutoCompleteTextView;->setError(Ljava/lang/CharSequence;)V

    .line 141
    iget-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4$1;->this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$4;

    iget-object p1, p1, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$etName:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {p1}, Landroid/widget/AutoCompleteTextView;->requestFocus()Z

    .line 142
    return-void

    .line 146
    :cond_0
    :try_start_0
    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 151
    nop

    .line 152
    const-wide/16 v6, 0x0

    cmpg-double p1, v3, v6

    .line 158
    iget-object v0, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4$1;->this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$4;

    .line 152
    if-gtz p1, :cond_1

    .line 153
    iget-object p1, v0, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$etAmount:Landroid/widget/EditText;

    const-string v0, "Rakam 0 se zyada honi chahiye"

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    .line 154
    iget-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4$1;->this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$4;

    iget-object p1, p1, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$etAmount:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 155
    return-void

    .line 158
    :cond_1
    iget-object p1, v0, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$cbDontAskAgain:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->getVisibility()I

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4$1;->this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$4;

    iget-object p1, p1, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$cbDontAskAgain:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 159
    new-instance p1, Lcom/khatapulse/app/PrefsManager;

    iget-object v2, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4$1;->this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$4;

    iget-object v2, v2, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$activity:Landroid/app/Activity;

    invoke-direct {p1, v2}, Lcom/khatapulse/app/PrefsManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0}, Lcom/khatapulse/app/PrefsManager;->setConfirmBeforeSave(Z)V

    .line 161
    :cond_2
    iget-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4$1;->this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$4;

    iget-object p1, p1, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$dialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 162
    iget-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4$1;->this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$4;

    iget-object p1, p1, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$listener:Lcom/khatapulse/app/ui/EntryDialogHelper$OnEntrySavedListener;

    if-eqz p1, :cond_3

    .line 163
    iget-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4$1;->this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$4;

    iget-object p1, p1, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$listener:Lcom/khatapulse/app/ui/EntryDialogHelper$OnEntrySavedListener;

    iget-object v2, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4$1;->this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$4;

    iget-object v2, v2, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$selectedDirection:[Ljava/lang/String;

    aget-object v2, v2, v0

    iget-object v6, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4$1;->this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$4;

    iget-object v6, v6, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$selectedMillis:[J

    aget-wide v7, v6, v0

    move-object v0, p1

    move-wide v6, v7

    invoke-interface/range {v0 .. v7}, Lcom/khatapulse/app/ui/EntryDialogHelper$OnEntrySavedListener;->onEntrySaved(Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;J)V

    .line 166
    :cond_3
    return-void

    .line 147
    :catch_0
    move-exception v0

    .line 148
    iget-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4$1;->this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$4;

    iget-object p1, p1, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$etAmount:Landroid/widget/EditText;

    const-string v0, "Sahi rakam daalein"

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    .line 149
    iget-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4$1;->this$0:Lcom/khatapulse/app/ui/EntryDialogHelper$4;

    iget-object p1, p1, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$etAmount:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 150
    return-void
.end method
