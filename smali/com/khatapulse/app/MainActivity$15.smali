.class Lcom/khatapulse/app/MainActivity$15;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/MainActivity;->showApiKeyOnboardingDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/MainActivity;

.field final synthetic val$dialog:Landroid/app/AlertDialog;

.field final synthetic val$etKey:Landroid/widget/EditText;

.field final synthetic val$tvStatus:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/MainActivity;Landroid/app/AlertDialog;Landroid/widget/EditText;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 608
    iput-object p1, p0, Lcom/khatapulse/app/MainActivity$15;->this$0:Lcom/khatapulse/app/MainActivity;

    iput-object p2, p0, Lcom/khatapulse/app/MainActivity$15;->val$dialog:Landroid/app/AlertDialog;

    iput-object p3, p0, Lcom/khatapulse/app/MainActivity$15;->val$etKey:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/khatapulse/app/MainActivity$15;->val$tvStatus:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShow(Landroid/content/DialogInterface;)V
    .locals 1

    .line 611
    iget-object p1, p0, Lcom/khatapulse/app/MainActivity$15;->val$dialog:Landroid/app/AlertDialog;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    new-instance v0, Lcom/khatapulse/app/MainActivity$15$1;

    invoke-direct {v0, p0}, Lcom/khatapulse/app/MainActivity$15$1;-><init>(Lcom/khatapulse/app/MainActivity$15;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 653
    return-void
.end method
