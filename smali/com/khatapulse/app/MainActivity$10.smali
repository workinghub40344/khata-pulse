.class Lcom/khatapulse/app/MainActivity$10;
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

    .line 260
    iput-object p1, p0, Lcom/khatapulse/app/MainActivity$10;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 12

    .line 263
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$10;->this$0:Lcom/khatapulse/app/MainActivity;

    .line 271
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    new-instance v11, Lcom/khatapulse/app/MainActivity$10$1;

    invoke-direct {v11, p0}, Lcom/khatapulse/app/MainActivity$10$1;-><init>(Lcom/khatapulse/app/MainActivity$10;)V

    .line 263
    const-string v1, "Nayi Udhaar Entry"

    const-string v2, ""

    const/4 v3, 0x0

    const-string v4, "GAVE"

    const-wide/16 v5, 0x0

    const-string v7, ""

    const-string v10, ""

    invoke-static/range {v0 .. v11}, Lcom/khatapulse/app/ui/EntryDialogHelper;->showEntryDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;DLjava/lang/String;JLjava/lang/String;Lcom/khatapulse/app/ui/EntryDialogHelper$OnEntrySavedListener;)V

    .line 285
    return-void
.end method
