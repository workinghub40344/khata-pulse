.class Lcom/khatapulse/app/CardDetailActivity$9;
.super Ljava/lang/Object;
.source "CardDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CardDetailActivity;->refreshUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/CardDetailActivity;

.field final synthetic val$spends:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CardDetailActivity;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 341
    iput-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$9;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    iput-object p2, p0, Lcom/khatapulse/app/CardDetailActivity$9;->val$spends:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .line 344
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$9;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fgetselectMode(Lcom/khatapulse/app/CardDetailActivity;)Z

    move-result p1

    if-nez p1, :cond_f

    .line 345
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$9;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fputselectMode(Lcom/khatapulse/app/CardDetailActivity;Z)V

    goto :goto_4d

    .line 346
    :cond_f
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$9;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/CardDetailActivity;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result p1

    iget-object v0, p0, Lcom/khatapulse/app/CardDetailActivity$9;->val$spends:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne p1, v0, :cond_2b

    .line 347
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$9;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/CardDetailActivity;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    goto :goto_4d

    .line 349
    :cond_2b
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$9;->val$spends:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_31
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;

    iget-object v1, p0, Lcom/khatapulse/app/CardDetailActivity$9;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {v1}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$fgetselectedIds(Lcom/khatapulse/app/CardDetailActivity;)Ljava/util/Set;

    move-result-object v1

    iget-wide v2, v0, Lcom/khatapulse/app/pulse/PulseDatabase$CardSpend;->id:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_31

    .line 351
    :cond_4d
    :goto_4d
    iget-object p1, p0, Lcom/khatapulse/app/CardDetailActivity$9;->this$0:Lcom/khatapulse/app/CardDetailActivity;

    invoke-static {p1}, Lcom/khatapulse/app/CardDetailActivity;->-$$Nest$mrefreshUi(Lcom/khatapulse/app/CardDetailActivity;)V

    .line 352
    return-void
.end method
