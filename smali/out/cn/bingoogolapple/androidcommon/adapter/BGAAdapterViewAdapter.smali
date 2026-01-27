.class public abstract Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;
.super Landroid/widget/BaseAdapter;
.source "BGAAdapterViewAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<M:",
        "Ljava/lang/Object;",
        ">",
        "Landroid/widget/BaseAdapter;"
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


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 3

    .line 40
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 41
    iput-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->mContext:Landroid/content/Context;

    .line 42
    iput p2, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->mItemLayoutId:I

    .line 43
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->mDatas:Ljava/util/List;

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

    .line 200
    invoke-virtual {p0, v0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->addItem(ILjava/lang/Object;)V

    return-void
.end method

.method public addItem(ILjava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITM;)V"
        }
    .end annotation

    .line 190
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->mDatas:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 191
    invoke-virtual {p0}, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public addLastItem(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TM;)V"
        }
    .end annotation

    .line 209
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->mDatas:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0, v0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->addItem(ILjava/lang/Object;)V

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

    if-eqz p1, :cond_e

    .line 136
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->mDatas:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {v0, v1, p1}, Ljava/util/List;->addAll(ILjava/util/Collection;)Z

    .line 137
    invoke-virtual {p0}, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->notifyDataSetChanged()V

    :cond_e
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

    if-eqz p1, :cond_b

    .line 124
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->mDatas:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Ljava/util/List;->addAll(ILjava/util/Collection;)Z

    .line 125
    invoke-virtual {p0}, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->notifyDataSetChanged()V

    :cond_b
    return-void
.end method

.method public clear()V
    .registers 2

    .line 159
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->mDatas:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 160
    invoke-virtual {p0}, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->notifyDataSetChanged()V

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

.method public getCount()I
    .registers 2

    .line 48
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->mDatas:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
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

    .line 114
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->mDatas:Ljava/util/List;

    return-object v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TM;"
        }
    .end annotation

    .line 53
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->mDatas:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .registers 4

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 5

    .line 63
    iget v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->mItemLayoutId:I

    invoke-static {p2, p3, v0}, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewHolder;->dequeueReusableAdapterViewHolder(Landroid/view/View;Landroid/view/ViewGroup;I)Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewHolder;

    move-result-object p2

    .line 64
    invoke-virtual {p2}, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewHolder;->getViewHolderHelper()Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;

    move-result-object p3

    invoke-virtual {p3, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->setPosition(I)V

    .line 65
    invoke-virtual {p2}, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewHolder;->getViewHolderHelper()Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;

    move-result-object p3

    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->mOnItemChildClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildClickListener;

    invoke-virtual {p3, v0}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->setOnItemChildClickListener(Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildClickListener;)V

    .line 66
    invoke-virtual {p2}, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewHolder;->getViewHolderHelper()Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;

    move-result-object p3

    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->mOnItemChildLongClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildLongClickListener;

    invoke-virtual {p3, v0}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->setOnItemChildLongClickListener(Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildLongClickListener;)V

    .line 67
    invoke-virtual {p2}, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewHolder;->getViewHolderHelper()Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;

    move-result-object p3

    invoke-virtual {p0, p3}, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->setItemChildListener(Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;)V

    .line 69
    invoke-virtual {p2}, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewHolder;->getViewHolderHelper()Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;

    move-result-object p3

    invoke-virtual {p0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, p3, p1, v0}, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->fillData(Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;ILjava/lang/Object;)V

    .line 70
    invoke-virtual {p2}, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewHolder;->getConvertView()Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public moveItem(II)V
    .registers 4

    .line 240
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->mDatas:Ljava/util/List;

    invoke-static {v0, p1, p2}, Ljava/util/Collections;->swap(Ljava/util/List;II)V

    .line 241
    invoke-virtual {p0}, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public removeItem(I)V
    .registers 3

    .line 169
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->mDatas:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 170
    invoke-virtual {p0}, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public removeItem(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TM;)V"
        }
    .end annotation

    .line 179
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->mDatas:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 180
    invoke-virtual {p0}, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->notifyDataSetChanged()V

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

    .line 148
    iput-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->mDatas:Ljava/util/List;

    goto :goto_a

    .line 150
    :cond_5
    iget-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->mDatas:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 152
    :goto_a
    invoke-virtual {p0}, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setItem(ILjava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITM;)V"
        }
    .end annotation

    .line 219
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->mDatas:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 220
    invoke-virtual {p0}, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setItem(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TM;TM;)V"
        }
    .end annotation

    .line 230
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->mDatas:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->setItem(ILjava/lang/Object;)V

    return-void
.end method

.method protected setItemChildListener(Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;)V
    .registers 2

    return-void
.end method

.method public setOnItemChildClickListener(Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildClickListener;)V
    .registers 2

    .line 96
    iput-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->mOnItemChildClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildClickListener;

    return-void
.end method

.method public setOnItemChildLongClickListener(Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildLongClickListener;)V
    .registers 2

    .line 105
    iput-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAAdapterViewAdapter;->mOnItemChildLongClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildLongClickListener;

    return-void
.end method
