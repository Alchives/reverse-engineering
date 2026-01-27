.class public Lzrc/widget/ZrcListView;
.super Lzrc/widget/ZrcAbsListView;
.source "ZrcListView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lzrc/widget/ZrcListView$FixedViewInfo;,
        Lzrc/widget/ZrcListView$OnItemLongClickListener;,
        Lzrc/widget/ZrcListView$OnItemClickListener;,
        Lzrc/widget/ZrcListView$OnScrollListener;,
        Lzrc/widget/ZrcListView$OnScrollStateListener;,
        Lzrc/widget/ZrcListView$OnStartListener;
    }
.end annotation


# static fields
.field private static final MAX_SCROLL_FACTOR:F = 0.33f

.field static final NO_POSITION:I = -0x1


# instance fields
.field private mAreAllItemsSelectable:Z

.field mDivider:Landroid/graphics/drawable/Drawable;

.field mDividerHeight:I

.field private mDividerIsOpaque:Z

.field private mDividerPaint:Landroid/graphics/Paint;

.field private mFooterDividersEnabled:Z

.field private mFooterViewInfos:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lzrc/widget/ZrcListView$FixedViewInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mHeaderDividersEnabled:Z

.field private mHeaderViewInfos:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lzrc/widget/ZrcListView$FixedViewInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mIsCacheColorOpaque:Z

.field private mItemAnimForBottomIn:I

.field private mItemAnimForTopIn:I

.field private mItemsCanFocus:Z

.field private final mTempRect:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 46
    invoke-direct {p0, p1, v0}, Lzrc/widget/ZrcListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const v0, 0x1010074

    .line 50
    invoke-direct {p0, p1, p2, v0}, Lzrc/widget/ZrcListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 7

    .line 54
    invoke-direct {p0, p1, p2, p3}, Lzrc/widget/ZrcAbsListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 30
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lzrc/widget/ZrcListView;->mTempRect:Landroid/graphics/Rect;

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lzrc/widget/ZrcListView;->mHeaderViewInfos:Ljava/util/ArrayList;

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lzrc/widget/ZrcListView;->mFooterViewInfos:Ljava/util/ArrayList;

    const/4 v0, 0x1

    .line 39
    iput-boolean v0, p0, Lzrc/widget/ZrcListView;->mAreAllItemsSelectable:Z

    const/4 v1, 0x0

    .line 40
    iput-boolean v1, p0, Lzrc/widget/ZrcListView;->mItemsCanFocus:Z

    .line 55
    sget-object v2, Lcom/leaone/btcontrol/zrclistview/R$styleable;->ListView:[I

    invoke-virtual {p1, p2, v2, p3, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 56
    sget p2, Lcom/leaone/btcontrol/zrclistview/R$styleable;->ListView_android_divider:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    if-eqz p2, :cond_2f

    .line 58
    invoke-virtual {p0, p2}, Lzrc/widget/ZrcListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 60
    :cond_2f
    sget p2, Lcom/leaone/btcontrol/zrclistview/R$styleable;->ListView_android_dividerHeight:I

    .line 61
    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    if-eqz p2, :cond_3a

    .line 63
    invoke-virtual {p0, p2}, Lzrc/widget/ZrcListView;->setDividerHeight(I)V

    .line 65
    :cond_3a
    sget p2, Lcom/leaone/btcontrol/zrclistview/R$styleable;->ListView_android_headerDividersEnabled:I

    .line 66
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lzrc/widget/ZrcListView;->mHeaderDividersEnabled:Z

    .line 67
    sget p2, Lcom/leaone/btcontrol/zrclistview/R$styleable;->ListView_android_footerDividersEnabled:I

    .line 68
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lzrc/widget/ZrcListView;->mFooterDividersEnabled:Z

    .line 69
    iput v1, p0, Lzrc/widget/ZrcListView;->mItemAnimForTopIn:I

    .line 70
    iput v1, p0, Lzrc/widget/ZrcListView;->mItemAnimForBottomIn:I

    .line 71
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private addViewAbove(Landroid/view/View;I)Landroid/view/View;
    .registers 11

    add-int/lit8 v2, p2, -0x1

    .line 888
    iget-object p2, p0, Lzrc/widget/ZrcListView;->mIsScrap:[Z

    invoke-virtual {p0, v2, p2}, Lzrc/widget/ZrcListView;->obtainView(I[Z)Landroid/view/View;

    move-result-object p2

    .line 889
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    iget v0, p0, Lzrc/widget/ZrcListView;->mDividerHeight:I

    sub-int v3, p1, v0

    .line 890
    iget-object p1, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget v5, p1, Landroid/graphics/Rect;->left:I

    iget-object p1, p0, Lzrc/widget/ZrcListView;->mIsScrap:[Z

    const/4 v0, 0x0

    aget-boolean v7, p1, v0

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p2

    invoke-direct/range {v0 .. v7}, Lzrc/widget/ZrcListView;->setupChild(Landroid/view/View;IIZIZZ)V

    return-object p2
.end method

.method private addViewBelow(Landroid/view/View;I)Landroid/view/View;
    .registers 11

    add-int/lit8 v2, p2, 0x1

    .line 897
    iget-object p2, p0, Lzrc/widget/ZrcListView;->mIsScrap:[Z

    invoke-virtual {p0, v2, p2}, Lzrc/widget/ZrcListView;->obtainView(I[Z)Landroid/view/View;

    move-result-object p2

    .line 898
    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result p1

    iget v0, p0, Lzrc/widget/ZrcListView;->mDividerHeight:I

    add-int v3, p1, v0

    .line 899
    iget-object p1, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget v5, p1, Landroid/graphics/Rect;->left:I

    iget-object p1, p0, Lzrc/widget/ZrcListView;->mIsScrap:[Z

    const/4 v0, 0x0

    aget-boolean v7, p1, v0

    const/4 v4, 0x1

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p2

    invoke-direct/range {v0 .. v7}, Lzrc/widget/ZrcListView;->setupChild(Landroid/view/View;IIZIZZ)V

    return-object p2
.end method

.method private adjustViewsUp()V
    .registers 4

    .line 79
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getChildCount()I

    move-result v0

    if-lez v0, :cond_28

    const/4 v0, 0x0

    .line 83
    invoke-virtual {p0, v0}, Lzrc/widget/ZrcListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 84
    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    iget-object v2, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, v2

    iget v2, p0, Lzrc/widget/ZrcListView;->mFirstTopOffset:I

    sub-int/2addr v1, v2

    .line 85
    iget v2, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    if-eqz v2, :cond_1e

    .line 86
    iget v2, p0, Lzrc/widget/ZrcListView;->mDividerHeight:I

    sub-int/2addr v1, v2

    :cond_1e
    if-gez v1, :cond_21

    goto :goto_22

    :cond_21
    move v0, v1

    :goto_22
    if-eqz v0, :cond_28

    neg-int v0, v0

    .line 92
    invoke-virtual {p0, v0}, Lzrc/widget/ZrcListView;->offsetChildrenTopAndBottom(I)V

    :cond_28
    return-void
.end method

.method private clearRecycledState(Ljava/util/ArrayList;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lzrc/widget/ZrcListView$FixedViewInfo;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_1f

    .line 239
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v0, :cond_1f

    .line 242
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lzrc/widget/ZrcListView$FixedViewInfo;

    iget-object v3, v3, Lzrc/widget/ZrcListView$FixedViewInfo;->view:Landroid/view/View;

    .line 243
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Lzrc/widget/ZrcAbsListView$LayoutParams;

    if-eqz v3, :cond_1c

    .line 245
    iput-boolean v1, v3, Lzrc/widget/ZrcAbsListView$LayoutParams;->recycledHeaderFooter:Z

    :cond_1c
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_1f
    return-void
.end method

.method private fillDown(IIZ)V
    .registers 11

    .line 357
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getBottom()I

    move-result v0

    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getTop()I

    move-result v1

    sub-int/2addr v0, v1

    move v3, p2

    :goto_a
    if-ge v3, v0, :cond_40

    .line 358
    iget p2, p0, Lzrc/widget/ZrcListView;->mItemCount:I

    if-ge p1, p2, :cond_40

    const/4 v4, 0x1

    .line 359
    iget-object p2, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget v5, p2, Landroid/graphics/Rect;->left:I

    const/4 v6, 0x0

    move-object v1, p0

    move v2, p1

    invoke-direct/range {v1 .. v6}, Lzrc/widget/ZrcListView;->makeAndAddView(IIZIZ)Landroid/view/View;

    move-result-object p2

    .line 360
    invoke-virtual {p2}, Landroid/view/View;->getBottom()I

    move-result v1

    iget v2, p0, Lzrc/widget/ZrcListView;->mDividerHeight:I

    add-int v3, v1, v2

    if-eqz p3, :cond_3d

    .line 361
    iget v1, p0, Lzrc/widget/ZrcListView;->mItemAnimForBottomIn:I

    if-eqz v1, :cond_3d

    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_3d

    .line 363
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lzrc/widget/ZrcListView;->mItemAnimForBottomIn:I

    invoke-static {v1, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    .line 362
    invoke-virtual {p2, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_3d
    add-int/lit8 p1, p1, 0x1

    goto :goto_a

    :cond_40
    return-void
.end method

.method private fillFromTop(I)V
    .registers 4

    .line 384
    iget v0, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    iget v1, p0, Lzrc/widget/ZrcListView;->mItemCount:I

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    .line 385
    iget v0, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    const/4 v1, 0x0

    if-gez v0, :cond_13

    .line 386
    iput v1, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    .line 388
    :cond_13
    iget v0, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    invoke-direct {p0, v0, p1, v1}, Lzrc/widget/ZrcListView;->fillDown(IIZ)V

    return-void
.end method

.method private fillUp(IIZ)V
    .registers 10

    move v2, p2

    :goto_1
    if-lez v2, :cond_35

    if-ltz p1, :cond_35

    const/4 v3, 0x0

    .line 373
    iget-object p2, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget v4, p2, Landroid/graphics/Rect;->left:I

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    invoke-direct/range {v0 .. v5}, Lzrc/widget/ZrcListView;->makeAndAddView(IIZIZ)Landroid/view/View;

    move-result-object p2

    .line 374
    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result v0

    iget v1, p0, Lzrc/widget/ZrcListView;->mDividerHeight:I

    sub-int v2, v0, v1

    if-eqz p3, :cond_32

    .line 375
    iget v0, p0, Lzrc/widget/ZrcListView;->mItemAnimForTopIn:I

    if-eqz v0, :cond_32

    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_32

    .line 376
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lzrc/widget/ZrcListView;->mItemAnimForTopIn:I

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_32
    add-int/lit8 p1, p1, -0x1

    goto :goto_1

    :cond_35
    add-int/lit8 p1, p1, 0x1

    .line 380
    iput p1, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    return-void
.end method

.method private makeAndAddView(IIZIZ)Landroid/view/View;
    .registers 15

    .line 685
    iget-boolean v0, p0, Lzrc/widget/ZrcListView;->mDataChanged:Z

    if-nez v0, :cond_18

    .line 687
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

    invoke-virtual {v0, p1}, Lzrc/widget/ZrcAbsListView$RecycleBin;->getActiveView(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_18

    const/4 v8, 0x1

    move-object v1, p0

    move-object v2, v0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    .line 691
    invoke-direct/range {v1 .. v8}, Lzrc/widget/ZrcListView;->setupChild(Landroid/view/View;IIZIZZ)V

    return-object v0

    .line 699
    :cond_18
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mIsScrap:[Z

    invoke-virtual {p0, p1, v0}, Lzrc/widget/ZrcListView;->obtainView(I[Z)Landroid/view/View;

    move-result-object v0

    .line 702
    iget-object v1, p0, Lzrc/widget/ZrcListView;->mIsScrap:[Z

    const/4 v2, 0x0

    aget-boolean v8, v1, v2

    move-object v1, p0

    move-object v2, v0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-direct/range {v1 .. v8}, Lzrc/widget/ZrcListView;->setupChild(Landroid/view/View;IIZIZZ)V

    return-object v0
.end method

.method private measureScrapChild(Landroid/view/View;II)V
    .registers 6

    .line 445
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lzrc/widget/ZrcAbsListView$LayoutParams;

    if-nez v0, :cond_11

    .line 447
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lzrc/widget/ZrcAbsListView$LayoutParams;

    .line 448
    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 450
    :cond_11
    iget-object v1, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v1, p2}, Landroid/widget/ListAdapter;->getItemViewType(I)I

    move-result p2

    iput p2, v0, Lzrc/widget/ZrcAbsListView$LayoutParams;->viewType:I

    const/4 p2, 0x1

    .line 451
    iput-boolean p2, v0, Lzrc/widget/ZrcAbsListView$LayoutParams;->forceAdd:Z

    .line 453
    iget-object p2, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->left:I

    iget-object v1, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    add-int/2addr p2, v1

    iget v1, v0, Lzrc/widget/ZrcAbsListView$LayoutParams;->width:I

    invoke-static {p3, p2, v1}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result p2

    .line 456
    iget p3, v0, Lzrc/widget/ZrcAbsListView$LayoutParams;->height:I

    if-lez p3, :cond_36

    const/high16 v0, 0x40000000    # 2.0f

    .line 459
    invoke-static {p3, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p3

    goto :goto_3b

    :cond_36
    const/4 p3, 0x0

    .line 461
    invoke-static {p3, p3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p3

    .line 463
    :goto_3b
    invoke-virtual {p1, p2, p3}, Landroid/view/View;->measure(II)V

    return-void
.end method

.method private removeFixedViewInfo(Landroid/view/View;Ljava/util/ArrayList;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/ArrayList<",
            "Lzrc/widget/ZrcListView$FixedViewInfo;",
            ">;)V"
        }
    .end annotation

    .line 138
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_18

    .line 140
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lzrc/widget/ZrcListView$FixedViewInfo;

    .line 141
    iget-object v2, v2, Lzrc/widget/ZrcListView$FixedViewInfo;->view:Landroid/view/View;

    if-ne v2, p1, :cond_15

    .line 142
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_18

    :cond_15
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_18
    :goto_18
    return-void
.end method

.method private scrollListItemsBy(I)V
    .registers 9

    .line 815
    invoke-virtual {p0, p1}, Lzrc/widget/ZrcListView;->offsetChildrenTopAndBottom(I)V

    .line 817
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getHeight()I

    move-result v0

    iget-object v1, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v0, v1

    iget v1, p0, Lzrc/widget/ZrcListView;->mLastBottomOffset:I

    sub-int/2addr v0, v1

    .line 818
    iget-object v1, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    iget v2, p0, Lzrc/widget/ZrcListView;->mFirstTopOffset:I

    add-int/2addr v1, v2

    .line 819
    iget-object v2, p0, Lzrc/widget/ZrcListView;->mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

    const/4 v3, 0x0

    if-gez p1, :cond_6b

    .line 825
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getChildCount()I

    move-result p1

    add-int/lit8 v4, p1, -0x1

    .line 826
    invoke-virtual {p0, v4}, Lzrc/widget/ZrcListView;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 827
    :goto_25
    invoke-virtual {v4}, Landroid/view/View;->getBottom()I

    move-result v5

    if-ge v5, v0, :cond_3d

    .line 828
    iget v5, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    add-int/2addr v5, p1

    add-int/lit8 v5, v5, -0x1

    .line 829
    iget v6, p0, Lzrc/widget/ZrcListView;->mItemCount:I

    add-int/lit8 v6, v6, -0x1

    if-ge v5, v6, :cond_3d

    .line 830
    invoke-direct {p0, v4, v5}, Lzrc/widget/ZrcListView;->addViewBelow(Landroid/view/View;I)Landroid/view/View;

    move-result-object v4

    add-int/lit8 p1, p1, 0x1

    goto :goto_25

    .line 840
    :cond_3d
    invoke-virtual {v4}, Landroid/view/View;->getBottom()I

    .line 845
    invoke-virtual {p0, v3}, Lzrc/widget/ZrcListView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 846
    :goto_44
    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result v0

    if-ge v0, v1, :cond_b7

    .line 847
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lzrc/widget/ZrcAbsListView$LayoutParams;

    .line 848
    iget v0, v0, Lzrc/widget/ZrcAbsListView$LayoutParams;->viewType:I

    invoke-virtual {v2, v0}, Lzrc/widget/ZrcAbsListView$RecycleBin;->shouldRecycleViewType(I)Z

    move-result v0

    if-eqz v0, :cond_5d

    .line 849
    iget v0, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    invoke-virtual {v2, p1, v0}, Lzrc/widget/ZrcAbsListView$RecycleBin;->addScrapView(Landroid/view/View;I)V

    .line 851
    :cond_5d
    invoke-virtual {p0, p1}, Lzrc/widget/ZrcListView;->detachViewFromParent(Landroid/view/View;)V

    .line 852
    invoke-virtual {p0, v3}, Lzrc/widget/ZrcListView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 853
    iget v0, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    goto :goto_44

    .line 857
    :cond_6b
    invoke-virtual {p0, v3}, Lzrc/widget/ZrcListView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 860
    :goto_6f
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v3

    if-le v3, v1, :cond_86

    iget v3, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    if-lez v3, :cond_86

    .line 861
    iget v3, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    invoke-direct {p0, p1, v3}, Lzrc/widget/ZrcListView;->addViewAbove(Landroid/view/View;I)Landroid/view/View;

    move-result-object p1

    .line 862
    iget v3, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    goto :goto_6f

    .line 867
    :cond_86
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    .line 871
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getChildCount()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    .line 872
    invoke-virtual {p0, p1}, Lzrc/widget/ZrcListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 875
    :goto_93
    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v3

    if-le v3, v0, :cond_b7

    .line 876
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Lzrc/widget/ZrcAbsListView$LayoutParams;

    .line 877
    iget v3, v3, Lzrc/widget/ZrcAbsListView$LayoutParams;->viewType:I

    invoke-virtual {v2, v3}, Lzrc/widget/ZrcAbsListView$RecycleBin;->shouldRecycleViewType(I)Z

    move-result v3

    if-eqz v3, :cond_ad

    .line 878
    iget v3, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    add-int/2addr v3, p1

    invoke-virtual {v2, v1, v3}, Lzrc/widget/ZrcAbsListView$RecycleBin;->addScrapView(Landroid/view/View;I)V

    .line 880
    :cond_ad
    invoke-virtual {p0, v1}, Lzrc/widget/ZrcListView;->detachViewFromParent(Landroid/view/View;)V

    add-int/lit8 p1, p1, -0x1

    .line 881
    invoke-virtual {p0, p1}, Lzrc/widget/ZrcListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    goto :goto_93

    :cond_b7
    return-void
.end method

.method private setupChild(Landroid/view/View;IIZIZZ)V
    .registers 23

    move-object v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p5

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz p6, :cond_13

    .line 725
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->shouldShowSelector()Z

    move-result v6

    if-eqz v6, :cond_13

    const/4 v6, 0x1

    goto :goto_14

    :cond_13
    const/4 v6, 0x0

    .line 726
    :goto_14
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->isSelected()Z

    move-result v7

    if-eq v6, v7, :cond_1c

    const/4 v7, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v7, 0x0

    .line 727
    :goto_1d
    iget v8, v0, Lzrc/widget/ZrcListView;->mTouchMode:I

    if-lez v8, :cond_2a

    const/4 v9, 0x3

    if-ge v8, v9, :cond_2a

    .line 728
    iget v8, v0, Lzrc/widget/ZrcListView;->mMotionPosition:I

    if-ne v8, v2, :cond_2a

    const/4 v8, 0x1

    goto :goto_2b

    :cond_2a
    const/4 v8, 0x0

    .line 730
    :goto_2b
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->isPressed()Z

    move-result v9

    if-eq v8, v9, :cond_33

    const/4 v9, 0x1

    goto :goto_34

    :cond_33
    const/4 v9, 0x0

    :goto_34
    if-eqz p7, :cond_41

    if-nez v7, :cond_41

    .line 731
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->isLayoutRequested()Z

    move-result v10

    if-eqz v10, :cond_3f

    goto :goto_41

    :cond_3f
    const/4 v10, 0x0

    goto :goto_42

    :cond_41
    :goto_41
    const/4 v10, 0x1

    .line 736
    :goto_42
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    check-cast v11, Lzrc/widget/ZrcAbsListView$LayoutParams;

    if-nez v11, :cond_50

    .line 738
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    check-cast v11, Lzrc/widget/ZrcAbsListView$LayoutParams;

    .line 740
    :cond_50
    iget-object v12, v0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v12, v2}, Landroid/widget/ListAdapter;->getItemViewType(I)I

    move-result v12

    iput v12, v11, Lzrc/widget/ZrcAbsListView$LayoutParams;->viewType:I

    const/4 v12, -0x1

    if-eqz p7, :cond_5f

    .line 742
    iget-boolean v13, v11, Lzrc/widget/ZrcAbsListView$LayoutParams;->forceAdd:Z

    if-eqz v13, :cond_68

    :cond_5f
    iget-boolean v13, v11, Lzrc/widget/ZrcAbsListView$LayoutParams;->recycledHeaderFooter:Z

    const/4 v14, -0x2

    if-eqz v13, :cond_70

    iget v13, v11, Lzrc/widget/ZrcAbsListView$LayoutParams;->viewType:I

    if-ne v13, v14, :cond_70

    :cond_68
    if-eqz p4, :cond_6b

    goto :goto_6c

    :cond_6b
    const/4 v12, 0x0

    .line 745
    :goto_6c
    invoke-virtual {p0, v1, v12, v11}, Lzrc/widget/ZrcListView;->attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_7f

    .line 747
    :cond_70
    iput-boolean v5, v11, Lzrc/widget/ZrcAbsListView$LayoutParams;->forceAdd:Z

    .line 748
    iget v13, v11, Lzrc/widget/ZrcAbsListView$LayoutParams;->viewType:I

    if-ne v13, v14, :cond_78

    .line 749
    iput-boolean v4, v11, Lzrc/widget/ZrcAbsListView$LayoutParams;->recycledHeaderFooter:Z

    :cond_78
    if-eqz p4, :cond_7b

    goto :goto_7c

    :cond_7b
    const/4 v12, 0x0

    .line 751
    :goto_7c
    invoke-virtual {p0, v1, v12, v11, v4}, Lzrc/widget/ZrcListView;->addViewInLayout(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;Z)Z

    :goto_7f
    if-eqz v7, :cond_84

    .line 755
    invoke-virtual {v1, v6}, Landroid/view/View;->setSelected(Z)V

    :cond_84
    if-eqz v9, :cond_89

    .line 759
    invoke-virtual {v1, v8}, Landroid/view/View;->setPressed(Z)V

    :cond_89
    if-eqz v10, :cond_af

    .line 763
    iget v6, v0, Lzrc/widget/ZrcListView;->mWidthMeasureSpec:I

    iget-object v7, v0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget v7, v7, Landroid/graphics/Rect;->left:I

    iget-object v8, v0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget v8, v8, Landroid/graphics/Rect;->right:I

    add-int/2addr v7, v8

    iget v8, v11, Lzrc/widget/ZrcAbsListView$LayoutParams;->width:I

    invoke-static {v6, v7, v8}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result v6

    .line 765
    iget v7, v11, Lzrc/widget/ZrcAbsListView$LayoutParams;->height:I

    if-lez v7, :cond_a7

    const/high16 v5, 0x40000000    # 2.0f

    .line 768
    invoke-static {v7, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    goto :goto_ab

    .line 770
    :cond_a7
    invoke-static {v5, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    .line 772
    :goto_ab
    invoke-virtual {v1, v6, v5}, Landroid/view/View;->measure(II)V

    goto :goto_b2

    .line 774
    :cond_af
    invoke-virtual/range {p0 .. p1}, Lzrc/widget/ZrcListView;->cleanupLayoutState(Landroid/view/View;)V

    .line 777
    :goto_b2
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v5

    .line 778
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v6

    if-eqz p4, :cond_bf

    move/from16 v7, p3

    goto :goto_c1

    :cond_bf
    sub-int v7, p3, v6

    :goto_c1
    if-eqz v10, :cond_c9

    add-int/2addr v5, v3

    add-int/2addr v6, v7

    .line 784
    invoke-virtual {v1, v3, v7, v5, v6}, Landroid/view/View;->layout(IIII)V

    goto :goto_d9

    .line 786
    :cond_c9
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getLeft()I

    move-result v5

    sub-int/2addr v3, v5

    invoke-virtual {v1, v3}, Landroid/view/View;->offsetLeftAndRight(I)V

    .line 787
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTop()I

    move-result v3

    sub-int/2addr v7, v3

    invoke-virtual {v1, v7}, Landroid/view/View;->offsetTopAndBottom(I)V

    .line 790
    :goto_d9
    iget-boolean v3, v0, Lzrc/widget/ZrcListView;->mCachingStarted:Z

    if-eqz v3, :cond_e6

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->isDrawingCacheEnabled()Z

    move-result v3

    if-nez v3, :cond_e6

    .line 791
    invoke-virtual {v1, v4}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    :cond_e6
    if-eqz p7, :cond_fd

    .line 795
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Lzrc/widget/ZrcAbsListView$LayoutParams;

    iget v3, v3, Lzrc/widget/ZrcAbsListView$LayoutParams;->scrappedFromPosition:I

    if-eq v3, v2, :cond_fd

    const/16 v2, 0xb

    .line 797
    invoke-static {v2}, Lzrc/util/APIUtil;->isSupport(I)Z

    move-result v2

    if-eqz v2, :cond_fd

    .line 798
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->jumpDrawablesToCurrentState()V

    :cond_fd
    return-void
.end method


# virtual methods
.method public addFooterView(Landroid/view/View;)V
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 167
    invoke-virtual {p0, p1, v0, v1}, Lzrc/widget/ZrcListView;->addFooterView(Landroid/view/View;Ljava/lang/Object;Z)V

    return-void
.end method

.method public addFooterView(Landroid/view/View;Ljava/lang/Object;Z)V
    .registers 5

    .line 149
    new-instance v0, Lzrc/widget/ZrcListView$FixedViewInfo;

    invoke-direct {v0, p0}, Lzrc/widget/ZrcListView$FixedViewInfo;-><init>(Lzrc/widget/ZrcListView;)V

    .line 150
    iput-object p1, v0, Lzrc/widget/ZrcListView$FixedViewInfo;->view:Landroid/view/View;

    .line 151
    iput-object p2, v0, Lzrc/widget/ZrcListView$FixedViewInfo;->data:Ljava/lang/Object;

    .line 152
    iput-boolean p3, v0, Lzrc/widget/ZrcListView$FixedViewInfo;->isSelectable:Z

    .line 153
    iget-object p1, p0, Lzrc/widget/ZrcListView;->mFooterViewInfos:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 156
    iget-object p1, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz p1, :cond_30

    .line 157
    iget-object p1, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    instance-of p1, p1, Lzrc/widget/HeaderViewListAdapter;

    if-nez p1, :cond_27

    .line 158
    new-instance p1, Lzrc/widget/HeaderViewListAdapter;

    iget-object p2, p0, Lzrc/widget/ZrcListView;->mHeaderViewInfos:Ljava/util/ArrayList;

    iget-object p3, p0, Lzrc/widget/ZrcListView;->mFooterViewInfos:Ljava/util/ArrayList;

    iget-object v0, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-direct {p1, p2, p3, v0}, Lzrc/widget/HeaderViewListAdapter;-><init>(Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ListAdapter;)V

    iput-object p1, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    .line 160
    :cond_27
    iget-object p1, p0, Lzrc/widget/ZrcListView;->mDataSetObserver:Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;

    if-eqz p1, :cond_30

    .line 161
    iget-object p1, p0, Lzrc/widget/ZrcListView;->mDataSetObserver:Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;

    invoke-virtual {p1}, Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;->onChanged()V

    :cond_30
    return-void
.end method

.method public addHeaderView(Landroid/view/View;)V
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 114
    invoke-virtual {p0, p1, v0, v1}, Lzrc/widget/ZrcListView;->addHeaderView(Landroid/view/View;Ljava/lang/Object;Z)V

    return-void
.end method

.method public addHeaderView(Landroid/view/View;Ljava/lang/Object;Z)V
    .registers 5

    .line 98
    new-instance v0, Lzrc/widget/ZrcListView$FixedViewInfo;

    invoke-direct {v0, p0}, Lzrc/widget/ZrcListView$FixedViewInfo;-><init>(Lzrc/widget/ZrcListView;)V

    .line 99
    iput-object p1, v0, Lzrc/widget/ZrcListView$FixedViewInfo;->view:Landroid/view/View;

    .line 100
    iput-object p2, v0, Lzrc/widget/ZrcListView$FixedViewInfo;->data:Ljava/lang/Object;

    .line 101
    iput-boolean p3, v0, Lzrc/widget/ZrcListView$FixedViewInfo;->isSelectable:Z

    .line 102
    iget-object p1, p0, Lzrc/widget/ZrcListView;->mHeaderViewInfos:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 103
    iget-object p1, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz p1, :cond_30

    .line 104
    iget-object p1, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    instance-of p1, p1, Lzrc/widget/HeaderViewListAdapter;

    if-nez p1, :cond_27

    .line 105
    new-instance p1, Lzrc/widget/HeaderViewListAdapter;

    iget-object p2, p0, Lzrc/widget/ZrcListView;->mHeaderViewInfos:Ljava/util/ArrayList;

    iget-object p3, p0, Lzrc/widget/ZrcListView;->mFooterViewInfos:Ljava/util/ArrayList;

    iget-object v0, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-direct {p1, p2, p3, v0}, Lzrc/widget/HeaderViewListAdapter;-><init>(Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ListAdapter;)V

    iput-object p1, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    .line 107
    :cond_27
    iget-object p1, p0, Lzrc/widget/ZrcListView;->mDataSetObserver:Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;

    if-eqz p1, :cond_30

    .line 108
    iget-object p1, p0, Lzrc/widget/ZrcListView;->mDataSetObserver:Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;

    invoke-virtual {p1}, Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;->onChanged()V

    :cond_30
    return-void
.end method

.method public areFooterDividersEnabled()Z
    .registers 2

    .line 1105
    iget-boolean v0, p0, Lzrc/widget/ZrcListView;->mFooterDividersEnabled:Z

    return v0
.end method

.method public areHeaderDividersEnabled()Z
    .registers 2

    .line 1096
    iget-boolean v0, p0, Lzrc/widget/ZrcListView;->mHeaderDividersEnabled:Z

    return v0
.end method

.method protected canAnimate()Z
    .registers 2

    .line 805
    invoke-super {p0}, Lzrc/widget/ZrcAbsListView;->canAnimate()Z

    move-result v0

    if-eqz v0, :cond_c

    iget v0, p0, Lzrc/widget/ZrcListView;->mItemCount:I

    if-lez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method correctTooHighOrTooLow()V
    .registers 4

    .line 332
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getCount()I

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 336
    :cond_7
    iget v1, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    if-nez v1, :cond_19

    .line 337
    iget v1, p0, Lzrc/widget/ZrcListView;->mFirstTopOffset:I

    iget v2, p0, Lzrc/widget/ZrcListView;->mFirstTop:I

    sub-int/2addr v1, v2

    if-nez v1, :cond_13

    return-void

    :cond_13
    if-gez v1, :cond_19

    .line 341
    invoke-virtual {p0, v1, v1}, Lzrc/widget/ZrcListView;->trackMotionScroll(II)Z

    return-void

    .line 345
    :cond_19
    iget v1, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    add-int/2addr v1, v0

    iget v2, p0, Lzrc/widget/ZrcListView;->mItemCount:I

    if-ne v1, v2, :cond_3a

    add-int/lit8 v0, v0, -0x1

    .line 346
    invoke-virtual {p0, v0}, Lzrc/widget/ZrcListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v0

    .line 347
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getHeight()I

    move-result v1

    iget v2, p0, Lzrc/widget/ZrcListView;->mLastBottomOffset:I

    sub-int/2addr v1, v2

    sub-int/2addr v1, v0

    if-lez v1, :cond_3a

    .line 349
    invoke-virtual {p0, v1, v1}, Lzrc/widget/ZrcListView;->trackMotionScroll(II)Z

    .line 350
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->correctTooHighOrTooLow()V

    :cond_3a
    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 964
    iget-boolean v2, v0, Lzrc/widget/ZrcListView;->mCachingStarted:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_b

    .line 965
    iput-boolean v3, v0, Lzrc/widget/ZrcListView;->mCachingActive:Z

    .line 968
    :cond_b
    iget v2, v0, Lzrc/widget/ZrcListView;->mDividerHeight:I

    if-lez v2, :cond_15

    .line 969
    iget-object v5, v0, Lzrc/widget/ZrcListView;->mDivider:Landroid/graphics/drawable/Drawable;

    if-eqz v5, :cond_15

    const/4 v5, 0x1

    goto :goto_16

    :cond_15
    const/4 v5, 0x0

    :goto_16
    if-eqz v5, :cond_137

    .line 974
    iget-object v6, v0, Lzrc/widget/ZrcListView;->mTempRect:Landroid/graphics/Rect;

    .line 975
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcListView;->getPaddingLeft()I

    move-result v7

    iput v7, v6, Landroid/graphics/Rect;->left:I

    .line 976
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcListView;->getRight()I

    move-result v7

    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcListView;->getLeft()I

    move-result v8

    sub-int/2addr v7, v8

    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcListView;->getPaddingRight()I

    move-result v8

    sub-int/2addr v7, v8

    iput v7, v6, Landroid/graphics/Rect;->right:I

    .line 978
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcListView;->getBottom()I

    move-result v7

    .line 979
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcListView;->getTop()I

    move-result v8

    .line 980
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcListView;->getScrollY()I

    move-result v9

    .line 981
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcListView;->getChildCount()I

    move-result v10

    .line 982
    iget-object v11, v0, Lzrc/widget/ZrcListView;->mHeaderViewInfos:Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v11

    .line 983
    iget v12, v0, Lzrc/widget/ZrcListView;->mItemCount:I

    .line 984
    iget-object v13, v0, Lzrc/widget/ZrcListView;->mFooterViewInfos:Ljava/util/ArrayList;

    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v13

    sub-int/2addr v12, v13

    .line 985
    iget-boolean v13, v0, Lzrc/widget/ZrcListView;->mHeaderDividersEnabled:Z

    .line 986
    iget-boolean v14, v0, Lzrc/widget/ZrcListView;->mFooterDividersEnabled:Z

    .line 987
    iget v15, v0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    .line 988
    iget-boolean v3, v0, Lzrc/widget/ZrcListView;->mAreAllItemsSelectable:Z

    .line 989
    iget-object v4, v0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    .line 994
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcListView;->isOpaque()Z

    move-result v17

    if-eqz v17, :cond_68

    invoke-super/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->isOpaque()Z

    move-result v17

    if-nez v17, :cond_68

    const/16 v17, 0x1

    goto :goto_6a

    :cond_68
    const/16 v17, 0x0

    :goto_6a
    if-eqz v17, :cond_8a

    move-object/from16 v18, v4

    .line 996
    iget-object v4, v0, Lzrc/widget/ZrcListView;->mDividerPaint:Landroid/graphics/Paint;

    if-nez v4, :cond_87

    iget-boolean v4, v0, Lzrc/widget/ZrcListView;->mIsCacheColorOpaque:Z

    if-eqz v4, :cond_87

    .line 997
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    iput-object v4, v0, Lzrc/widget/ZrcListView;->mDividerPaint:Landroid/graphics/Paint;

    move/from16 v19, v3

    .line 998
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcListView;->getCacheColorHint()I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_8e

    :cond_87
    move/from16 v19, v3

    goto :goto_8e

    :cond_8a
    move/from16 v19, v3

    move-object/from16 v18, v4

    .line 1000
    :goto_8e
    iget-object v3, v0, Lzrc/widget/ZrcListView;->mDividerPaint:Landroid/graphics/Paint;

    sub-int/2addr v7, v8

    const/4 v4, 0x0

    sub-int/2addr v7, v4

    add-int/2addr v7, v9

    .line 1007
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcListView;->getChildCount()I

    move-result v8

    if-lez v8, :cond_ad

    .line 1008
    invoke-virtual {v0, v4}, Lzrc/widget/ZrcListView;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v8}, Landroid/view/View;->getTop()I

    move-result v8

    if-lez v8, :cond_ad

    sub-int v9, v8, v2

    .line 1010
    iput v9, v6, Landroid/graphics/Rect;->top:I

    .line 1011
    iput v8, v6, Landroid/graphics/Rect;->bottom:I

    .line 1012
    invoke-virtual {v0, v1, v6, v4}, Lzrc/widget/ZrcListView;->drawDivider(Landroid/graphics/Canvas;Landroid/graphics/Rect;I)V

    :cond_ad
    const/4 v8, 0x0

    :goto_ae
    if-ge v8, v10, :cond_137

    add-int v9, v15, v8

    if-ge v9, v11, :cond_b7

    const/16 v16, 0x1

    goto :goto_b9

    :cond_b7
    const/16 v16, 0x0

    :goto_b9
    if-lt v9, v12, :cond_be

    const/16 v20, 0x1

    goto :goto_c0

    :cond_be
    const/16 v20, 0x0

    :goto_c0
    if-nez v13, :cond_cf

    if-nez v16, :cond_c5

    goto :goto_cf

    :cond_c5
    move/from16 v22, v5

    move/from16 v23, v7

    move/from16 v21, v15

    :goto_cb
    move-object/from16 v7, v18

    goto/16 :goto_12a

    :cond_cf
    :goto_cf
    if-nez v14, :cond_d3

    if-nez v20, :cond_c5

    .line 1020
    :cond_d3
    invoke-virtual {v0, v8}, Lzrc/widget/ZrcListView;->getChildAt(I)Landroid/view/View;

    move-result-object v21

    .line 1021
    invoke-virtual/range {v21 .. v21}, Landroid/view/View;->getBottom()I

    move-result v4

    move/from16 v21, v15

    add-int/lit8 v15, v10, -0x1

    if-ne v8, v15, :cond_e3

    const/4 v15, 0x1

    goto :goto_e4

    :cond_e3
    const/4 v15, 0x0

    :goto_e4
    if-eqz v5, :cond_125

    if-ge v4, v7, :cond_125

    move/from16 v22, v5

    add-int/lit8 v5, v9, 0x1

    move/from16 v23, v7

    move-object/from16 v7, v18

    if-nez v19, :cond_11c

    .line 1029
    invoke-interface {v7, v9}, Landroid/widget/ListAdapter;->isEnabled(I)Z

    move-result v9

    if-nez v9, :cond_100

    if-eqz v13, :cond_fc

    if-nez v16, :cond_100

    :cond_fc
    if-eqz v14, :cond_111

    if-eqz v20, :cond_111

    :cond_100
    if-nez v15, :cond_11c

    .line 1031
    invoke-interface {v7, v5}, Landroid/widget/ListAdapter;->isEnabled(I)Z

    move-result v9

    if-nez v9, :cond_11c

    if-eqz v13, :cond_10c

    if-lt v5, v11, :cond_11c

    :cond_10c
    if-eqz v14, :cond_111

    if-lt v5, v12, :cond_111

    goto :goto_11c

    :cond_111
    if-eqz v17, :cond_12a

    .line 1038
    iput v4, v6, Landroid/graphics/Rect;->top:I

    add-int/2addr v4, v2

    .line 1039
    iput v4, v6, Landroid/graphics/Rect;->bottom:I

    .line 1040
    invoke-virtual {v1, v6, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    goto :goto_12a

    .line 1034
    :cond_11c
    :goto_11c
    iput v4, v6, Landroid/graphics/Rect;->top:I

    add-int/2addr v4, v2

    .line 1035
    iput v4, v6, Landroid/graphics/Rect;->bottom:I

    .line 1036
    invoke-virtual {v0, v1, v6, v8}, Lzrc/widget/ZrcListView;->drawDivider(Landroid/graphics/Canvas;Landroid/graphics/Rect;I)V

    goto :goto_12a

    :cond_125
    move/from16 v22, v5

    move/from16 v23, v7

    goto :goto_cb

    :cond_12a
    :goto_12a
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v18, v7

    move/from16 v15, v21

    move/from16 v5, v22

    move/from16 v7, v23

    const/4 v4, 0x0

    goto/16 :goto_ae

    .line 1046
    :cond_137
    invoke-super/range {p0 .. p1}, Lzrc/widget/ZrcAbsListView;->dispatchDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
    .registers 5

    .line 1051
    invoke-super {p0, p1, p2, p3, p4}, Lzrc/widget/ZrcAbsListView;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z

    move-result p1

    .line 1052
    iget-boolean p2, p0, Lzrc/widget/ZrcListView;->mCachingActive:Z

    if-eqz p2, :cond_b

    const/4 p2, 0x0

    .line 1053
    iput-boolean p2, p0, Lzrc/widget/ZrcListView;->mCachingActive:Z

    :cond_b
    return p1
.end method

.method drawDivider(Landroid/graphics/Canvas;Landroid/graphics/Rect;I)V
    .registers 4

    .line 1059
    iget-object p3, p0, Lzrc/widget/ZrcListView;->mDivider:Landroid/graphics/drawable/Drawable;

    .line 1060
    invoke-virtual {p3, p2}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 1061
    invoke-virtual {p3, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method fillGap(Z)V
    .registers 5

    .line 312
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-eqz p1, :cond_27

    if-lez v0, :cond_16

    add-int/lit8 p1, v0, -0x1

    .line 316
    invoke-virtual {p0, p1}, Lzrc/widget/ZrcListView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result p1

    iget v2, p0, Lzrc/widget/ZrcListView;->mDividerHeight:I

    goto :goto_1f

    :cond_16
    iget p1, p0, Lzrc/widget/ZrcListView;->mFirstTop:I

    iget-object v2, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    add-int/2addr p1, v2

    iget v2, p0, Lzrc/widget/ZrcListView;->mFirstTopOffset:I

    :goto_1f
    add-int/2addr p1, v2

    .line 318
    iget v2, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    add-int/2addr v2, v0

    invoke-direct {p0, v2, p1, v1}, Lzrc/widget/ZrcListView;->fillDown(IIZ)V

    goto :goto_45

    :cond_27
    const/4 p1, 0x0

    if-lez v0, :cond_36

    .line 323
    invoke-virtual {p0, p1}, Lzrc/widget/ZrcListView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    iget v0, p0, Lzrc/widget/ZrcListView;->mDividerHeight:I

    sub-int/2addr p1, v0

    goto :goto_3f

    .line 324
    :cond_36
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getHeight()I

    move-result v0

    sub-int/2addr v0, p1

    iget p1, p0, Lzrc/widget/ZrcListView;->mLastBottomOffset:I

    sub-int p1, v0, p1

    .line 326
    :goto_3f
    iget v0, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    sub-int/2addr v0, v1

    invoke-direct {p0, v0, p1, v1}, Lzrc/widget/ZrcListView;->fillUp(IIZ)V

    :goto_45
    return-void
.end method

.method findMotionRow(I)I
    .registers 5

    .line 539
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getChildCount()I

    move-result v0

    if-lez v0, :cond_1a

    const/4 v1, 0x0

    :goto_7
    if-ge v1, v0, :cond_1a

    .line 542
    invoke-virtual {p0, v1}, Lzrc/widget/ZrcListView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 543
    invoke-virtual {v2}, Landroid/view/View;->getBottom()I

    move-result v2

    if-gt p1, v2, :cond_17

    .line 544
    iget p1, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    add-int/2addr p1, v1

    return p1

    :cond_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_1a
    const/4 p1, -0x1

    return p1
.end method

.method public bridge synthetic getAdapter()Landroid/widget/Adapter;
    .registers 2

    .line 27
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    return-object v0
.end method

.method public getAdapter()Landroid/widget/ListAdapter;
    .registers 2

    .line 192
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    return-object v0
.end method

.method public getDivider()Landroid/graphics/drawable/Drawable;
    .registers 2

    .line 1065
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mDivider:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getDividerHeight()I
    .registers 2

    .line 1081
    iget v0, p0, Lzrc/widget/ZrcListView;->mDividerHeight:I

    return v0
.end method

.method public getFooterViewsCount()I
    .registers 2

    .line 172
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mFooterViewInfos:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getHeaderViewsCount()I
    .registers 2

    .line 119
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mHeaderViewInfos:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItemsCanFocus()Z
    .registers 2

    .line 909
    iget-boolean v0, p0, Lzrc/widget/ZrcListView;->mItemsCanFocus:Z

    return v0
.end method

.method public getMaxScrollAmount()I
    .registers 3

    .line 75
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getBottom()I

    move-result v0

    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getTop()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    const v1, 0x3ea8f5c3    # 0.33f

    mul-float v0, v0, v1

    float-to-int v0, v0

    return v0
.end method

.method public isOpaque()Z
    .registers 7

    .line 927
    iget-boolean v0, p0, Lzrc/widget/ZrcListView;->mCachingActive:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lzrc/widget/ZrcListView;->mIsCacheColorOpaque:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lzrc/widget/ZrcListView;->mDividerIsOpaque:Z

    if-nez v0, :cond_14

    .line 928
    :cond_e
    invoke-super {p0}, Lzrc/widget/ZrcAbsListView;->isOpaque()Z

    move-result v0

    if-eqz v0, :cond_16

    :cond_14
    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    if-eqz v0, :cond_5d

    .line 932
    iget-object v3, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    if-eqz v3, :cond_25

    iget-object v3, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    iget v4, p0, Lzrc/widget/ZrcListView;->mFirstTopOffset:I

    add-int/2addr v3, v4

    goto :goto_29

    .line 933
    :cond_25
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getPaddingTop()I

    move-result v3

    .line 934
    :goto_29
    invoke-virtual {p0, v2}, Lzrc/widget/ZrcListView;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_5c

    .line 935
    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v4

    if-le v4, v3, :cond_36

    goto :goto_5c

    .line 938
    :cond_36
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getHeight()I

    move-result v3

    iget-object v4, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    if-eqz v4, :cond_46

    iget-object v4, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    iget v5, p0, Lzrc/widget/ZrcListView;->mLastBottomOffset:I

    add-int/2addr v4, v5

    goto :goto_4a

    .line 940
    :cond_46
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getPaddingBottom()I

    move-result v4

    :goto_4a
    sub-int/2addr v3, v4

    .line 941
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getChildCount()I

    move-result v4

    sub-int/2addr v4, v1

    invoke-virtual {p0, v4}, Lzrc/widget/ZrcListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_5c

    .line 942
    invoke-virtual {v1}, Landroid/view/View;->getBottom()I

    move-result v1

    if-ge v1, v3, :cond_5d

    :cond_5c
    :goto_5c
    return v2

    :cond_5d
    return v0
.end method

.method protected layoutChildren()V
    .registers 13

    .line 554
    iget-boolean v7, p0, Lzrc/widget/ZrcListView;->mBlockLayoutRequests:Z

    if-eqz v7, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 558
    iput-boolean v0, p0, Lzrc/widget/ZrcListView;->mBlockLayoutRequests:Z

    const/4 v8, 0x0

    .line 560
    :try_start_9
    invoke-super {p0}, Lzrc/widget/ZrcAbsListView;->layoutChildren()V

    .line 561
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->invalidate()V

    .line 562
    iget-object v1, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    iget v2, p0, Lzrc/widget/ZrcListView;->mFirstTopOffset:I

    add-int/2addr v1, v2

    .line 564
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getBottom()I

    move-result v2

    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getTop()I

    move-result v3

    sub-int/2addr v2, v3

    iget-object v3, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v2, v3

    iget v3, p0, Lzrc/widget/ZrcListView;->mLastBottomOffset:I

    sub-int/2addr v2, v3

    .line 565
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getChildCount()I

    move-result v3

    .line 567
    iget-boolean v4, p0, Lzrc/widget/ZrcListView;->mDataChanged:Z

    if-eqz v4, :cond_32

    .line 569
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->handleDataChanged()V

    .line 574
    :cond_32
    iget-object v5, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v5, :cond_82

    iget v5, p0, Lzrc/widget/ZrcListView;->mItemCount:I

    iget-object v6, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v6}, Landroid/widget/ListAdapter;->getCount()I

    move-result v6

    if-ne v5, v6, :cond_41

    goto :goto_82

    .line 575
    :cond_41
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "The content of the adapter has changed but ListView did not receive a notification. Make sure the content of your adapter is not modified from a background thread, but only from the UI thread. Make sure your adapter calls notifyDataSetChanged() when its content changes. [in ListView("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 579
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") with Adapter("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    .line 581
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 587
    :cond_82
    :goto_82
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getFocusedChild()Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_8b

    .line 589
    invoke-virtual {v5, v0}, Landroid/view/View;->setHasTransientState(Z)V

    .line 594
    :cond_8b
    iget v5, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    .line 595
    iget v6, p0, Lzrc/widget/ZrcListView;->mFirstTop:I

    .line 596
    iget-object v9, p0, Lzrc/widget/ZrcListView;->mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

    if-eqz v4, :cond_a2

    const/4 v4, 0x0

    :goto_94
    if-ge v4, v3, :cond_a5

    .line 599
    invoke-virtual {p0, v4}, Lzrc/widget/ZrcListView;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    add-int v11, v5, v4

    invoke-virtual {v9, v10, v11}, Lzrc/widget/ZrcAbsListView$RecycleBin;->addScrapView(Landroid/view/View;I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_94

    .line 602
    :cond_a2
    invoke-virtual {v9, v3, v5}, Lzrc/widget/ZrcAbsListView$RecycleBin;->fillActiveViews(II)V

    .line 606
    :cond_a5
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->detachAllViewsFromParent()V

    .line 607
    invoke-virtual {v9}, Lzrc/widget/ZrcAbsListView$RecycleBin;->removeSkippedScrap()V

    .line 608
    iget v3, p0, Lzrc/widget/ZrcListView;->mLayoutMode:I

    if-eq v3, v0, :cond_105

    const/4 v1, 0x3

    if-eq v3, v1, :cond_fb

    .line 618
    iget v2, p0, Lzrc/widget/ZrcListView;->mItemCount:I

    if-nez v2, :cond_be

    .line 619
    iget v2, p0, Lzrc/widget/ZrcListView;->mTouchMode:I

    if-eq v2, v1, :cond_10a

    .line 620
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->scrollToAdjustViewsUpOrDown()V

    goto :goto_10a

    .line 622
    :cond_be
    iget v2, p0, Lzrc/widget/ZrcListView;->mItemCount:I

    if-lt v5, v2, :cond_f0

    .line 623
    iget v1, p0, Lzrc/widget/ZrcListView;->mItemCount:I

    sub-int/2addr v1, v0

    iput v1, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    .line 624
    iget v2, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    iget-object v1, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget v5, v1, Landroid/graphics/Rect;->left:I

    const/4 v6, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lzrc/widget/ZrcListView;->makeAndAddView(IIZIZ)Landroid/view/View;

    move-result-object v1

    .line 625
    iget v2, p0, Lzrc/widget/ZrcListView;->mItemAnimForTopIn:I

    if-eqz v2, :cond_ec

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_ec

    .line 627
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget v3, p0, Lzrc/widget/ZrcListView;->mItemAnimForTopIn:I

    invoke-static {v2, v3}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v2

    .line 626
    invoke-virtual {v1, v2}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 629
    :cond_ec
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->scrollToAdjustViewsUpOrDown()V

    goto :goto_10a

    .line 631
    :cond_f0
    invoke-direct {p0, v5, v6, v8}, Lzrc/widget/ZrcListView;->fillDown(IIZ)V

    .line 632
    iget v2, p0, Lzrc/widget/ZrcListView;->mTouchMode:I

    if-eq v2, v1, :cond_10a

    .line 633
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->scrollToAdjustViewsUpOrDown()V

    goto :goto_10a

    .line 610
    :cond_fb
    iget v1, p0, Lzrc/widget/ZrcListView;->mItemCount:I

    sub-int/2addr v1, v0

    invoke-direct {p0, v1, v2, v8}, Lzrc/widget/ZrcListView;->fillUp(IIZ)V

    .line 611
    invoke-direct {p0}, Lzrc/widget/ZrcListView;->adjustViewsUp()V

    goto :goto_10a

    .line 614
    :cond_105
    iput v8, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    .line 615
    invoke-direct {p0, v1}, Lzrc/widget/ZrcListView;->fillFromTop(I)V

    .line 640
    :cond_10a
    :goto_10a
    invoke-virtual {v9}, Lzrc/widget/ZrcAbsListView$RecycleBin;->scrapActiveViews()V

    .line 643
    iget v1, p0, Lzrc/widget/ZrcListView;->mTouchMode:I

    if-eq v1, v0, :cond_11d

    iget v0, p0, Lzrc/widget/ZrcListView;->mTouchMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_117

    goto :goto_11d

    .line 649
    :cond_117
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mSelectorRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->setEmpty()V

    goto :goto_12d

    .line 644
    :cond_11d
    :goto_11d
    iget v0, p0, Lzrc/widget/ZrcListView;->mMotionPosition:I

    iget v1, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lzrc/widget/ZrcListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_12d

    .line 646
    iget v1, p0, Lzrc/widget/ZrcListView;->mMotionPosition:I

    invoke-virtual {p0, v1, v0}, Lzrc/widget/ZrcListView;->positionSelector(ILandroid/view/View;)V

    .line 652
    :cond_12d
    :goto_12d
    iput v8, p0, Lzrc/widget/ZrcListView;->mLayoutMode:I

    .line 653
    iput-boolean v8, p0, Lzrc/widget/ZrcListView;->mDataChanged:Z

    .line 654
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mPositionScrollAfterLayout:Ljava/lang/Runnable;

    if-eqz v0, :cond_13d

    .line 655
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mPositionScrollAfterLayout:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lzrc/widget/ZrcListView;->post(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    .line 656
    iput-object v0, p0, Lzrc/widget/ZrcListView;->mPositionScrollAfterLayout:Ljava/lang/Runnable;

    .line 658
    :cond_13d
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->updateScrollIndicators()V

    .line 660
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->invokeOnItemScrollListener()V
    :try_end_143
    .catchall {:try_start_9 .. :try_end_143} :catchall_148

    if-nez v7, :cond_147

    .line 663
    iput-boolean v8, p0, Lzrc/widget/ZrcListView;->mBlockLayoutRequests:Z

    :cond_147
    return-void

    :catchall_148
    move-exception v0

    if-nez v7, :cond_14d

    iput-boolean v8, p0, Lzrc/widget/ZrcListView;->mBlockLayoutRequests:Z

    :cond_14d
    throw v0
.end method

.method final measureHeightOfChildren(IIIII)I
    .registers 15

    .line 473
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    if-nez v0, :cond_14

    .line 475
    iget-object p1, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->top:I

    iget-object p2, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->bottom:I

    add-int/2addr p1, p2

    iget p2, p0, Lzrc/widget/ZrcListView;->mFirstTopOffset:I

    add-int/2addr p1, p2

    iget p2, p0, Lzrc/widget/ZrcListView;->mLastBottomOffset:I

    add-int/2addr p1, p2

    return p1

    .line 479
    :cond_14
    iget-object v1, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    iget-object v2, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, v2

    iget v2, p0, Lzrc/widget/ZrcListView;->mFirstTopOffset:I

    add-int/2addr v1, v2

    iget v2, p0, Lzrc/widget/ZrcListView;->mLastBottomOffset:I

    add-int/2addr v1, v2

    .line 481
    iget v2, p0, Lzrc/widget/ZrcListView;->mDividerHeight:I

    const/4 v3, 0x0

    if-lez v2, :cond_2d

    iget-object v4, p0, Lzrc/widget/ZrcListView;->mDivider:Landroid/graphics/drawable/Drawable;

    if-eqz v4, :cond_2d

    goto :goto_2e

    :cond_2d
    const/4 v2, 0x0

    :goto_2e
    const/4 v4, -0x1

    if-ne p3, v4, :cond_37

    .line 489
    invoke-interface {v0}, Landroid/widget/ListAdapter;->getCount()I

    move-result p3

    add-int/lit8 p3, p3, -0x1

    .line 490
    :cond_37
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

    .line 491
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->recycleOnMeasure()Z

    move-result v5

    .line 492
    iget-object v6, p0, Lzrc/widget/ZrcListView;->mIsScrap:[Z

    :goto_3f
    if-gt p2, p3, :cond_77

    .line 495
    invoke-virtual {p0, p2, v6}, Lzrc/widget/ZrcListView;->obtainView(I[Z)Landroid/view/View;

    move-result-object v7

    .line 497
    invoke-direct {p0, v7, p2, p1}, Lzrc/widget/ZrcListView;->measureScrapChild(Landroid/view/View;II)V

    if-lez p2, :cond_4b

    add-int/2addr v1, v2

    :cond_4b
    if-eqz v5, :cond_5e

    .line 506
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Lzrc/widget/ZrcAbsListView$LayoutParams;

    iget v8, v8, Lzrc/widget/ZrcAbsListView$LayoutParams;->viewType:I

    invoke-virtual {v0, v8}, Lzrc/widget/ZrcAbsListView$RecycleBin;->shouldRecycleViewType(I)Z

    move-result v8

    if-eqz v8, :cond_5e

    .line 507
    invoke-virtual {v0, v7, v4}, Lzrc/widget/ZrcAbsListView$RecycleBin;->addScrapView(Landroid/view/View;I)V

    .line 510
    :cond_5e
    invoke-virtual {v7}, Landroid/view/View;->getMeasuredHeight()I

    move-result v7

    add-int/2addr v1, v7

    if-lt v1, p4, :cond_6f

    if-ltz p5, :cond_6e

    if-le p2, p5, :cond_6e

    if-lez v3, :cond_6e

    if-eq v1, p4, :cond_6e

    move p4, v3

    :cond_6e
    return p4

    :cond_6f
    if-ltz p5, :cond_74

    if-lt p2, p5, :cond_74

    move v3, v1

    :cond_74
    add-int/lit8 p2, p2, 0x1

    goto :goto_3f

    :cond_77
    return v1
.end method

.method protected onFinishInflate()V
    .registers 4

    .line 1155
    invoke-super {p0}, Lzrc/widget/ZrcAbsListView;->onFinishInflate()V

    .line 1156
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getChildCount()I

    move-result v0

    if-lez v0, :cond_19

    const/4 v1, 0x0

    :goto_a
    if-ge v1, v0, :cond_16

    .line 1159
    invoke-virtual {p0, v1}, Lzrc/widget/ZrcListView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0, v2}, Lzrc/widget/ZrcListView;->addHeaderView(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 1161
    :cond_16
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->removeAllViews()V

    :cond_19
    return-void
.end method

.method protected onFocusChanged(ZILandroid/graphics/Rect;)V
    .registers 10

    .line 1110
    invoke-super {p0, p1, p2, p3}, Lzrc/widget/ZrcAbsListView;->onFocusChanged(ZILandroid/graphics/Rect;)V

    .line 1112
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v0, :cond_53

    if-eqz p1, :cond_53

    if-eqz p3, :cond_53

    .line 1114
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getScrollX()I

    move-result p1

    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getScrollY()I

    move-result v1

    invoke-virtual {p3, p1, v1}, Landroid/graphics/Rect;->offset(II)V

    .line 1118
    invoke-interface {v0}, Landroid/widget/ListAdapter;->getCount()I

    move-result p1

    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getChildCount()I

    move-result v1

    iget v2, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    add-int/2addr v1, v2

    const/4 v2, 0x0

    if-ge p1, v1, :cond_29

    .line 1119
    iput v2, p0, Lzrc/widget/ZrcListView;->mLayoutMode:I

    .line 1120
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->layoutChildren()V

    .line 1125
    :cond_29
    iget-object p1, p0, Lzrc/widget/ZrcListView;->mTempRect:Landroid/graphics/Rect;

    const v1, 0x7fffffff

    .line 1127
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getChildCount()I

    move-result v3

    .line 1128
    iget v4, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    :goto_34
    if-ge v2, v3, :cond_53

    add-int v5, v4, v2

    .line 1132
    invoke-interface {v0, v5}, Landroid/widget/ListAdapter;->isEnabled(I)Z

    move-result v5

    if-nez v5, :cond_3f

    goto :goto_50

    .line 1136
    :cond_3f
    invoke-virtual {p0, v2}, Lzrc/widget/ZrcListView;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 1137
    invoke-virtual {v5, p1}, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V

    .line 1138
    invoke-virtual {p0, v5, p1}, Lzrc/widget/ZrcListView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 1139
    invoke-static {p3, p1, p2}, Lzrc/widget/ZrcListView;->getDistance(Landroid/graphics/Rect;Landroid/graphics/Rect;I)I

    move-result v5

    if-ge v5, v1, :cond_50

    move v1, v5

    :cond_50
    :goto_50
    add-int/lit8 v2, v2, 0x1

    goto :goto_34

    .line 1147
    :cond_53
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->requestLayout()V

    return-void
.end method

.method protected onMeasure(II)V
    .registers 12

    .line 395
    invoke-super {p0, p1, p2}, Lzrc/widget/ZrcAbsListView;->onMeasure(II)V

    .line 397
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 398
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    .line 399
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v2

    .line 400
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 406
    iget-object v3, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    const/4 v4, 0x0

    if-nez v3, :cond_1a

    const/4 v3, 0x0

    goto :goto_20

    :cond_1a
    iget-object v3, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v3}, Landroid/widget/ListAdapter;->getCount()I

    move-result v3

    :goto_20
    iput v3, p0, Lzrc/widget/ZrcListView;->mItemCount:I

    .line 407
    iget v3, p0, Lzrc/widget/ZrcListView;->mItemCount:I

    if-lez v3, :cond_60

    if-eqz v0, :cond_2a

    if-nez v1, :cond_60

    .line 409
    :cond_2a
    iget-object v3, p0, Lzrc/widget/ZrcListView;->mIsScrap:[Z

    invoke-virtual {p0, v4, v3}, Lzrc/widget/ZrcListView;->obtainView(I[Z)Landroid/view/View;

    move-result-object v3

    .line 411
    invoke-direct {p0, v3, v4, p1}, Lzrc/widget/ZrcListView;->measureScrapChild(Landroid/view/View;II)V

    .line 413
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v5

    .line 414
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v6

    .line 415
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredState()I

    move-result v7

    invoke-static {v4, v7}, Lzrc/widget/ZrcListView;->combineMeasuredStates(II)I

    move-result v4

    .line 417
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->recycleOnMeasure()Z

    move-result v7

    if-eqz v7, :cond_62

    iget-object v7, p0, Lzrc/widget/ZrcListView;->mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

    .line 419
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Lzrc/widget/ZrcAbsListView$LayoutParams;

    iget v8, v8, Lzrc/widget/ZrcAbsListView$LayoutParams;->viewType:I

    invoke-virtual {v7, v8}, Lzrc/widget/ZrcAbsListView$RecycleBin;->shouldRecycleViewType(I)Z

    move-result v7

    if-eqz v7, :cond_62

    .line 420
    iget-object v7, p0, Lzrc/widget/ZrcListView;->mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

    const/4 v8, -0x1

    invoke-virtual {v7, v3, v8}, Lzrc/widget/ZrcAbsListView$RecycleBin;->addScrapView(Landroid/view/View;I)V

    goto :goto_62

    :cond_60
    const/4 v5, 0x0

    const/4 v6, 0x0

    :cond_62
    :goto_62
    if-nez v0, :cond_74

    .line 425
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    iget-object v2, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    add-int/2addr v0, v2

    add-int/2addr v0, v5

    .line 426
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getVerticalScrollbarWidth()I

    move-result v2

    add-int/2addr v0, v2

    goto :goto_78

    :cond_74
    const/high16 v0, -0x1000000

    and-int/2addr v0, v4

    or-int/2addr v0, v2

    :goto_78
    if-nez v1, :cond_8a

    .line 432
    iget-object p2, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->top:I

    iget-object v2, p0, Lzrc/widget/ZrcListView;->mListPadding:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    add-int/2addr p2, v2

    add-int/2addr p2, v6

    iget v2, p0, Lzrc/widget/ZrcListView;->mFirstTopOffset:I

    add-int/2addr p2, v2

    iget v2, p0, Lzrc/widget/ZrcListView;->mLastBottomOffset:I

    add-int/2addr p2, v2

    :cond_8a
    move v6, p2

    const/high16 p2, -0x80000000

    if-ne v1, p2, :cond_98

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v7, -0x1

    move-object v2, p0

    move v3, p1

    .line 437
    invoke-virtual/range {v2 .. v7}, Lzrc/widget/ZrcListView;->measureHeightOfChildren(IIIII)I

    move-result v6

    .line 440
    :cond_98
    invoke-virtual {p0, v0, v6}, Lzrc/widget/ZrcListView;->setMeasuredDimension(II)V

    .line 441
    iput p1, p0, Lzrc/widget/ZrcListView;->mWidthMeasureSpec:I

    return-void
.end method

.method protected recycleOnMeasure()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public removeFooterView(Landroid/view/View;)Z
    .registers 4

    .line 176
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mFooterViewInfos:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_26

    .line 178
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v0, :cond_21

    iget-object v0, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    check-cast v0, Lzrc/widget/HeaderViewListAdapter;

    invoke-virtual {v0, p1}, Lzrc/widget/HeaderViewListAdapter;->removeFooter(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 179
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mDataSetObserver:Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;

    if-eqz v0, :cond_20

    .line 180
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mDataSetObserver:Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;

    invoke-virtual {v0}, Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;->onChanged()V

    :cond_20
    const/4 v1, 0x1

    .line 184
    :cond_21
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mFooterViewInfos:Ljava/util/ArrayList;

    invoke-direct {p0, p1, v0}, Lzrc/widget/ZrcListView;->removeFixedViewInfo(Landroid/view/View;Ljava/util/ArrayList;)V

    :cond_26
    return v1
.end method

.method public removeHeaderView(Landroid/view/View;)Z
    .registers 4

    .line 123
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mHeaderViewInfos:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_26

    .line 125
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v0, :cond_21

    iget-object v0, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    check-cast v0, Lzrc/widget/HeaderViewListAdapter;

    invoke-virtual {v0, p1}, Lzrc/widget/HeaderViewListAdapter;->removeHeader(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 126
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mDataSetObserver:Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;

    if-eqz v0, :cond_20

    .line 127
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mDataSetObserver:Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;

    invoke-virtual {v0}, Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;->onChanged()V

    :cond_20
    const/4 v1, 0x1

    .line 131
    :cond_21
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mHeaderViewInfos:Ljava/util/ArrayList;

    invoke-direct {p0, p1, v0}, Lzrc/widget/ZrcListView;->removeFixedViewInfo(Landroid/view/View;Ljava/util/ArrayList;)V

    :cond_26
    return v1
.end method

.method public requestChildRectangleOnScreen(Landroid/view/View;Landroid/graphics/Rect;Z)Z
    .registers 10

    .line 253
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result p3

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v0

    invoke-virtual {p2, p3, v0}, Landroid/graphics/Rect;->offset(II)V

    .line 254
    invoke-virtual {p1}, Landroid/view/View;->getScrollX()I

    move-result p3

    neg-int p3, p3

    invoke-virtual {p1}, Landroid/view/View;->getScrollY()I

    move-result v0

    neg-int v0, v0

    invoke-virtual {p2, p3, v0}, Landroid/graphics/Rect;->offset(II)V

    .line 256
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getHeight()I

    move-result p3

    .line 257
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getScrollY()I

    move-result v0

    add-int v1, v0, p3

    .line 260
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->getChildCount()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    .line 261
    invoke-virtual {p0, v2}, Lzrc/widget/ZrcListView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getBottom()I

    move-result v2

    .line 265
    iget v4, p2, Landroid/graphics/Rect;->bottom:I

    const/4 v5, 0x0

    if-le v4, v1, :cond_4d

    iget v4, p2, Landroid/graphics/Rect;->top:I

    if-le v4, v0, :cond_4d

    .line 270
    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v4

    if-le v4, p3, :cond_43

    .line 272
    iget p2, p2, Landroid/graphics/Rect;->top:I

    sub-int/2addr p2, v0

    goto :goto_46

    .line 275
    :cond_43
    iget p2, p2, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p2, v1

    :goto_46
    add-int/2addr p2, v5

    sub-int/2addr v2, v1

    .line 280
    invoke-static {p2, v2}, Ljava/lang/Math;->min(II)I

    move-result p2

    goto :goto_76

    .line 281
    :cond_4d
    iget v2, p2, Landroid/graphics/Rect;->top:I

    if-ge v2, v0, :cond_75

    iget v2, p2, Landroid/graphics/Rect;->bottom:I

    if-ge v2, v1, :cond_75

    .line 286
    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v2

    if-le v2, p3, :cond_61

    .line 288
    iget p2, p2, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v1, p2

    rsub-int/lit8 p2, v1, 0x0

    goto :goto_67

    .line 291
    :cond_61
    iget p2, p2, Landroid/graphics/Rect;->top:I

    sub-int p2, v0, p2

    rsub-int/lit8 p2, p2, 0x0

    .line 296
    :goto_67
    invoke-virtual {p0, v5}, Lzrc/widget/ZrcListView;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    invoke-virtual {p3}, Landroid/view/View;->getTop()I

    move-result p3

    sub-int/2addr p3, v0

    .line 298
    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result p2

    goto :goto_76

    :cond_75
    const/4 p2, 0x0

    :goto_76
    if-eqz p2, :cond_79

    goto :goto_7a

    :cond_79
    const/4 v3, 0x0

    :goto_7a
    if-eqz v3, :cond_87

    neg-int p2, p2

    .line 303
    invoke-direct {p0, p2}, Lzrc/widget/ZrcListView;->scrollListItemsBy(I)V

    const/4 p2, -0x1

    .line 304
    invoke-virtual {p0, p2, p1}, Lzrc/widget/ZrcListView;->positionSelector(ILandroid/view/View;)V

    .line 305
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->invalidate()V

    :cond_87
    return v3
.end method

.method resetList()V
    .registers 2

    .line 231
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mHeaderViewInfos:Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Lzrc/widget/ZrcListView;->clearRecycledState(Ljava/util/ArrayList;)V

    .line 232
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mFooterViewInfos:Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Lzrc/widget/ZrcListView;->clearRecycledState(Ljava/util/ArrayList;)V

    .line 233
    invoke-super {p0}, Lzrc/widget/ZrcAbsListView;->resetList()V

    const/4 v0, 0x0

    .line 234
    iput v0, p0, Lzrc/widget/ZrcListView;->mLayoutMode:I

    return-void
.end method

.method public bridge synthetic setAdapter(Landroid/widget/Adapter;)V
    .registers 2

    .line 27
    check-cast p1, Landroid/widget/ListAdapter;

    invoke-virtual {p0, p1}, Lzrc/widget/ZrcListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method public setAdapter(Landroid/widget/ListAdapter;)V
    .registers 5

    .line 197
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lzrc/widget/ZrcListView;->mDataSetObserver:Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;

    if-eqz v0, :cond_f

    .line 198
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    iget-object v1, p0, Lzrc/widget/ZrcListView;->mDataSetObserver:Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;

    invoke-interface {v0, v1}, Landroid/widget/ListAdapter;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 200
    :cond_f
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->resetList()V

    .line 201
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

    invoke-virtual {v0}, Lzrc/widget/ZrcAbsListView$RecycleBin;->clear()V

    .line 203
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mHeaderViewInfos:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-gtz v0, :cond_2b

    iget-object v0, p0, Lzrc/widget/ZrcListView;->mFooterViewInfos:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_28

    goto :goto_2b

    .line 206
    :cond_28
    iput-object p1, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    goto :goto_36

    .line 204
    :cond_2b
    :goto_2b
    new-instance v0, Lzrc/widget/HeaderViewListAdapter;

    iget-object v1, p0, Lzrc/widget/ZrcListView;->mHeaderViewInfos:Ljava/util/ArrayList;

    iget-object v2, p0, Lzrc/widget/ZrcListView;->mFooterViewInfos:Ljava/util/ArrayList;

    invoke-direct {v0, v1, v2, p1}, Lzrc/widget/HeaderViewListAdapter;-><init>(Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ListAdapter;)V

    iput-object v0, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    .line 209
    :goto_36
    invoke-super {p0, p1}, Lzrc/widget/ZrcAbsListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 211
    iget-object p1, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz p1, :cond_6e

    .line 212
    iget-object p1, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {p1}, Landroid/widget/ListAdapter;->areAllItemsEnabled()Z

    move-result p1

    iput-boolean p1, p0, Lzrc/widget/ZrcListView;->mAreAllItemsSelectable:Z

    .line 213
    iget p1, p0, Lzrc/widget/ZrcListView;->mItemCount:I

    iput p1, p0, Lzrc/widget/ZrcListView;->mOldItemCount:I

    .line 214
    iget-object p1, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {p1}, Landroid/widget/ListAdapter;->getCount()I

    move-result p1

    iput p1, p0, Lzrc/widget/ZrcListView;->mItemCount:I

    .line 215
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->checkFocus()V

    .line 217
    new-instance p1, Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;

    invoke-direct {p1, p0}, Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;-><init>(Lzrc/widget/ZrcAbsListView;)V

    iput-object p1, p0, Lzrc/widget/ZrcListView;->mDataSetObserver:Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;

    .line 218
    iget-object p1, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    iget-object v0, p0, Lzrc/widget/ZrcListView;->mDataSetObserver:Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;

    invoke-interface {p1, v0}, Landroid/widget/ListAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 220
    iget-object p1, p0, Lzrc/widget/ZrcListView;->mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

    iget-object v0, p0, Lzrc/widget/ZrcListView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v0}, Landroid/widget/ListAdapter;->getViewTypeCount()I

    move-result v0

    invoke-virtual {p1, v0}, Lzrc/widget/ZrcAbsListView$RecycleBin;->setViewTypeCount(I)V

    goto :goto_74

    :cond_6e
    const/4 p1, 0x1

    .line 222
    iput-boolean p1, p0, Lzrc/widget/ZrcListView;->mAreAllItemsSelectable:Z

    .line 223
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->checkFocus()V

    .line 226
    :goto_74
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->requestLayout()V

    return-void
.end method

.method public setCacheColorHint(I)V
    .registers 4

    ushr-int/lit8 v0, p1, 0x18

    const/16 v1, 0xff

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    .line 952
    :goto_9
    iput-boolean v0, p0, Lzrc/widget/ZrcListView;->mIsCacheColorOpaque:Z

    if-eqz v0, :cond_1d

    .line 954
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mDividerPaint:Landroid/graphics/Paint;

    if-nez v0, :cond_18

    .line 955
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lzrc/widget/ZrcListView;->mDividerPaint:Landroid/graphics/Paint;

    .line 957
    :cond_18
    iget-object v0, p0, Lzrc/widget/ZrcListView;->mDividerPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 959
    :cond_1d
    invoke-super {p0, p1}, Lzrc/widget/ZrcAbsListView;->setCacheColorHint(I)V

    return-void
.end method

.method public setDivider(Landroid/graphics/drawable/Drawable;)V
    .registers 4

    const/4 v0, 0x0

    if-eqz p1, :cond_a

    .line 1070
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    iput v1, p0, Lzrc/widget/ZrcListView;->mDividerHeight:I

    goto :goto_c

    .line 1072
    :cond_a
    iput v0, p0, Lzrc/widget/ZrcListView;->mDividerHeight:I

    .line 1074
    :goto_c
    iput-object p1, p0, Lzrc/widget/ZrcListView;->mDivider:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_17

    .line 1075
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getOpacity()I

    move-result p1

    const/4 v1, -0x1

    if-ne p1, v1, :cond_18

    :cond_17
    const/4 v0, 0x1

    :cond_18
    iput-boolean v0, p0, Lzrc/widget/ZrcListView;->mDividerIsOpaque:Z

    .line 1076
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->requestLayout()V

    .line 1077
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->invalidate()V

    return-void
.end method

.method public setDividerHeight(I)V
    .registers 2

    .line 1085
    iput p1, p0, Lzrc/widget/ZrcListView;->mDividerHeight:I

    .line 1086
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->requestLayout()V

    .line 1087
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->invalidate()V

    return-void
.end method

.method public setFooterDividersEnabled(Z)V
    .registers 2

    .line 1100
    iput-boolean p1, p0, Lzrc/widget/ZrcListView;->mFooterDividersEnabled:Z

    .line 1101
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->invalidate()V

    return-void
.end method

.method public setHeaderDividersEnabled(Z)V
    .registers 2

    .line 1091
    iput-boolean p1, p0, Lzrc/widget/ZrcListView;->mHeaderDividersEnabled:Z

    .line 1092
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->invalidate()V

    return-void
.end method

.method public setItemAnimForBottomIn(I)V
    .registers 2

    .line 1180
    iput p1, p0, Lzrc/widget/ZrcListView;->mItemAnimForBottomIn:I

    return-void
.end method

.method public setItemAnimForTopIn(I)V
    .registers 2

    .line 1171
    iput p1, p0, Lzrc/widget/ZrcListView;->mItemAnimForTopIn:I

    return-void
.end method

.method public setItemsCanFocus(Z)V
    .registers 2

    .line 919
    iput-boolean p1, p0, Lzrc/widget/ZrcListView;->mItemsCanFocus:Z

    if-nez p1, :cond_9

    const/high16 p1, 0x60000

    .line 921
    invoke-virtual {p0, p1}, Lzrc/widget/ZrcListView;->setDescendantFocusability(I)V

    :cond_9
    return-void
.end method

.method public setSelection(I)V
    .registers 2

    .line 1184
    iput p1, p0, Lzrc/widget/ZrcListView;->mFirstPosition:I

    const/4 p1, 0x0

    .line 1185
    iput p1, p0, Lzrc/widget/ZrcListView;->mFirstTop:I

    .line 1186
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->layoutChildren()V

    .line 1187
    invoke-virtual {p0}, Lzrc/widget/ZrcListView;->correctTooHighOrTooLow()V

    return-void
.end method
