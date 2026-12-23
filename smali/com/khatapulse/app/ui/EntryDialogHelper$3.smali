.class Lcom/khatapulse/app/ui/EntryDialogHelper$3;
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

.field final synthetic val$selectedMillis:[J

.field final synthetic val$tvDate:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;[JLandroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 115
    iput-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$3;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$3;->val$selectedMillis:[J

    iput-object p3, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$3;->val$tvDate:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 118
    iget-object p1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$3;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$3;->val$selectedMillis:[J

    iget-object v1, p0, Lcom/khatapulse/app/ui/EntryDialogHelper$3;->val$tvDate:Landroid/widget/TextView;

    invoke-static {p1, v0, v1}, Lcom/khatapulse/app/ui/EntryDialogHelper;->access$100(Landroid/app/Activity;[JLandroid/widget/TextView;)V

    .line 119
    return-void
.end method
