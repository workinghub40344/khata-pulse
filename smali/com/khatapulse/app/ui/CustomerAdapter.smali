.class public Lcom/khatapulse/app/ui/CustomerAdapter;
.super Landroid/widget/BaseAdapter;
.source "CustomerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/khatapulse/app/ui/CustomerAdapter$OnSpeakClickListener;,
        Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;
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
            "Lcom/khatapulse/app/model/Customer;",
            ">;"
        }
    .end annotation
.end field

.field private final mutedColor:I

.field private final redColor:I

.field private final speakListener:Lcom/khatapulse/app/ui/CustomerAdapter$OnSpeakClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/khatapulse/app/ui/CustomerAdapter$OnSpeakClickListener;)V
    .locals 1

    .line 35
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/khatapulse/app/ui/CustomerAdapter;->items:Ljava/util/List;

    .line 36
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Lcom/khatapulse/app/ui/CustomerAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 37
    const v0, 0x7f010007

    invoke-virtual {p1, v0}, Landroid/content/Context;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/khatapulse/app/ui/CustomerAdapter;->greenColor:I

    .line 38
    const v0, 0x7f01000c

    invoke-virtual {p1, v0}, Landroid/content/Context;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/khatapulse/app/ui/CustomerAdapter;->redColor:I

    .line 39
    const v0, 0x7f01000e

    invoke-virtual {p1, v0}, Landroid/content/Context;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/khatapulse/app/ui/CustomerAdapter;->mutedColor:I

    .line 40
    iput-object p2, p0, Lcom/khatapulse/app/ui/CustomerAdapter;->speakListener:Lcom/khatapulse/app/ui/CustomerAdapter$OnSpeakClickListener;

    .line 41
    return-void
.end method

.method static synthetic access$100(Lcom/khatapulse/app/ui/CustomerAdapter;)Lcom/khatapulse/app/ui/CustomerAdapter$OnSpeakClickListener;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/khatapulse/app/ui/CustomerAdapter;->speakListener:Lcom/khatapulse/app/ui/CustomerAdapter$OnSpeakClickListener;

    return-object p0
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/khatapulse/app/ui/CustomerAdapter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Lcom/khatapulse/app/model/Customer;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/khatapulse/app/ui/CustomerAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/khatapulse/app/model/Customer;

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

    .line 20
    invoke-virtual {p0, p1}, Lcom/khatapulse/app/ui/CustomerAdapter;->getItem(I)Lcom/khatapulse/app/model/Customer;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 60
    iget-object v0, p0, Lcom/khatapulse/app/ui/CustomerAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/khatapulse/app/model/Customer;

    iget-wide v0, p1, Lcom/khatapulse/app/model/Customer;->id:J

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    .line 66
    if-nez p2, :cond_0

    .line 67
    iget-object p2, p0, Lcom/khatapulse/app/ui/CustomerAdapter;->inflater:Landroid/view/LayoutInflater;

    const v0, 0x7f040005

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 68
    new-instance p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;

    const/4 v0, 0x0

    invoke-direct {p3, v0}, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;-><init>(Lcom/khatapulse/app/ui/CustomerAdapter$1;)V

    .line 69
    const v0, 0x7f03003e

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;->tvName:Landroid/widget/TextView;

    .line 70
    const v0, 0x7f030049

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;->tvReason:Landroid/widget/TextView;

    .line 71
    const v0, 0x7f030048

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;->tvDate:Landroid/widget/TextView;

    .line 72
    const v0, 0x7f03003b

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;->tvBalance:Landroid/widget/TextView;

    .line 73
    const v0, 0x7f03003c

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;->tvBalanceType:Landroid/widget/TextView;

    .line 74
    const v0, 0x7f030015

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;->btnSpeak:Landroid/widget/ImageButton;

    .line 75
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 77
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;

    .line 80
    :goto_0
    iget-object v0, p0, Lcom/khatapulse/app/ui/CustomerAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/khatapulse/app/model/Customer;

    .line 81
    iget-object v0, p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;->tvName:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/khatapulse/app/model/Customer;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 82
    iget-object v0, p1, Lcom/khatapulse/app/model/Customer;->lastReason:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p1, Lcom/khatapulse/app/model/Customer;->lastReason:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 83
    iget-object v0, p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;->tvReason:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/khatapulse/app/model/Customer;->lastReason:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 85
    :cond_1
    iget-object v0, p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;->tvReason:Landroid/widget/TextView;

    const-string v1, "Reason: -"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 87
    :goto_1
    iget-object v0, p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;->tvDate:Landroid/widget/TextView;

    iget-wide v1, p1, Lcom/khatapulse/app/model/Customer;->lastEntryAt:J

    invoke-static {v1, v2}, Lcom/khatapulse/app/ui/FormatUtils;->formatCompactDate(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 89
    iget-wide v0, p1, Lcom/khatapulse/app/model/Customer;->netBalance:D

    const-wide v2, 0x3f747ae147ae147bL    # 0.005

    cmpl-double v0, v0, v2

    if-lez v0, :cond_2

    .line 90
    iget-object v0, p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;->tvBalance:Landroid/widget/TextView;

    iget-wide v1, p1, Lcom/khatapulse/app/model/Customer;->netBalance:D

    invoke-static {v1, v2}, Lcom/khatapulse/app/ui/FormatUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 91
    iget-object v0, p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;->tvBalance:Landroid/widget/TextView;

    iget v1, p0, Lcom/khatapulse/app/ui/CustomerAdapter;->greenColor:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 92
    iget-object v0, p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;->tvBalanceType:Landroid/widget/TextView;

    const-string v1, "Lene hain"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 93
    iget-object v0, p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;->tvBalanceType:Landroid/widget/TextView;

    iget v1, p0, Lcom/khatapulse/app/ui/CustomerAdapter;->greenColor:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2

    .line 94
    :cond_2
    iget-wide v0, p1, Lcom/khatapulse/app/model/Customer;->netBalance:D

    const-wide v2, -0x408b851eb851eb85L    # -0.005

    cmpg-double v0, v0, v2

    if-gez v0, :cond_3

    .line 95
    iget-object v0, p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;->tvBalance:Landroid/widget/TextView;

    iget-wide v1, p1, Lcom/khatapulse/app/model/Customer;->netBalance:D

    invoke-static {v1, v2}, Lcom/khatapulse/app/ui/FormatUtils;->formatRupees(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 96
    iget-object v0, p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;->tvBalance:Landroid/widget/TextView;

    iget v1, p0, Lcom/khatapulse/app/ui/CustomerAdapter;->redColor:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 97
    iget-object v0, p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;->tvBalanceType:Landroid/widget/TextView;

    const-string v1, "Dene hain"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 98
    iget-object v0, p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;->tvBalanceType:Landroid/widget/TextView;

    iget v1, p0, Lcom/khatapulse/app/ui/CustomerAdapter;->redColor:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2

    .line 100
    :cond_3
    iget-object v0, p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;->tvBalance:Landroid/widget/TextView;

    const-string v1, "\u20b90"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 101
    iget-object v0, p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;->tvBalance:Landroid/widget/TextView;

    iget v1, p0, Lcom/khatapulse/app/ui/CustomerAdapter;->mutedColor:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 102
    iget-object v0, p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;->tvBalanceType:Landroid/widget/TextView;

    const-string v1, "Clear"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 103
    iget-object v0, p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;->tvBalanceType:Landroid/widget/TextView;

    iget v1, p0, Lcom/khatapulse/app/ui/CustomerAdapter;->mutedColor:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 106
    :goto_2
    iget-object p3, p3, Lcom/khatapulse/app/ui/CustomerAdapter$ViewHolder;->btnSpeak:Landroid/widget/ImageButton;

    new-instance v0, Lcom/khatapulse/app/ui/CustomerAdapter$1;

    invoke-direct {v0, p0, p1}, Lcom/khatapulse/app/ui/CustomerAdapter$1;-><init>(Lcom/khatapulse/app/ui/CustomerAdapter;Lcom/khatapulse/app/model/Customer;)V

    invoke-virtual {p3, v0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 115
    return-object p2
.end method

.method public setItems(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/khatapulse/app/model/Customer;",
            ">;)V"
        }
    .end annotation

    .line 44
    if-nez p1, :cond_0

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    :cond_0
    iput-object p1, p0, Lcom/khatapulse/app/ui/CustomerAdapter;->items:Ljava/util/List;

    .line 45
    invoke-virtual {p0}, Lcom/khatapulse/app/ui/CustomerAdapter;->notifyDataSetChanged()V

    .line 46
    return-void
.end method
