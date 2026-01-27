.class public Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "BGARecyclerViewHolder.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field protected mContext:Landroid/content/Context;

.field protected mOnRVItemClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnRVItemClickListener;

.field protected mOnRVItemLongClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnRVItemLongClickListener;

.field protected mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field protected mViewHolderHelper:Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;Lcn/bingoogolapple/androidcommon/adapter/BGAOnRVItemClickListener;Lcn/bingoogolapple/androidcommon/adapter/BGAOnRVItemLongClickListener;)V
    .registers 5

    .line 36
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 37
    iput-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 38
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;->mContext:Landroid/content/Context;

    .line 39
    iput-object p3, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;->mOnRVItemClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnRVItemClickListener;

    .line 40
    iput-object p4, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;->mOnRVItemLongClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnRVItemLongClickListener;

    .line 41
    invoke-virtual {p2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 42
    invoke-virtual {p2, p0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 43
    new-instance p1, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;

    iget-object p2, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object p3, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;->itemView:Landroid/view/View;

    invoke-direct {p1, p2, p3}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;-><init>(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;)V

    iput-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;->mViewHolderHelper:Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;

    .line 44
    invoke-virtual {p1, p0}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->setRecyclerViewHolder(Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;)V

    return-void
.end method


# virtual methods
.method public getViewHolderHelper()Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;
    .registers 2

    .line 48
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;->mViewHolderHelper:Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 53
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    iget-object v1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v1

    if-ne v0, v1, :cond_19

    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;->mOnRVItemClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnRVItemClickListener;

    if-eqz v0, :cond_19

    .line 54
    iget-object v1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;->getAdapterPosition()I

    move-result v2

    invoke-interface {v0, v1, p1, v2}, Lcn/bingoogolapple/androidcommon/adapter/BGAOnRVItemClickListener;->onRVItemClick(Landroid/view/ViewGroup;Landroid/view/View;I)V

    :cond_19
    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .registers 5

    .line 60
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    iget-object v1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v1

    if-ne v0, v1, :cond_1b

    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;->mOnRVItemLongClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnRVItemLongClickListener;

    if-eqz v0, :cond_1b

    .line 61
    iget-object v1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;->getAdapterPosition()I

    move-result v2

    invoke-interface {v0, v1, p1, v2}, Lcn/bingoogolapple/androidcommon/adapter/BGAOnRVItemLongClickListener;->onRVItemLongClick(Landroid/view/ViewGroup;Landroid/view/View;I)Z

    move-result p1

    return p1

    :cond_1b
    const/4 p1, 0x0

    return p1
.end method
