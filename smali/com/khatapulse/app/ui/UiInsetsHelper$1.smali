.class Lcom/khatapulse/app/ui/UiInsetsHelper$1;
.super Ljava/lang/Object;
.source "UiInsetsHelper.java"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/ui/UiInsetsHelper;->applyEdgeToEdgeInsets(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$bBottom:I

.field final synthetic val$bLeft:I

.field final synthetic val$bRight:I

.field final synthetic val$bTop:I

.field final synthetic val$bottomView:Landroid/view/View;

.field final synthetic val$hBottom:I

.field final synthetic val$hLeft:I

.field final synthetic val$hRight:I

.field final synthetic val$hTop:I

.field final synthetic val$headerView:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;IIIILandroid/view/View;IIII)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 45
    iput-object p1, p0, Lcom/khatapulse/app/ui/UiInsetsHelper$1;->val$headerView:Landroid/view/View;

    iput p2, p0, Lcom/khatapulse/app/ui/UiInsetsHelper$1;->val$hLeft:I

    iput p3, p0, Lcom/khatapulse/app/ui/UiInsetsHelper$1;->val$hTop:I

    iput p4, p0, Lcom/khatapulse/app/ui/UiInsetsHelper$1;->val$hRight:I

    iput p5, p0, Lcom/khatapulse/app/ui/UiInsetsHelper$1;->val$hBottom:I

    iput-object p6, p0, Lcom/khatapulse/app/ui/UiInsetsHelper$1;->val$bottomView:Landroid/view/View;

    iput p7, p0, Lcom/khatapulse/app/ui/UiInsetsHelper$1;->val$bLeft:I

    iput p8, p0, Lcom/khatapulse/app/ui/UiInsetsHelper$1;->val$bTop:I

    iput p9, p0, Lcom/khatapulse/app/ui/UiInsetsHelper$1;->val$bRight:I

    iput p10, p0, Lcom/khatapulse/app/ui/UiInsetsHelper$1;->val$bBottom:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 7

    .line 52
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    if-lt p1, v0, :cond_0

    .line 53
    nop

    .line 54
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result p1

    .line 55
    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v0

    or-int/2addr p1, v0

    .line 56
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v0

    or-int/2addr p1, v0

    .line 53
    invoke-virtual {p2, p1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p1

    .line 57
    iget v0, p1, Landroid/graphics/Insets;->top:I

    .line 58
    iget v1, p1, Landroid/graphics/Insets;->bottom:I

    .line 59
    iget v2, p1, Landroid/graphics/Insets;->left:I

    .line 60
    iget p1, p1, Landroid/graphics/Insets;->right:I

    .line 61
    goto :goto_0

    .line 62
    :cond_0
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v0

    .line 63
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v1

    .line 64
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v2

    .line 65
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result p1

    .line 68
    :goto_0
    iget-object v3, p0, Lcom/khatapulse/app/ui/UiInsetsHelper$1;->val$headerView:Landroid/view/View;

    iget v4, p0, Lcom/khatapulse/app/ui/UiInsetsHelper$1;->val$hLeft:I

    add-int/2addr v4, v2

    iget v5, p0, Lcom/khatapulse/app/ui/UiInsetsHelper$1;->val$hTop:I

    add-int/2addr v5, v0

    iget v0, p0, Lcom/khatapulse/app/ui/UiInsetsHelper$1;->val$hRight:I

    add-int/2addr v0, p1

    iget v6, p0, Lcom/khatapulse/app/ui/UiInsetsHelper$1;->val$hBottom:I

    invoke-virtual {v3, v4, v5, v0, v6}, Landroid/view/View;->setPadding(IIII)V

    .line 69
    iget-object v0, p0, Lcom/khatapulse/app/ui/UiInsetsHelper$1;->val$bottomView:Landroid/view/View;

    iget v3, p0, Lcom/khatapulse/app/ui/UiInsetsHelper$1;->val$bLeft:I

    add-int/2addr v3, v2

    iget v2, p0, Lcom/khatapulse/app/ui/UiInsetsHelper$1;->val$bTop:I

    iget v4, p0, Lcom/khatapulse/app/ui/UiInsetsHelper$1;->val$bRight:I

    add-int/2addr v4, p1

    iget p1, p0, Lcom/khatapulse/app/ui/UiInsetsHelper$1;->val$bBottom:I

    add-int/2addr p1, v1

    invoke-virtual {v0, v3, v2, v4, p1}, Landroid/view/View;->setPadding(IIII)V

    .line 70
    return-object p2
.end method
