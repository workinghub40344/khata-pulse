.class Lcom/khatapulse/app/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/MainActivity;->setupListeners()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/MainActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 156
    iput-object p1, p0, Lcom/khatapulse/app/MainActivity$2;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 159
    iget-object p1, p0, Lcom/khatapulse/app/MainActivity$2;->this$0:Lcom/khatapulse/app/MainActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/khatapulse/app/MainActivity$2;->this$0:Lcom/khatapulse/app/MainActivity;

    const-class v2, Lcom/khatapulse/app/SettingsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lcom/khatapulse/app/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 160
    return-void
.end method
