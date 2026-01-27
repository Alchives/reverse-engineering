.class public abstract Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "BGARecyclerViewAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<M:",
        "Ljava/lang/Object;",
        ">",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field protected mContext:Landroid/content/Context;

.field protected mDatas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TM;>;"
        }
    .end annotation
.end field

.field protected final mItemLayoutId:I

.field protected mOnItemChildClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildClickListener;

.field protected mOnItemChildLongClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildLongClickListener;

.field private mOnRVItemClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnRVItemClickListener;

.field private mOnRVItemLongClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnRVItemLongClickListener;

.field protected mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView;I)V
    .registers 3

    .line 42
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 43
    iput-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 44
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mContext:Landroid/content/Context;

    .line 45
    iput p2, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mItemLayoutId:I

    .line 46
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mDatas:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addFirstItem(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TM;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 216
    invoke-virtual {p0, v0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->addItem(ILjava/lang/Object;)V

    return-void
.end method

.method public addItem(ILjava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITM;)V"
        }
    .end annotation

    .line 206
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mDatas:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 207
    invoke-virtual {p0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->notifyItemInserted(I)V

    return-void
.end method

.method public addLastItem(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TM;)V"
        }
    .end annotation

    .line 225
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mDatas:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0, v0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->addItem(ILjava/lang/Object;)V

    return-void
.end method

.method public addMoreDatas(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TM;>;)V"
        }
    .end annotation

    if-eqz p1, :cond_18

    .line 153
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mDatas:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {v0, v1, p1}, Ljava/util/List;->addAll(ILjava/util/Collection;)Z

    .line 154
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mDatas:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->notifyItemRangeInserted(II)V

    :cond_18
    return-void
.end method

.method public addNewDatas(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TM;>;)V"
        }
    .end annotation

    if-eqz p1, :cond_f

    .line 141
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mDatas:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Ljava/util/List;->addAll(ILjava/util/Collection;)Z

    .line 142
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {p0, v1, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->notifyItemRangeInserted(II)V

    :cond_f
    return-void
.end method

.method public clear()V
    .registers 2

    .line 176
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mDatas:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 177
    invoke-virtual {p0}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method protected abstract fillData(Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;ILjava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;",
            "ITM;)V"
        }
    .end annotation
.end method

.method public getDatas()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TM;>;"
        }
    .end annotation

    .line 131
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mDatas:Ljava/util/List;

    return-object v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TM;"
        }
    .end annotation

    .line 122
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mDatas:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemCount()I
    .registers 2

    .line 51
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mDatas:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public moveItem(II)V
    .registers 4

    .line 256
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mDatas:Ljava/util/List;

    invoke-static {v0, p1, p2}, Ljava/util/Collections;->swap(Ljava/util/List;II)V

    .line 257
    invoke-virtual {p0, p1, p2}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->notifyItemMoved(II)V

    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .registers 3

    .line 31
    check-cast p1, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;

    invoke-virtual {p0, p1, p2}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->onBindViewHolder(Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;I)V
    .registers 4

    .line 73
    invoke-virtual {p1}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;->getViewHolderHelper()Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;

    move-result-object p1

    invoke-virtual {p0, p2}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->fillData(Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;ILjava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .registers 3

    .line 31
    invoke-virtual {p0, p1, p2}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;
    .registers 7

    .line 56
    new-instance p2, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;

    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    iget v2, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mItemLayoutId:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, p1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iget-object v1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mOnRVItemClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnRVItemClickListener;

    iget-object v2, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mOnRVItemLongClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnRVItemLongClickListener;

    invoke-direct {p2, v0, p1, v1, v2}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;-><init>(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;Lcn/bingoogolapple/androidcommon/adapter/BGAOnRVItemClickListener;Lcn/bingoogolapple/androidcommon/adapter/BGAOnRVItemLongClickListener;)V

    .line 57
    invoke-virtual {p2}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;->getViewHolderHelper()Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;

    move-result-object p1

    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mOnItemChildClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildClickListener;

    invoke-virtual {p1, v0}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->setOnItemChildClickListener(Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildClickListener;)V

    .line 58
    invoke-virtual {p2}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;->getViewHolderHelper()Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;

    move-result-object p1

    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mOnItemChildLongClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildLongClickListener;

    invoke-virtual {p1, v0}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->setOnItemChildLongClickListener(Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildLongClickListener;)V

    .line 59
    invoke-virtual {p2}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;->getViewHolderHelper()Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->setItemChildListener(Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;)V

    return-object p2
.end method

.method public removeItem(I)V
    .registers 3

    .line 186
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mDatas:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 187
    invoke-virtual {p0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->notifyItemRemoved(I)V

    return-void
.end method

.method public removeItem(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TM;)V"
        }
    .end annotation

    .line 196
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mDatas:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->removeItem(I)V

    return-void
.end method

.method public setDatas(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TM;>;)V"
        }
    .end annotation

    if-eqz p1, :cond_5

    .line 165
    iput-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mDatas:Ljava/util/List;

    goto :goto_a

    .line 167
    :cond_5
    iget-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mDatas:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 169
    :goto_a
    invoke-virtual {p0}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setItem(ILjava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITM;)V"
        }
    .end annotation

    .line 235
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mDatas:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 236
    invoke-virtual {p0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->notifyItemChanged(I)V

    return-void
.end method

.method public setItem(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TM;TM;)V"
        }
    .end annotation

    .line 246
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mDatas:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->setItem(ILjava/lang/Object;)V

    return-void
.end method

.method protected setItemChildListener(Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;)V
    .registers 2

    return-void
.end method

.method public setOnItemChildClickListener(Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildClickListener;)V
    .registers 2

    .line 109
    iput-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mOnItemChildClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildClickListener;

    return-void
.end method

.method public setOnItemChildLongClickListener(Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildLongClickListener;)V
    .registers 2

    .line 118
    iput-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mOnItemChildLongClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildLongClickListener;

    return-void
.end method

.method public setOnRVItemClickListener(Lcn/bingoogolapple/androidcommon/adapter/BGAOnRVItemClickListener;)V
    .registers 2

    .line 91
    iput-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mOnRVItemClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnRVItemClickListener;

    return-void
.end method

.method public setOnRVItemLongClickListener(Lcn/bingoogolapple/androidcommon/adapter/BGAOnRVItemLongClickListener;)V
    .registers 2

    .line 100
    iput-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewAdapter;->mOnRVItemLongClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnRVItemLongClickListener;

    return-void
.end method
