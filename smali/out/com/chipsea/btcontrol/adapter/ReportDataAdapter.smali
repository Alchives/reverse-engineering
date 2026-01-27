.class public Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;
.super Landroid/widget/BaseAdapter;
.source "ReportDataAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/adapter/ReportDataAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private dataMap:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private mInflater:Landroid/view/LayoutInflater;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;)V"
        }
    .end annotation

    .line 22
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 23
    iput-object p2, p0, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;->dataMap:Ljava/util/List;

    .line 24
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    iput-object p2, p0, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 25
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 2

    .line 31
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;->dataMap:Ljava/util/List;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_a
    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 3

    .line 36
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;->dataMap:Ljava/util/List;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    goto :goto_c

    :cond_6
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    :goto_c
    return-object p1
.end method

.method public getItemId(I)J
    .registers 4

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 9

    const/4 v0, 0x0

    if-nez p2, :cond_33

    .line 48
    new-instance p2, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter$ViewHolder;

    const/4 v1, 0x0

    invoke-direct {p2, p0, v1}, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter$ViewHolder;-><init>(Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;Lcom/chipsea/btcontrol/adapter/ReportDataAdapter$1;)V

    .line 49
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;->mInflater:Landroid/view/LayoutInflater;

    sget v2, Lcom/leaone/btcontrol/main/R$layout;->item_roledata_gridview:I

    invoke-virtual {v1, v2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    .line 50
    sget v1, Lcom/leaone/btcontrol/main/R$id;->item_roledata_name:I

    invoke-virtual {p3, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, p2, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter$ViewHolder;->name:Lcom/chipsea/view/text/CustomTextView;

    .line 51
    sget v1, Lcom/leaone/btcontrol/main/R$id;->item_roledata_standard:I

    invoke-virtual {p3, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, p2, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter$ViewHolder;->standard:Lcom/chipsea/view/text/CustomTextView;

    .line 52
    sget v1, Lcom/leaone/btcontrol/main/R$id;->item_roledata_value:I

    invoke-virtual {p3, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, p2, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    .line 53
    invoke-virtual {p3, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_3c

    .line 55
    :cond_33
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter$ViewHolder;

    move-object v4, p3

    move-object p3, p2

    move-object p2, v4

    .line 57
    :goto_3c
    iget-object v1, p2, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter$ViewHolder;->name:Lcom/chipsea/view/text/CustomTextView;

    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;->dataMap:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    const-string v3, "name"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 58
    iget-object v1, p2, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter$ViewHolder;->standard:Lcom/chipsea/view/text/CustomTextView;

    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;->dataMap:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    const-string v3, "standardName"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 59
    iget-object v1, p2, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter$ViewHolder;->standard:Lcom/chipsea/view/text/CustomTextView;

    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;->dataMap:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    const-string v3, "standardImage"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setBackgroundResource(I)V

    .line 60
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;->context:Landroid/content/Context;

    sget v2, Lcom/leaone/btcontrol/main/R$string;->reportNoData:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;->dataMap:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    const-string v3, "value"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b3

    .line 61
    iget-object v0, p2, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    const/16 v1, 0x2a

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setTextSize(I)V

    .line 62
    iget-object v0, p2, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter$ViewHolder;->standard:Lcom/chipsea/view/text/CustomTextView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setVisibility(I)V

    goto :goto_bf

    .line 64
    :cond_b3
    iget-object v1, p2, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    const/16 v2, 0x3e

    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setTextSize(I)V

    .line 65
    iget-object v1, p2, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter$ViewHolder;->standard:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v1, v0}, Lcom/chipsea/view/text/CustomTextView;->setVisibility(I)V

    .line 67
    :goto_bf
    iget-object p2, p2, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;->dataMap:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    return-object p3
.end method

.method public update(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;)V"
        }
    .end annotation

    .line 72
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;->dataMap:Ljava/util/List;

    .line 73
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;->notifyDataSetChanged()V

    return-void
.end method
