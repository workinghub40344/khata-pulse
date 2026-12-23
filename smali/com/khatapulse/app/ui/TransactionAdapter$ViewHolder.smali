.class Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "TransactionAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/khatapulse/app/ui/TransactionAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ViewHolder"
.end annotation


# instance fields
.field btnSpeak:Landroid/widget/ImageButton;

.field tvDate:Landroid/widget/TextView;

.field tvGave:Landroid/widget/TextView;

.field tvReason:Landroid/widget/TextView;

.field tvReceived:Landroid/widget/TextView;

.field tvRunningBal:Landroid/widget/TextView;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/khatapulse/app/ui/TransactionAdapter$1;)V
    .locals 0

    .line 126
    invoke-direct {p0}, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;-><init>()V

    return-void
.end method
