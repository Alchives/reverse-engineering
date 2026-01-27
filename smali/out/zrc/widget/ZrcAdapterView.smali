.class abstract Lzrc/widget/ZrcAdapterView;
.super Landroid/view/ViewGroup;
.source "ZrcAdapterView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lzrc/widget/ZrcAdapterView$AdapterDataSetObserver;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Landroid/widget/Adapter;",
        ">",
        "Landroid/view/ViewGroup;"
    }
.end annotation


# static fields
.field public static final INVALID_POSITION:I = -0x1

.field public static final INVALID_ROW_ID:J = -0x8000000000000000L

.field public static final ITEM_VIEW_TYPE_HEADER_OR_FOOTER:I = -0x2

.field public static final ITEM_VIEW_TYPE_IGNORE:I = -0x1


# instance fields
.field mBlockLayoutRequests:Z

.field mDataChanged:Z

.field private mDesiredFocusableInTouchModeState:Z

.field private mDesiredFocusableState:Z

.field private mEmptyView:Landroid/view/View;

.field mFirstPosition:I

.field mFirstTop:I

.field mInLayout:Z

.field mItemCount:I

.field mOldItemCount:I

.field mOnItemClickListener:Lzrc/widget/ZrcListView$OnItemClickListener;

.field mOnItemLongClickListener:Lzrc/widget/ZrcListView$OnItemLongClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 24
    iput p1, p0, Lzrc/widget/ZrcAdapterView;->mFirstPosition:I

    .line 25
    iput p1, p0, Lzrc/widget/ZrcAdapterView;->mFirstTop:I

    .line 26
    iput-boolean p1, p0, Lzrc/widget/ZrcAdapterView;->mInLayout:Z

    .line 32
    iput-boolean p1, p0, Lzrc/widget/ZrcAdapterView;->mBlockLayoutRequests:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 42
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 24
    iput p1, p0, Lzrc/widget/ZrcAdapterView;->mFirstPosition:I

    .line 25
    iput p1, p0, Lzrc/widget/ZrcAdapterView;->mFirstTop:I

    .line 26
    iput-boolean p1, p0, Lzrc/widget/ZrcAdapterView;->mInLayout:Z

    .line 32
    iput-boolean p1, p0, Lzrc/widget/ZrcAdapterView;->mBlockLayoutRequests:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 46
    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 24
    iput p1, p0, Lzrc/widget/ZrcAdapterView;->mFirstPosition:I

    .line 25
    iput p1, p0, Lzrc/widget/ZrcAdapterView;->mFirstTop:I

    .line 26
    iput-boolean p1, p0, Lzrc/widget/ZrcAdapterView;->mInLayout:Z

    .line 32
    iput-boolean p1, p0, Lzrc/widget/ZrcAdapterView;->mBlockLayoutRequests:Z

    return-void
.end method

.method private updateEmptyStatus(Z)V
    .registers 4

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-eqz p1, :cond_14

    .line 199
    iget-object p1, p0, Lzrc/widget/ZrcAdapterView;->mEmptyView:Landroid/view/View;

    if-eqz p1, :cond_10

    .line 200
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 201
    invoke-virtual {p0, v0}, Lzrc/widget/ZrcAdapterView;->setVisibility(I)V

    goto :goto_1e

    .line 203
    :cond_10
    invoke-virtual {p0, v1}, Lzrc/widget/ZrcAdapterView;->setVisibility(I)V

    goto :goto_1e

    .line 206
    :cond_14
    iget-object p1, p0, Lzrc/widget/ZrcAdapterView;->mEmptyView:Landroid/view/View;

    if-eqz p1, :cond_1b

    .line 207
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 209
    :cond_1b
    invoke-virtual {p0, v1}, Lzrc/widget/ZrcAdapterView;->setVisibility(I)V

    :goto_1e
    return-void
.end method


# virtual methods
.method public addView(Landroid/view/View;)V
    .registers 2

    .line 83
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public addView(Landroid/view/View;I)V
    .registers 3

    .line 88
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .registers 4

    .line 98
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .registers 3

    .line 93
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method protected canAnimate()Z
    .registers 2

    .line 245
    invoke-super {p0}, Landroid/view/ViewGroup;->canAnimate()Z

    move-result v0

    if-eqz v0, :cond_c

    iget v0, p0, Lzrc/widget/ZrcAdapterView;->mItemCount:I

    if-lez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method checkFocus()V
    .registers 6

    .line 187
    invoke-virtual {p0}, Lzrc/widget/ZrcAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_11

    .line 188
    invoke-interface {v0}, Landroid/widget/Adapter;->getCount()I

    move-result v3

    if-nez v3, :cond_f

    goto :goto_11

    :cond_f
    const/4 v3, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 v3, 0x1

    :goto_12
    xor-int/2addr v3, v2

    if-eqz v3, :cond_1b

    .line 190
    iget-boolean v4, p0, Lzrc/widget/ZrcAdapterView;->mDesiredFocusableInTouchModeState:Z

    if-eqz v4, :cond_1b

    const/4 v4, 0x1

    goto :goto_1c

    :cond_1b
    const/4 v4, 0x0

    :goto_1c
    invoke-super {p0, v4}, Landroid/view/ViewGroup;->setFocusableInTouchMode(Z)V

    if-eqz v3, :cond_27

    .line 191
    iget-boolean v3, p0, Lzrc/widget/ZrcAdapterView;->mDesiredFocusableState:Z

    if-eqz v3, :cond_27

    const/4 v3, 0x1

    goto :goto_28

    :cond_27
    const/4 v3, 0x0

    :goto_28
    invoke-super {p0, v3}, Landroid/view/ViewGroup;->setFocusable(Z)V

    .line 192
    iget-object v3, p0, Lzrc/widget/ZrcAdapterView;->mEmptyView:Landroid/view/View;

    if-eqz v3, :cond_3b

    if-eqz v0, :cond_37

    .line 193
    invoke-interface {v0}, Landroid/widget/Adapter;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_38

    :cond_37
    const/4 v1, 0x1

    :cond_38
    invoke-direct {p0, v1}, Lzrc/widget/ZrcAdapterView;->updateEmptyStatus(Z)V

    :cond_3b
    return-void
.end method

.method protected dispatchRestoreInstanceState(Landroid/util/SparseArray;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Landroid/os/Parcelable;",
            ">;)V"
        }
    .end annotation

    .line 235
    invoke-virtual {p0, p1}, Lzrc/widget/ZrcAdapterView;->dispatchThawSelfOnly(Landroid/util/SparseArray;)V

    return-void
.end method

.method protected dispatchSaveInstanceState(Landroid/util/SparseArray;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Landroid/os/Parcelable;",
            ">;)V"
        }
    .end annotation

    .line 230
    invoke-virtual {p0, p1}, Lzrc/widget/ZrcAdapterView;->dispatchFreezeSelfOnly(Landroid/util/SparseArray;)V

    return-void
.end method

.method public abstract getAdapter()Landroid/widget/Adapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public getCount()I
    .registers 2

    .line 117
    iget v0, p0, Lzrc/widget/ZrcAdapterView;->mItemCount:I

    return v0
.end method

.method public getEmptyView()Landroid/view/View;
    .registers 2

    .line 151
    iget-object v0, p0, Lzrc/widget/ZrcAdapterView;->mEmptyView:Landroid/view/View;

    return-object v0
.end method

.method public getFirstVisiblePosition()I
    .registers 2

    .line 143
    iget v0, p0, Lzrc/widget/ZrcAdapterView;->mFirstPosition:I

    return v0
.end method

.method public getItemAtPosition(I)Ljava/lang/Object;
    .registers 3

    .line 214
    invoke-virtual {p0}, Lzrc/widget/ZrcAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    if-eqz v0, :cond_e

    if-gez p1, :cond_9

    goto :goto_e

    .line 215
    :cond_9
    invoke-interface {v0, p1}, Landroid/widget/Adapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    goto :goto_f

    :cond_e
    :goto_e
    const/4 p1, 0x0

    :goto_f
    return-object p1
.end method

.method public getItemIdAtPosition(I)J
    .registers 4

    .line 219
    invoke-virtual {p0}, Lzrc/widget/ZrcAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    if-eqz v0, :cond_e

    if-gez p1, :cond_9

    goto :goto_e

    .line 220
    :cond_9
    invoke-interface {v0, p1}, Landroid/widget/Adapter;->getItemId(I)J

    move-result-wide v0

    goto :goto_10

    :cond_e
    :goto_e
    const-wide/high16 v0, -0x8000000000000000L

    :goto_10
    return-wide v0
.end method

.method public getLastVisiblePosition()I
    .registers 3

    .line 147
    iget v0, p0, Lzrc/widget/ZrcAdapterView;->mFirstPosition:I

    invoke-virtual {p0}, Lzrc/widget/ZrcAdapterView;->getChildCount()I

    move-result v1

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public final getOnItemClickListener()Lzrc/widget/ZrcListView$OnItemClickListener;
    .registers 2

    .line 50
    iget-object v0, p0, Lzrc/widget/ZrcAdapterView;->mOnItemClickListener:Lzrc/widget/ZrcListView$OnItemClickListener;

    return-object v0
.end method

.method public final getOnItemLongClickListener()Lzrc/widget/ZrcListView$OnItemLongClickListener;
    .registers 2

    .line 67
    iget-object v0, p0, Lzrc/widget/ZrcAdapterView;->mOnItemLongClickListener:Lzrc/widget/ZrcListView$OnItemLongClickListener;

    return-object v0
.end method

.method public getPositionForView(Landroid/view/View;)I
    .registers 6

    :goto_0
    const/4 v0, -0x1

    .line 124
    :try_start_1
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_b
    .catch Ljava/lang/ClassCastException; {:try_start_1 .. :try_end_b} :catch_27

    if-nez v2, :cond_f

    move-object p1, v1

    goto :goto_0

    .line 133
    :cond_f
    invoke-virtual {p0}, Lzrc/widget/ZrcAdapterView;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_14
    if-ge v2, v1, :cond_27

    .line 135
    invoke-virtual {p0, v2}, Lzrc/widget/ZrcAdapterView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_24

    .line 136
    iget p1, p0, Lzrc/widget/ZrcAdapterView;->mFirstPosition:I

    add-int/2addr p1, v2

    return p1

    :cond_24
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    :catch_27
    :cond_27
    return v0
.end method

.method protected isSupportHardwareAccelerated()Z
    .registers 2

    const/16 v0, 0xb

    .line 250
    invoke-static {v0}, Lzrc/util/APIUtil;->isSupport(I)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-virtual {p0}, Lzrc/widget/ZrcAdapterView;->isHardwareAccelerated()Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method protected onDetachedFromWindow()V
    .registers 1

    .line 240
    invoke-super {p0}, Landroid/view/ViewGroup;->onDetachedFromWindow()V

    return-void
.end method

.method public performItemClick(Landroid/view/View;IJ)Z
    .registers 13

    .line 58
    iget-object v0, p0, Lzrc/widget/ZrcAdapterView;->mOnItemClickListener:Lzrc/widget/ZrcListView$OnItemClickListener;

    const/4 v1, 0x0

    if-eqz v0, :cond_15

    .line 59
    invoke-virtual {p0, v1}, Lzrc/widget/ZrcAdapterView;->playSoundEffect(I)V

    .line 60
    iget-object v2, p0, Lzrc/widget/ZrcAdapterView;->mOnItemClickListener:Lzrc/widget/ZrcListView$OnItemClickListener;

    move-object v3, p0

    check-cast v3, Lzrc/widget/ZrcListView;

    move-object v4, p1

    move v5, p2

    move-wide v6, p3

    invoke-interface/range {v2 .. v7}, Lzrc/widget/ZrcListView$OnItemClickListener;->onItemClick(Lzrc/widget/ZrcListView;Landroid/view/View;IJ)V

    const/4 p1, 0x1

    return p1

    :cond_15
    return v1
.end method

.method public removeAllViews()V
    .registers 2

    .line 113
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public removeView(Landroid/view/View;)V
    .registers 2

    .line 103
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public removeViewAt(I)V
    .registers 2

    .line 108
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public abstract setAdapter(Landroid/widget/Adapter;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation
.end method

.method public setEmptyView(Landroid/view/View;)V
    .registers 2

    .line 156
    iput-object p1, p0, Lzrc/widget/ZrcAdapterView;->mEmptyView:Landroid/view/View;

    .line 158
    invoke-virtual {p0}, Lzrc/widget/ZrcAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object p1

    if-eqz p1, :cond_11

    .line 159
    invoke-interface {p1}, Landroid/widget/Adapter;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_f

    goto :goto_11

    :cond_f
    const/4 p1, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 p1, 0x1

    .line 160
    :goto_12
    invoke-direct {p0, p1}, Lzrc/widget/ZrcAdapterView;->updateEmptyStatus(Z)V

    return-void
.end method

.method public setFocusable(Z)V
    .registers 5

    .line 165
    invoke-virtual {p0}, Lzrc/widget/ZrcAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_11

    .line 166
    invoke-interface {v0}, Landroid/widget/Adapter;->getCount()I

    move-result v0

    if-nez v0, :cond_f

    goto :goto_11

    :cond_f
    const/4 v0, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 v0, 0x1

    .line 168
    :goto_12
    iput-boolean p1, p0, Lzrc/widget/ZrcAdapterView;->mDesiredFocusableState:Z

    if-nez p1, :cond_18

    .line 170
    iput-boolean v2, p0, Lzrc/widget/ZrcAdapterView;->mDesiredFocusableInTouchModeState:Z

    :cond_18
    if-eqz p1, :cond_1d

    if-nez v0, :cond_1d

    goto :goto_1e

    :cond_1d
    const/4 v1, 0x0

    .line 172
    :goto_1e
    invoke-super {p0, v1}, Landroid/view/ViewGroup;->setFocusable(Z)V

    return-void
.end method

.method public setFocusableInTouchMode(Z)V
    .registers 5

    .line 177
    invoke-virtual {p0}, Lzrc/widget/ZrcAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_11

    .line 178
    invoke-interface {v0}, Landroid/widget/Adapter;->getCount()I

    move-result v0

    if-nez v0, :cond_f

    goto :goto_11

    :cond_f
    const/4 v0, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 v0, 0x1

    .line 179
    :goto_12
    iput-boolean p1, p0, Lzrc/widget/ZrcAdapterView;->mDesiredFocusableInTouchModeState:Z

    if-eqz p1, :cond_18

    .line 181
    iput-boolean v2, p0, Lzrc/widget/ZrcAdapterView;->mDesiredFocusableState:Z

    :cond_18
    if-eqz p1, :cond_1d

    if-nez v0, :cond_1d

    const/4 v1, 0x1

    .line 183
    :cond_1d
    invoke-super {p0, v1}, Landroid/view/ViewGroup;->setFocusableInTouchMode(Z)V

    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .registers 2

    .line 225
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1
.end method

.method public setOnItemClickListener(Lzrc/widget/ZrcListView$OnItemClickListener;)V
    .registers 2

    .line 54
    iput-object p1, p0, Lzrc/widget/ZrcAdapterView;->mOnItemClickListener:Lzrc/widget/ZrcListView$OnItemClickListener;

    return-void
.end method

.method public setOnItemLongClickListener(Lzrc/widget/ZrcListView$OnItemLongClickListener;)V
    .registers 3

    .line 71
    invoke-virtual {p0}, Lzrc/widget/ZrcAdapterView;->isLongClickable()Z

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x1

    .line 72
    invoke-virtual {p0, v0}, Lzrc/widget/ZrcAdapterView;->setLongClickable(Z)V

    .line 74
    :cond_a
    iput-object p1, p0, Lzrc/widget/ZrcAdapterView;->mOnItemLongClickListener:Lzrc/widget/ZrcListView$OnItemLongClickListener;

    return-void
.end method
