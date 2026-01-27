.class public Lzrc/widget/HeaderViewListAdapter;
.super Ljava/lang/Object;
.source "HeaderViewListAdapter.java"

# interfaces
.implements Landroid/widget/WrapperListAdapter;


# static fields
.field static final EMPTY_INFO_LIST:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lzrc/widget/ZrcListView$FixedViewInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mAdapter:Landroid/widget/ListAdapter;

.field mAreAllFixedViewsSelectable:Z

.field mFooterViewInfos:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lzrc/widget/ZrcListView$FixedViewInfo;",
            ">;"
        }
    .end annotation
.end field

.field mHeaderViewInfos:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lzrc/widget/ZrcListView$FixedViewInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lzrc/widget/HeaderViewListAdapter;->EMPTY_INFO_LIST:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ListAdapter;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lzrc/widget/ZrcListView$FixedViewInfo;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lzrc/widget/ZrcListView$FixedViewInfo;",
            ">;",
            "Landroid/widget/ListAdapter;",
            ")V"
        }
    .end annotation

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p3, p0, Lzrc/widget/HeaderViewListAdapter;->mAdapter:Landroid/widget/ListAdapter;

    if-nez p1, :cond_c

    .line 53
    sget-object p1, Lzrc/widget/HeaderViewListAdapter;->EMPTY_INFO_LIST:Ljava/util/ArrayList;

    iput-object p1, p0, Lzrc/widget/HeaderViewListAdapter;->mHeaderViewInfos:Ljava/util/ArrayList;

    goto :goto_e

    .line 55
    :cond_c
    iput-object p1, p0, Lzrc/widget/HeaderViewListAdapter;->mHeaderViewInfos:Ljava/util/ArrayList;

    :goto_e
    if-nez p2, :cond_15

    .line 59
    sget-object p1, Lzrc/widget/HeaderViewListAdapter;->EMPTY_INFO_LIST:Ljava/util/ArrayList;

    iput-object p1, p0, Lzrc/widget/HeaderViewListAdapter;->mFooterViewInfos:Ljava/util/ArrayList;

    goto :goto_17

    .line 61
    :cond_15
    iput-object p2, p0, Lzrc/widget/HeaderViewListAdapter;->mFooterViewInfos:Ljava/util/ArrayList;

    .line 64
    :goto_17
    iget-object p1, p0, Lzrc/widget/HeaderViewListAdapter;->mHeaderViewInfos:Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Lzrc/widget/HeaderViewListAdapter;->areAllListInfosSelectable(Ljava/util/ArrayList;)Z

    move-result p1

    if-eqz p1, :cond_29

    iget-object p1, p0, Lzrc/widget/HeaderViewListAdapter;->mFooterViewInfos:Ljava/util/ArrayList;

    .line 65
    invoke-direct {p0, p1}, Lzrc/widget/HeaderViewListAdapter;->areAllListInfosSelectable(Ljava/util/ArrayList;)Z

    move-result p1

    if-eqz p1, :cond_29

    const/4 p1, 0x1

    goto :goto_2a

    :cond_29
    const/4 p1, 0x0

    :goto_2a
    iput-boolean p1, p0, Lzrc/widget/HeaderViewListAdapter;->mAreAllFixedViewsSelectable:Z

    return-void
.end method

.method private areAllListInfosSelectable(Ljava/util/ArrayList;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lzrc/widget/ZrcListView$FixedViewInfo;",
            ">;)Z"
        }
    .end annotation

    if-eqz p1, :cond_18

    .line 83
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lzrc/widget/ZrcListView$FixedViewInfo;

    .line 84
    iget-boolean v0, v0, Lzrc/widget/ZrcListView$FixedViewInfo;->isSelectable:Z

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return p1

    :cond_18
    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method public areAllItemsEnabled()Z
    .registers 4

    .line 135
    iget-object v0, p0, Lzrc/widget/HeaderViewListAdapter;->mAdapter:Landroid/widget/ListAdapter;

    const/4 v1, 0x1

    if-eqz v0, :cond_11

    .line 136
    iget-boolean v2, p0, Lzrc/widget/HeaderViewListAdapter;->mAreAllFixedViewsSelectable:Z

    if-eqz v2, :cond_10

    invoke-interface {v0}, Landroid/widget/ListAdapter;->areAllItemsEnabled()Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_11

    :cond_10
    const/4 v1, 0x0

    :cond_11
    :goto_11
    return v1
.end method

.method public getCount()I
    .registers 3

    .line 126
    iget-object v0, p0, Lzrc/widget/HeaderViewListAdapter;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v0, :cond_15

    .line 127
    invoke-virtual {p0}, Lzrc/widget/HeaderViewListAdapter;->getFootersCount()I

    move-result v0

    invoke-virtual {p0}, Lzrc/widget/HeaderViewListAdapter;->getHeadersCount()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lzrc/widget/HeaderViewListAdapter;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v1}, Landroid/widget/ListAdapter;->getCount()I

    move-result v1

    :goto_13
    add-int/2addr v0, v1

    return v0

    .line 129
    :cond_15
    invoke-virtual {p0}, Lzrc/widget/HeaderViewListAdapter;->getFootersCount()I

    move-result v0

    invoke-virtual {p0}, Lzrc/widget/HeaderViewListAdapter;->getHeadersCount()I

    move-result v1

    goto :goto_13
.end method

.method public getFootersCount()I
    .registers 2

    .line 73
    iget-object v0, p0, Lzrc/widget/HeaderViewListAdapter;->mFooterViewInfos:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getHeadersCount()I
    .registers 2

    .line 69
    iget-object v0, p0, Lzrc/widget/HeaderViewListAdapter;->mHeaderViewInfos:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 4

    .line 167
    invoke-virtual {p0}, Lzrc/widget/HeaderViewListAdapter;->getHeadersCount()I

    move-result v0

    if-ge p1, v0, :cond_11

    .line 169
    iget-object v0, p0, Lzrc/widget/HeaderViewListAdapter;->mHeaderViewInfos:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lzrc/widget/ZrcListView$FixedViewInfo;

    iget-object p1, p1, Lzrc/widget/ZrcListView$FixedViewInfo;->data:Ljava/lang/Object;

    return-object p1

    :cond_11
    sub-int/2addr p1, v0

    const/4 v0, 0x0

    .line 175
    iget-object v1, p0, Lzrc/widget/HeaderViewListAdapter;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v1, :cond_24

    .line 176
    invoke-interface {v1}, Landroid/widget/ListAdapter;->getCount()I

    move-result v0

    if-ge p1, v0, :cond_24

    .line 178
    iget-object v0, p0, Lzrc/widget/HeaderViewListAdapter;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v0, p1}, Landroid/widget/ListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 183
    :cond_24
    iget-object v1, p0, Lzrc/widget/HeaderViewListAdapter;->mFooterViewInfos:Ljava/util/ArrayList;

    sub-int/2addr p1, v0

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lzrc/widget/ZrcListView$FixedViewInfo;

    iget-object p1, p1, Lzrc/widget/ZrcListView$FixedViewInfo;->data:Ljava/lang/Object;

    return-object p1
.end method

.method public getItemId(I)J
    .registers 4

    .line 188
    invoke-virtual {p0}, Lzrc/widget/HeaderViewListAdapter;->getHeadersCount()I

    move-result v0

    .line 189
    iget-object v1, p0, Lzrc/widget/HeaderViewListAdapter;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v1, :cond_18

    if-lt p1, v0, :cond_18

    sub-int/2addr p1, v0

    .line 191
    invoke-interface {v1}, Landroid/widget/ListAdapter;->getCount()I

    move-result v0

    if-ge p1, v0, :cond_18

    .line 193
    iget-object v0, p0, Lzrc/widget/HeaderViewListAdapter;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v0, p1}, Landroid/widget/ListAdapter;->getItemId(I)J

    move-result-wide v0

    return-wide v0

    :cond_18
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public getItemViewType(I)I
    .registers 4

    .line 231
    invoke-virtual {p0}, Lzrc/widget/HeaderViewListAdapter;->getHeadersCount()I

    move-result v0

    .line 232
    iget-object v1, p0, Lzrc/widget/HeaderViewListAdapter;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v1, :cond_18

    if-lt p1, v0, :cond_18

    sub-int/2addr p1, v0

    .line 234
    invoke-interface {v1}, Landroid/widget/ListAdapter;->getCount()I

    move-result v0

    if-ge p1, v0, :cond_18

    .line 236
    iget-object v0, p0, Lzrc/widget/HeaderViewListAdapter;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v0, p1}, Landroid/widget/ListAdapter;->getItemViewType(I)I

    move-result p1

    return p1

    :cond_18
    const/4 p1, -0x2

    return p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 6

    .line 210
    invoke-virtual {p0}, Lzrc/widget/HeaderViewListAdapter;->getHeadersCount()I

    move-result v0

    if-ge p1, v0, :cond_11

    .line 212
    iget-object p2, p0, Lzrc/widget/HeaderViewListAdapter;->mHeaderViewInfos:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lzrc/widget/ZrcListView$FixedViewInfo;

    iget-object p1, p1, Lzrc/widget/ZrcListView$FixedViewInfo;->view:Landroid/view/View;

    return-object p1

    :cond_11
    sub-int/2addr p1, v0

    const/4 v0, 0x0

    .line 218
    iget-object v1, p0, Lzrc/widget/HeaderViewListAdapter;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v1, :cond_24

    .line 219
    invoke-interface {v1}, Landroid/widget/ListAdapter;->getCount()I

    move-result v0

    if-ge p1, v0, :cond_24

    .line 221
    iget-object v0, p0, Lzrc/widget/HeaderViewListAdapter;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v0, p1, p2, p3}, Landroid/widget/ListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 226
    :cond_24
    iget-object p2, p0, Lzrc/widget/HeaderViewListAdapter;->mFooterViewInfos:Ljava/util/ArrayList;

    sub-int/2addr p1, v0

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lzrc/widget/ZrcListView$FixedViewInfo;

    iget-object p1, p1, Lzrc/widget/ZrcListView$FixedViewInfo;->view:Landroid/view/View;

    return-object p1
.end method

.method public getViewTypeCount()I
    .registers 2

    .line 245
    iget-object v0, p0, Lzrc/widget/HeaderViewListAdapter;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v0, :cond_9

    .line 246
    invoke-interface {v0}, Landroid/widget/ListAdapter;->getViewTypeCount()I

    move-result v0

    return v0

    :cond_9
    const/4 v0, 0x1

    return v0
.end method

.method public getWrappedAdapter()Landroid/widget/ListAdapter;
    .registers 2

    .line 267
    iget-object v0, p0, Lzrc/widget/HeaderViewListAdapter;->mAdapter:Landroid/widget/ListAdapter;

    return-object v0
.end method

.method public hasStableIds()Z
    .registers 2

    .line 201
    iget-object v0, p0, Lzrc/widget/HeaderViewListAdapter;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v0, :cond_9

    .line 202
    invoke-interface {v0}, Landroid/widget/ListAdapter;->hasStableIds()Z

    move-result v0

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public isEmpty()Z
    .registers 2

    .line 78
    iget-object v0, p0, Lzrc/widget/HeaderViewListAdapter;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v0, :cond_d

    invoke-interface {v0}, Landroid/widget/ListAdapter;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 v0, 0x0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 v0, 0x1

    :goto_e
    return v0
.end method

.method public isEnabled(I)Z
    .registers 4

    .line 145
    invoke-virtual {p0}, Lzrc/widget/HeaderViewListAdapter;->getHeadersCount()I

    move-result v0

    if-ge p1, v0, :cond_11

    .line 147
    iget-object v0, p0, Lzrc/widget/HeaderViewListAdapter;->mHeaderViewInfos:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lzrc/widget/ZrcListView$FixedViewInfo;

    iget-boolean p1, p1, Lzrc/widget/ZrcListView$FixedViewInfo;->isSelectable:Z

    return p1

    :cond_11
    sub-int/2addr p1, v0

    const/4 v0, 0x0

    .line 153
    iget-object v1, p0, Lzrc/widget/HeaderViewListAdapter;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v1, :cond_24

    .line 154
    invoke-interface {v1}, Landroid/widget/ListAdapter;->getCount()I

    move-result v0

    if-ge p1, v0, :cond_24

    .line 156
    iget-object v0, p0, Lzrc/widget/HeaderViewListAdapter;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v0, p1}, Landroid/widget/ListAdapter;->isEnabled(I)Z

    move-result p1

    return p1

    .line 161
    :cond_24
    iget-object v1, p0, Lzrc/widget/HeaderViewListAdapter;->mFooterViewInfos:Ljava/util/ArrayList;

    sub-int/2addr p1, v0

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lzrc/widget/ZrcListView$FixedViewInfo;

    iget-boolean p1, p1, Lzrc/widget/ZrcListView$FixedViewInfo;->isSelectable:Z

    return p1
.end method

.method public registerDataSetObserver(Landroid/database/DataSetObserver;)V
    .registers 3

    .line 253
    iget-object v0, p0, Lzrc/widget/HeaderViewListAdapter;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v0, :cond_7

    .line 254
    invoke-interface {v0, p1}, Landroid/widget/ListAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    :cond_7
    return-void
.end method

.method public removeFooter(Landroid/view/View;)Z
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 109
    :goto_2
    iget-object v2, p0, Lzrc/widget/HeaderViewListAdapter;->mFooterViewInfos:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_33

    .line 110
    iget-object v2, p0, Lzrc/widget/HeaderViewListAdapter;->mFooterViewInfos:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lzrc/widget/ZrcListView$FixedViewInfo;

    .line 111
    iget-object v2, v2, Lzrc/widget/ZrcListView$FixedViewInfo;->view:Landroid/view/View;

    if-ne v2, p1, :cond_30

    .line 112
    iget-object p1, p0, Lzrc/widget/HeaderViewListAdapter;->mFooterViewInfos:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 114
    iget-object p1, p0, Lzrc/widget/HeaderViewListAdapter;->mHeaderViewInfos:Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Lzrc/widget/HeaderViewListAdapter;->areAllListInfosSelectable(Ljava/util/ArrayList;)Z

    move-result p1

    const/4 v1, 0x1

    if-eqz p1, :cond_2d

    iget-object p1, p0, Lzrc/widget/HeaderViewListAdapter;->mFooterViewInfos:Ljava/util/ArrayList;

    .line 115
    invoke-direct {p0, p1}, Lzrc/widget/HeaderViewListAdapter;->areAllListInfosSelectable(Ljava/util/ArrayList;)Z

    move-result p1

    if-eqz p1, :cond_2d

    const/4 v0, 0x1

    :cond_2d
    iput-boolean v0, p0, Lzrc/widget/HeaderViewListAdapter;->mAreAllFixedViewsSelectable:Z

    return v1

    :cond_30
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_33
    return v0
.end method

.method public removeHeader(Landroid/view/View;)Z
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 93
    :goto_2
    iget-object v2, p0, Lzrc/widget/HeaderViewListAdapter;->mHeaderViewInfos:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_33

    .line 94
    iget-object v2, p0, Lzrc/widget/HeaderViewListAdapter;->mHeaderViewInfos:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lzrc/widget/ZrcListView$FixedViewInfo;

    .line 95
    iget-object v2, v2, Lzrc/widget/ZrcListView$FixedViewInfo;->view:Landroid/view/View;

    if-ne v2, p1, :cond_30

    .line 96
    iget-object p1, p0, Lzrc/widget/HeaderViewListAdapter;->mHeaderViewInfos:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 98
    iget-object p1, p0, Lzrc/widget/HeaderViewListAdapter;->mHeaderViewInfos:Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Lzrc/widget/HeaderViewListAdapter;->areAllListInfosSelectable(Ljava/util/ArrayList;)Z

    move-result p1

    const/4 v1, 0x1

    if-eqz p1, :cond_2d

    iget-object p1, p0, Lzrc/widget/HeaderViewListAdapter;->mFooterViewInfos:Ljava/util/ArrayList;

    .line 99
    invoke-direct {p0, p1}, Lzrc/widget/HeaderViewListAdapter;->areAllListInfosSelectable(Ljava/util/ArrayList;)Z

    move-result p1

    if-eqz p1, :cond_2d

    const/4 v0, 0x1

    :cond_2d
    iput-boolean v0, p0, Lzrc/widget/HeaderViewListAdapter;->mAreAllFixedViewsSelectable:Z

    return v1

    :cond_30
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_33
    return v0
.end method

.method public unregisterDataSetObserver(Landroid/database/DataSetObserver;)V
    .registers 3

    .line 260
    iget-object v0, p0, Lzrc/widget/HeaderViewListAdapter;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v0, :cond_7

    .line 261
    invoke-interface {v0, p1}, Landroid/widget/ListAdapter;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V

    :cond_7
    return-void
.end method
