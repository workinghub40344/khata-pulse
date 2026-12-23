.class Lcom/khatapulse/app/ui/EntryDialogHelper$2;
.super Ljava/lang/Object;
.source "EntryDialogHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$btnGave:Landroid/widget/TextView;

.field final synthetic val$btnReceived:Landroid/widget/TextView;

.field final synthetic val$selectedDirection:[Ljava/lang/String;


# direct methods
.method constructor <init>([Ljava/lang/String;Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 103
    iput-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$2;->val$selectedDirection:[Ljava/lang/String;

    iput-object p2, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$2;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$2;->val$btnGave:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$2;->val$btnReceived:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 106
    iget-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$2;->val$selectedDirection:[Ljava/lang/String;

    const-string v0, "RECEIVED"

    const/4 v1, 0x0

    aput-object v0, p1, v1

    .line 107
    iget-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$2;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$2;->val$btnGave:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$2;->val$btnReceived:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$2;->val$selectedDirection:[Ljava/lang/String;

    aget-object v1, v3, v1

    invoke-static {p1, v0, v2, v1}, Lcom/khatapulse/app/ui/EntryDialogHelper;->access$000(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;)V

    .line 108
    return-void
.end method
