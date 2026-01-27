.class public Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildGridViewHolder;
.super Lcom/chipsea/view/complexlistview/BaseHolder;
.source "HistoryDataChildGridViewHolder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chipsea/view/complexlistview/BaseHolder<",
        "Ljava/util/List<",
        "Lcom/chipsea/btcontrol/helper/RoleDataItemParam;",
        ">;>;"
    }
.end annotation


# instance fields
.field recyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field screenWidth:I


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    .line 33
    invoke-direct {p0, p1}, Lcom/chipsea/view/complexlistview/BaseHolder;-><init>(Landroid/view/View;)V

    .line 34
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildGridViewHolder;->itemView:Landroid/view/View;

    sget v0, Lcom/leaone/btcontrol/main/R$id;->item_history_data_child_list:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildGridViewHolder;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 35
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildGridViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/chipsea/code/util/ScreenUtils;->getScreenWidth(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildGridViewHolder;->screenWidth:I

    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup;)V
    .registers 5

    .line 29
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$layout;->item_history_data_child_grid:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildGridViewHolder;-><init>(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic refreshData(Ljava/lang/Object;I)V
    .registers 3

    .line 23
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1, p2}, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildGridViewHolder;->refreshData(Ljava/util/List;I)V

    return-void
.end method

.method public refreshData(Ljava/util/List;I)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/btcontrol/helper/RoleDataItemParam;",
            ">;I)V"
        }
    .end annotation

    .line 40
    invoke-super {p0, p1, p2}, Lcom/chipsea/view/complexlistview/BaseHolder;->refreshData(Ljava/lang/Object;I)V

    .line 41
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildGridViewHolder;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Landroidx/recyclerview/widget/GridLayoutManager;

    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildGridViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x2

    const/4 v5, 0x3

    if-ne v3, v4, :cond_16

    goto :goto_17

    :cond_16
    const/4 v4, 0x3

    :goto_17
    invoke-direct {v1, v2, v4}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 42
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildGridViewHolder;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 43
    iget v1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildGridViewHolder;->screenWidth:I

    div-int/2addr v1, v5

    int-to-float v2, v1

    .line 44
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    rem-int/2addr v3, v5

    if-nez v3, :cond_39

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    div-int/2addr v3, v5

    int-to-float v3, v3

    const v4, 0x3d4ccccd    # 0.05f

    add-float/2addr v3, v4

    goto :goto_41

    :cond_39
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    div-int/2addr v3, v5

    add-int/lit8 v3, v3, 0x1

    int-to-float v3, v3

    :goto_41
    mul-float v2, v2, v3

    float-to-int v2, v2

    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 45
    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildGridViewHolder;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 46
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildGridViewHolder;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Lcom/chipsea/btcontrol/adapter/HistoryDataChildAdpter;

    invoke-direct {v2, p1, v1, p2}, Lcom/chipsea/btcontrol/adapter/HistoryDataChildAdpter;-><init>(Ljava/util/List;II)V

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-void
.end method
