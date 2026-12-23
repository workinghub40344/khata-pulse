.class Lcom/khatapulse/app/MainActivity$10$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/khatapulse/app/ui/EntryDialogHelper$OnEntrySavedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/MainActivity$10;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/khatapulse/app/MainActivity$10;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/MainActivity$10;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 273
    iput-object p1, p0, Lcom/khatapulse/app/MainActivity$10$1;->this$1:Lcom/khatapulse/app/MainActivity$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEntrySaved(Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;J)V
    .locals 11

    .line 277
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$10$1;->this$1:Lcom/khatapulse/app/MainActivity$10;

    iget-object v0, v0, Lcom/khatapulse/app/MainActivity$10;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-static {v0}, Lcom/khatapulse/app/MainActivity;->access$100(Lcom/khatapulse/app/MainActivity;)Lcom/khatapulse/app/db/DatabaseHelper;

    move-result-object v1

    const-string v9, "MANUAL"

    const-string v10, ""

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    move-object/from16 v6, p5

    move-wide/from16 v7, p6

    invoke-virtual/range {v1 .. v10}, Lcom/khatapulse/app/db/DatabaseHelper;->addTransaction(Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;JLjava/lang/String;Ljava/lang/String;)J

    .line 279
    iget-object p2, p0, Lcom/khatapulse/app/MainActivity$10$1;->this$1:Lcom/khatapulse/app/MainActivity$10;

    iget-object p2, p2, Lcom/khatapulse/app/MainActivity$10;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-static {p2}, Lcom/khatapulse/app/MainActivity;->access$1400(Lcom/khatapulse/app/MainActivity;)V

    .line 280
    iget-object p2, p0, Lcom/khatapulse/app/MainActivity$10$1;->this$1:Lcom/khatapulse/app/MainActivity$10;

    iget-object p2, p2, Lcom/khatapulse/app/MainActivity$10;->this$0:Lcom/khatapulse/app/MainActivity;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " ki entry save ho gayi!"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x0

    invoke-static {p2, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 282
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 283
    return-void
.end method
