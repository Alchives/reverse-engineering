.class public Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;
.super Ljava/lang/Object;
.source "BGAViewHolderHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field protected mAdapterView:Landroid/view/ViewGroup;

.field protected mContext:Landroid/content/Context;

.field protected mConvertView:Landroid/view/View;

.field protected mObj:Ljava/lang/Object;

.field protected mOnItemChildClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildClickListener;

.field protected mOnItemChildLongClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildLongClickListener;

.field protected mPosition:I

.field protected mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field protected mRecyclerViewHolder:Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;

.field protected final mViews:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;Landroid/view/View;)V
    .registers 4

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mViews:Landroid/util/SparseArray;

    .line 56
    iput-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mAdapterView:Landroid/view/ViewGroup;

    .line 57
    iput-object p2, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mConvertView:Landroid/view/View;

    .line 58
    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mContext:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;)V
    .registers 4

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mViews:Landroid/util/SparseArray;

    .line 63
    iput-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 64
    iput-object p2, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mConvertView:Landroid/view/View;

    .line 65
    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getConvertView()Landroid/view/View;
    .registers 2

    .line 167
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mConvertView:Landroid/view/View;

    return-object v0
.end method

.method public getObj()Ljava/lang/Object;
    .registers 2

    .line 175
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mObj:Ljava/lang/Object;

    return-object v0
.end method

.method public getPosition()I
    .registers 2

    .line 81
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mRecyclerViewHolder:Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;

    if-eqz v0, :cond_9

    .line 82
    invoke-virtual {v0}, Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;->getAdapterPosition()I

    move-result v0

    return v0

    .line 84
    :cond_9
    iget v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mPosition:I

    return v0
.end method

.method public getRecyclerViewHolder()Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;
    .registers 2

    .line 73
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mRecyclerViewHolder:Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;

    return-object v0
.end method

.method public getView(I)Landroid/view/View;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/view/View;",
            ">(I)TT;"
        }
    .end annotation

    .line 153
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mViews:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_15

    .line 155
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mConvertView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 156
    iget-object v1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mViews:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_15
    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 125
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mOnItemChildClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildClickListener;

    if-eqz v0, :cond_1b

    .line 126
    iget-object v1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_10

    .line 127
    invoke-virtual {p0}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->getPosition()I

    move-result v2

    invoke-interface {v0, v1, p1, v2}, Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildClickListener;->onItemChildClick(Landroid/view/ViewGroup;Landroid/view/View;I)V

    goto :goto_1b

    .line 128
    :cond_10
    iget-object v1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mAdapterView:Landroid/view/ViewGroup;

    if-eqz v1, :cond_1b

    .line 129
    invoke-virtual {p0}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->getPosition()I

    move-result v2

    invoke-interface {v0, v1, p1, v2}, Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildClickListener;->onItemChildClick(Landroid/view/ViewGroup;Landroid/view/View;I)V

    :cond_1b
    :goto_1b
    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .registers 5

    .line 136
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mOnItemChildLongClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildLongClickListener;

    if-eqz v0, :cond_1e

    .line 137
    iget-object v1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_11

    .line 138
    invoke-virtual {p0}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->getPosition()I

    move-result v2

    invoke-interface {v0, v1, p1, v2}, Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildLongClickListener;->onItemChildLongClick(Landroid/view/ViewGroup;Landroid/view/View;I)Z

    move-result p1

    return p1

    .line 139
    :cond_11
    iget-object v1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mAdapterView:Landroid/view/ViewGroup;

    if-eqz v1, :cond_1e

    .line 140
    invoke-virtual {p0}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->getPosition()I

    move-result v2

    invoke-interface {v0, v1, p1, v2}, Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildLongClickListener;->onItemChildLongClick(Landroid/view/ViewGroup;Landroid/view/View;I)Z

    move-result p1

    return p1

    :cond_1e
    const/4 p1, 0x0

    return p1
.end method

.method public setBackgroundColor(II)Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;
    .registers 3

    .line 299
    invoke-virtual {p0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->getView(I)Landroid/view/View;

    move-result-object p1

    .line 300
    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    return-object p0
.end method

.method public setBackgroundColorRes(II)Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;
    .registers 4

    .line 310
    invoke-virtual {p0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->getView(I)Landroid/view/View;

    move-result-object p1

    .line 311
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    return-object p0
.end method

.method public setBackgroundRes(II)Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;
    .registers 3

    .line 288
    invoke-virtual {p0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->getView(I)Landroid/view/View;

    move-result-object p1

    .line 289
    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundResource(I)V

    return-object p0
.end method

.method public setChecked(IZ)Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;
    .registers 3

    .line 225
    invoke-virtual {p0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Checkable;

    .line 226
    invoke-interface {p1, p2}, Landroid/widget/Checkable;->setChecked(Z)V

    return-object p0
.end method

.method public setHtml(ILjava/lang/String;)Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;
    .registers 3

    .line 212
    invoke-virtual {p0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 213
    invoke-static {p2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public setImageBitmap(ILandroid/graphics/Bitmap;)Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;
    .registers 3

    .line 249
    invoke-virtual {p0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 250
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-object p0
.end method

.method public setImageDrawable(ILandroid/graphics/drawable/Drawable;)Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;
    .registers 3

    .line 255
    invoke-virtual {p0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 256
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-object p0
.end method

.method public setImageResource(II)Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;
    .registers 3

    .line 321
    invoke-virtual {p0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 322
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    return-object p0
.end method

.method public setItemChildClickListener(I)V
    .registers 2

    .line 102
    invoke-virtual {p0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->getView(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setItemChildLongClickListener(I)V
    .registers 2

    .line 120
    invoke-virtual {p0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->getView(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method public setObj(Ljava/lang/Object;)V
    .registers 2

    .line 171
    iput-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mObj:Ljava/lang/Object;

    return-void
.end method

.method public setOnItemChildClickListener(Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildClickListener;)V
    .registers 2

    .line 93
    iput-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mOnItemChildClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildClickListener;

    return-void
.end method

.method public setOnItemChildLongClickListener(Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildLongClickListener;)V
    .registers 2

    .line 111
    iput-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mOnItemChildLongClickListener:Lcn/bingoogolapple/androidcommon/adapter/BGAOnItemChildLongClickListener;

    return-void
.end method

.method public setPosition(I)V
    .registers 2

    .line 77
    iput p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mPosition:I

    return-void
.end method

.method public setRecyclerViewHolder(Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;)V
    .registers 2

    .line 69
    iput-object p1, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mRecyclerViewHolder:Lcn/bingoogolapple/androidcommon/adapter/BGARecyclerViewHolder;

    return-void
.end method

.method public setTag(IILjava/lang/Object;)Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;
    .registers 4

    .line 237
    invoke-virtual {p0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->getView(I)Landroid/view/View;

    move-result-object p1

    .line 238
    invoke-virtual {p1, p2, p3}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    return-object p0
.end method

.method public setTag(ILjava/lang/Object;)Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;
    .registers 3

    .line 231
    invoke-virtual {p0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->getView(I)Landroid/view/View;

    move-result-object p1

    .line 232
    invoke-virtual {p1, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setText(II)Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;
    .registers 3

    .line 199
    invoke-virtual {p0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 200
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    return-object p0
.end method

.method public setText(ILjava/lang/String;)Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;
    .registers 3

    .line 186
    invoke-virtual {p0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 187
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public setTextColor(II)Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;
    .registers 3

    .line 277
    invoke-virtual {p0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 278
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p0
.end method

.method public setTextColorRes(II)Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;
    .registers 4

    .line 266
    invoke-virtual {p0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 267
    iget-object v0, p0, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p0
.end method

.method public setVisibility(II)Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;
    .registers 3

    .line 243
    invoke-virtual {p0, p1}, Lcn/bingoogolapple/androidcommon/adapter/BGAViewHolderHelper;->getView(I)Landroid/view/View;

    move-result-object p1

    .line 244
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    return-object p0
.end method
