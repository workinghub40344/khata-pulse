.class Lcom/khatapulse/app/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/khatapulse/app/ui/CustomerAdapter$OnSpeakClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/khatapulse/app/MainActivity;->bindViews()V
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

    .line 145
    iput-object p1, p0, Lcom/khatapulse/app/MainActivity$1;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSpeakCustomer(Lcom/khatapulse/app/model/Customer;)V
    .locals 1

    .line 148
    iget-object v0, p0, Lcom/khatapulse/app/MainActivity$1;->this$0:Lcom/khatapulse/app/MainActivity;

    invoke-static {v0, p1}, Lcom/khatapulse/app/MainActivity;->access$000(Lcom/khatapulse/app/MainActivity;Lcom/khatapulse/app/model/Customer;)V

    .line 149
    return-void
.end method
