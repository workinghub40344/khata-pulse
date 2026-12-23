.class public Lcom/khatapulse/app/ui/TransactionAdapter;
.super Landroid/widget/BaseAdapter;
.source "TransactionAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/khatapulse/app/ui/TransactionAdapter$OnTxSpeakListener;,
        Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;
    }
.end annotation


# static fields
.field private static final EPSILON:D = 0.005


# instance fields
.field private final greenColor:I

.field private final inflater:Landroid/view/LayoutInflater;

.field private items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/khatapulse/app/model/Transaction;",
            ">;"
        }
    .end annotation
.end field

.field private final mutedColor:I

.field private final primaryColor:I

.field private final redColor:I

.field private final speakListener:Lcom/khatapulse/app/ui/TransactionAdapter$OnTxSpeakListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/khatapulse/app/ui/TransactionAdapter$OnTxSpeakListener;)V
    .locals 1

    .line 37
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/khatapulse/app/ui/TransactionAdapter;->items:Ljava/util/List;

    .line 38
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Lcom/khatapulse/app/ui/TransactionAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 39
    const v0, 0x7f010007

    invoke-virtual {p1, v0}, Landroid/content/Context;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/khatapulse/app/ui/TransactionAdapter;->greenColor:I

    .line 40
    const v0, 0x7f01000c

    invoke-virtual {p1, v0}, Landroid/content/Context;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/khatapulse/app/ui/TransactionAdapter;->redColor:I

    .line 41
    const v0, 0x7f010009

    invoke-virtual {p1, v0}, Landroid/content/Context;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/khatapulse/app/ui/TransactionAdapter;->primaryColor:I

    .line 42
    const v0, 0x7f01000e

    invoke-virtual {p1, v0}, Landroid/content/Context;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/khatapulse/app/ui/TransactionAdapter;->mutedColor:I

    .line 43
    iput-object p2, p0, Lcom/khatapulse/app/ui/TransactionAdapter;->speakListener:Lcom/khatapulse/app/ui/TransactionAdapter$OnTxSpeakListener;

    .line 44
    return-void
.end method

.method static synthetic access$100(Lcom/khatapulse/app/ui/TransactionAdapter;)Lcom/khatapulse/app/ui/TransactionAdapter$OnTxSpeakListener;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/khatapulse/app/ui/TransactionAdapter;->speakListener:Lcom/khatapulse/app/ui/TransactionAdapter$OnTxSpeakListener;

    return-object p0
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/khatapulse/app/ui/TransactionAdapter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Lcom/khatapulse/app/model/Transaction;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/khatapulse/app/ui/TransactionAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/khatapulse/app/model/Transaction;

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 21
    invoke-virtual {p0, p1}, Lcom/khatapulse/app/ui/TransactionAdapter;->getItem(I)Lcom/khatapulse/app/model/Transaction;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 63
    iget-object v0, p0, Lcom/khatapulse/app/ui/TransactionAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/khatapulse/app/model/Transaction;

    iget-wide v0, p1, Lcom/khatapulse/app/model/Transaction;->id:J

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 6

    .line 69
    if-nez p2, :cond_0

    .line 70
    iget-object p2, p0, Lcom/khatapulse/app/ui/TransactionAdapter;->inflater:Landroid/view/LayoutInflater;

    const v0, 0x7f040006

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 71
    new-instance p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;

    const/4 v0, 0x0

    invoke-direct {p3, v0}, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;-><init>(Lcom/khatapulse/app/ui/TransactionAdapter$1;)V

    .line 72
    const v0, 0x7f030050

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;->tvDate:Landroid/widget/TextView;

    .line 73
    const v0, 0x7f030052

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;->tvReason:Landroid/widget/TextView;

    .line 74
    const v0, 0x7f030054

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;->tvRunningBal:Landroid/widget/TextView;

    .line 75
    const v0, 0x7f030051

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;->tvGave:Landroid/widget/TextView;

    .line 76
    const v0, 0x7f030053

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;->tvReceived:Landroid/widget/TextView;

    .line 77
    const v0, 0x7f030019

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;->btnSpeak:Landroid/widget/ImageButton;

    .line 78
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 80
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;

    .line 83
    :goto_0
    iget-object v0, p0, Lcom/khatapulse/app/ui/TransactionAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/khatapulse/app/model/Transaction;

    .line 84
    iget-object v0, p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;->tvDate:Landroid/widget/TextView;

    iget-wide v1, p1, Lcom/khatapulse/app/model/Transaction;->entryTimestamp:J

    invoke-static {v1, v2}, Lcom/khatapulse/app/ui/FormatUtils;->formatDateTime(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 85
    iget-object v0, p1, Lcom/khatapulse/app/model/Transaction;->reason:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p1, Lcom/khatapulse/app/model/Transaction;->reason:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 86
    iget-object v0, p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;->tvReason:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/khatapulse/app/model/Transaction;->reason:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 88
    :cond_1
    iget-object v0, p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;->tvReason:Landroid/widget/TextView;

    const-string v1, "Bina reason"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 91
    :goto_1
    iget-wide v0, p1, Lcom/khatapulse/app/model/Transaction;->runningBalance:D

    const-wide v2, 0x3f747ae147ae147bL    # 0.005

    cmpl-double v0, v0, v2

    const-string v1, "Bal: "

    if-lez v0, :cond_2

    .line 92
    iget-object v0, p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;->tvRunningBal:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p1, Lcom/khatapulse/app/model/Transaction;->runningBalance:D

    invoke-static {v2, v3}, Lcom/khatapulse/app/ui/FormatUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Lene"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 93
    iget-object v0, p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;->tvRunningBal:Landroid/widget/TextView;

    iget v1, p0, Lcom/khatapulse/app/ui/TransactionAdapter;->greenColor:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2

    .line 94
    :cond_2
    iget-wide v2, p1, Lcom/khatapulse/app/model/Transaction;->runningBalance:D

    const-wide v4, -0x408b851eb851eb85L    # -0.005

    cmpg-double v0, v2, v4

    if-gez v0, :cond_3

    .line 95
    iget-object v0, p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;->tvRunningBal:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p1, Lcom/khatapulse/app/model/Transaction;->runningBalance:D

    invoke-static {v2, v3}, Lcom/khatapulse/app/ui/FormatUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Dene"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 96
    iget-object v0, p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;->tvRunningBal:Landroid/widget/TextView;

    iget v1, p0, Lcom/khatapulse/app/ui/TransactionAdapter;->redColor:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2

    .line 98
    :cond_3
    iget-object v0, p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;->tvRunningBal:Landroid/widget/TextView;

    const-string v1, "Bal: Clear (\u20b90)"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 99
    iget-object v0, p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;->tvRunningBal:Landroid/widget/TextView;

    iget v1, p0, Lcom/khatapulse/app/ui/TransactionAdapter;->mutedColor:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 102
    :goto_2
    const-string v0, "GAVE"

    iget-object v1, p1, Lcom/khatapulse/app/model/Transaction;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "-"

    if-eqz v0, :cond_4

    .line 103
    iget-object v0, p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;->tvGave:Landroid/widget/TextView;

    iget-wide v2, p1, Lcom/khatapulse/app/model/Transaction;->amount:D

    invoke-static {v2, v3}, Lcom/khatapulse/app/ui/FormatUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 104
    iget-object v0, p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;->tvGave:Landroid/widget/TextView;

    iget v2, p0, Lcom/khatapulse/app/ui/TransactionAdapter;->redColor:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 105
    iget-object v0, p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;->tvReceived:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 106
    iget-object v0, p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;->tvReceived:Landroid/widget/TextView;

    iget v1, p0, Lcom/khatapulse/app/ui/TransactionAdapter;->mutedColor:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_3

    .line 108
    :cond_4
    iget-object v0, p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;->tvGave:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 109
    iget-object v0, p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;->tvGave:Landroid/widget/TextView;

    iget v1, p0, Lcom/khatapulse/app/ui/TransactionAdapter;->mutedColor:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 110
    iget-object v0, p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;->tvReceived:Landroid/widget/TextView;

    iget-wide v1, p1, Lcom/khatapulse/app/model/Transaction;->amount:D

    invoke-static {v1, v2}, Lcom/khatapulse/app/ui/FormatUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 111
    iget-object v0, p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;->tvReceived:Landroid/widget/TextView;

    iget v1, p0, Lcom/khatapulse/app/ui/TransactionAdapter;->greenColor:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 114
    :goto_3
    iget-object p3, p3, Lcom/khatapulse/app/ui/TransactionAdapter$ViewHolder;->btnSpeak:Landroid/widget/ImageButton;

    new-instance v0, Lcom/khatapulse/app/ui/TransactionAdapter$1;

    invoke-direct {v0, p0, p1}, Lcom/khatapulse/app/ui/TransactionAdapter$1;-><init>(Lcom/khatapulse/app/ui/TransactionAdapter;Lcom/khatapulse/app/model/Transaction;)V

    invoke-virtual {p3, v0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 123
    return-object p2
.end method

.method public setItems(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/khatapulse/app/model/Transaction;",
            ">;)V"
        }
    .end annotation

    .line 47
    if-nez p1, :cond_0

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    :cond_0
    iput-object p1, p0, Lcom/khatapulse/app/ui/TransactionAdapter;->items:Ljava/util/List;

    .line 48
    invoke-virtual {p0}, Lcom/khatapulse/app/ui/TransactionAdapter;->notifyDataSetChanged()V

    .line 49
    return-void
.end method
