.class Lcom/khatapulse/app/LockSecurityHelper$1;
.super Ljava/lang/Object;
.source "LockSecurityHelper.java"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/LockSecurityHelper;->applyAppLockInsets(Landroid/app/Activity;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$container:Landroid/view/View;

.field final synthetic val$padB:I

.field final synthetic val$padL:I

.field final synthetic val$padR:I

.field final synthetic val$padT:I


# direct methods
.method constructor <init>(Landroid/view/View;IIII)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 64
    iput-object p1, p0, Lcom/khatapulse/app/LockSecurityHelper$1;->val$container:Landroid/view/View;

    iput p2, p0, Lcom/khatapulse/app/LockSecurityHelper$1;->val$padL:I

    iput p3, p0, Lcom/khatapulse/app/LockSecurityHelper$1;->val$padT:I

    iput p4, p0, Lcom/khatapulse/app/LockSecurityHelper$1;->val$padR:I

    iput p5, p0, Lcom/khatapulse/app/LockSecurityHelper$1;->val$padB:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 8

    .line 67
    nop

    .line 68
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    if-lt p1, v0, :cond_23

    .line 69
    nop

    .line 70
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result p1

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v0

    or-int/2addr p1, v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v0

    or-int/2addr p1, v0

    .line 69
    invoke-virtual {p2, p1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p1

    .line 71
    iget v0, p1, Landroid/graphics/Insets;->top:I

    .line 72
    iget v1, p1, Landroid/graphics/Insets;->bottom:I

    .line 73
    iget v2, p1, Landroid/graphics/Insets;->left:I

    .line 74
    iget p1, p1, Landroid/graphics/Insets;->right:I

    .line 75
    goto :goto_33

    .line 76
    :cond_23
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v0

    .line 77
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v1

    .line 78
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v2

    .line 79
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result p1

    .line 81
    :goto_33
    iget-object v3, p0, Lcom/khatapulse/app/LockSecurityHelper$1;->val$container:Landroid/view/View;

    iget v4, p0, Lcom/khatapulse/app/LockSecurityHelper$1;->val$padL:I

    add-int/2addr v4, v2

    iget v2, p0, Lcom/khatapulse/app/LockSecurityHelper$1;->val$padT:I

    add-int/2addr v2, v0

    iget v0, p0, Lcom/khatapulse/app/LockSecurityHelper$1;->val$padR:I

    add-int/2addr v0, p1

    iget p1, p0, Lcom/khatapulse/app/LockSecurityHelper$1;->val$padB:I

    add-int/2addr p1, v1

    invoke-virtual {v3, v4, v2, v0, p1}, Landroid/view/View;->setPadding(IIII)V

    .line 82
    return-object p2
.end method
