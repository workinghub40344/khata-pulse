.class Lcom/khatapulse/app/ui/EntryDialogHelper$4;
.super Ljava/lang/Object;
.source "EntryDialogHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/ui/EntryDialogHelper;->showEntryDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;DLjava/lang/String;JLjava/lang/String;Lcom/khatapulse/app/ui/EntryDialogHelper$OnEntrySavedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$cbDontAskAgain:Landroid/widget/CheckBox;

.field final synthetic val$dialog:Landroid/app/AlertDialog;

.field final synthetic val$etAmount:Landroid/widget/EditText;

.field final synthetic val$etName:Landroid/widget/AutoCompleteTextView;

.field final synthetic val$etReason:Landroid/widget/EditText;

.field final synthetic val$listener:Lcom/khatapulse/app/ui/EntryDialogHelper$OnEntrySavedListener;

.field final synthetic val$selectedDirection:[Ljava/lang/String;

.field final synthetic val$selectedMillis:[J


# direct methods
.method constructor <init>(Landroid/app/AlertDialog;Landroid/widget/AutoCompleteTextView;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/app/Activity;Lcom/khatapulse/app/ui/EntryDialogHelper$OnEntrySavedListener;[Ljava/lang/String;[J)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 129
    iput-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$dialog:Landroid/app/AlertDialog;

    iput-object p2, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$etName:Landroid/widget/AutoCompleteTextView;

    iput-object p3, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$etAmount:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$etReason:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$cbDontAskAgain:Landroid/widget/CheckBox;

    iput-object p6, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$activity:Landroid/app/Activity;

    iput-object p7, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$listener:Lcom/khatapulse/app/ui/EntryDialogHelper$OnEntrySavedListener;

    iput-object p8, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$selectedDirection:[Ljava/lang/String;

    iput-object p9, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$selectedMillis:[J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShow(Landroid/content/DialogInterface;)V
    .locals 1

    .line 132
    iget-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$4;->val$dialog:Landroid/app/AlertDialog;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    new-instance v0, Lcom/khatapulse/app/ui/EntryDialogHelper$4$1;

    invoke-direct {v0, p0}, Lcom/khatapulse/app/ui/EntryDialogHelper$4$1;-><init>(Lcom/khatapulse/app/ui/EntryDialogHelper$4;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 168
    return-void
.end method
