.class Lcom/khatapulse/app/CustomerDetailActivity$8;
.super Ljava/lang/Object;
.source "CustomerDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/CustomerDetailActivity;->setupListeners()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/khatapulse/app/CustomerDetailActivity;


# direct methods
.method constructor <init>(Lcom/khatapulse/app/CustomerDetailActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 216
    iput-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$8;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 219
    iget-object p1, p0, Lcom/khatapulse/app/CustomerDetailActivity$8;->this$0:Lcom/khatapulse/app/CustomerDetailActivity;

    const-string v0, "GAVE"

    invoke-static {p1, v0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$1000(Lcom/khatapulse/app/CustomerDetailActivity;Ljava/lang/String;)V

    .line 220
    return-void
.end method
