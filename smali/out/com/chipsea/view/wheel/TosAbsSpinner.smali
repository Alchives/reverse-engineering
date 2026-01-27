.class public abstract Lcom/chipsea/view/wheel/TosAbsSpinner;
.super Lcom/chipsea/view/wheel/TosAdapterView;
.source "TosAbsSpinner.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;,
        Lcom/chipsea/view/wheel/TosAbsSpinner$SavedState;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chipsea/view/wheel/TosAdapterView<",
        "Landroid/widget/SpinnerAdapter;",
        ">;"
    }
.end annotation


# instance fields
.field mAdapter:Landroid/widget/SpinnerAdapter;

.field mBlockLayoutRequests:Z

.field private mDataSetObserver:Landroid/database/DataSetObserver;

.field mHeightMeasureSpec:I

.field mInterpolator:Landroid/view/animation/Interpolator;

.field mRecycler:Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;

.field mSelectedView:Landroid/view/View;

.field mSelectionBottomPadding:I

.field mSelectionLeftPadding:I

.field mSelectionRightPadding:I

.field mSelectionTopPadding:I

.field mSpinnerPadding:Landroid/graphics/Rect;

.field private mTouchFrame:Landroid/graphics/Rect;

.field mWidthMeasureSpec:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 68
    invoke-direct {p0, p1}, Lcom/chipsea/view/wheel/TosAdapterView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 49
    iput p1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSelectionLeftPadding:I

    .line 50
    iput p1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSelectionTopPadding:I

    .line 51
    iput p1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSelectionRightPadding:I

    .line 52
    iput p1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSelectionBottomPadding:I

    .line 53
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSpinnerPadding:Landroid/graphics/Rect;

    const/4 p1, 0x0

    .line 54
    iput-object p1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSelectedView:Landroid/view/View;

    .line 57
    new-instance p1, Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;

    invoke-direct {p1, p0}, Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;-><init>(Lcom/chipsea/view/wheel/TosAbsSpinner;)V

    iput-object p1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mRecycler:Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;

    .line 69
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->initAbsSpinner()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    .line 73
    invoke-direct {p0, p1, p2, v0}, Lcom/chipsea/view/wheel/TosAbsSpinner;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 6

    .line 77
    invoke-direct {p0, p1, p2, p3}, Lcom/chipsea/view/wheel/TosAdapterView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    .line 49
    iput v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSelectionLeftPadding:I

    .line 50
    iput v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSelectionTopPadding:I

    .line 51
    iput v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSelectionRightPadding:I

    .line 52
    iput v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSelectionBottomPadding:I

    .line 53
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSpinnerPadding:Landroid/graphics/Rect;

    const/4 v1, 0x0

    .line 54
    iput-object v1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSelectedView:Landroid/view/View;

    .line 57
    new-instance v1, Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;

    invoke-direct {v1, p0}, Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;-><init>(Lcom/chipsea/view/wheel/TosAbsSpinner;)V

    iput-object v1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mRecycler:Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;

    .line 78
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->initAbsSpinner()V

    .line 80
    sget-object v1, Lcom/leaone/btcontrol/view_library/R$styleable;->AbsSpinner:[I

    invoke-virtual {p1, p2, v1, p3, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 83
    sget p3, Lcom/leaone/btcontrol/view_library/R$styleable;->AbsSpinner_entries:I

    invoke-virtual {p2, p3}, Landroid/content/res/TypedArray;->getTextArray(I)[Ljava/lang/CharSequence;

    move-result-object p3

    if-eqz p3, :cond_3f

    .line 85
    new-instance v0, Landroid/widget/ArrayAdapter;

    const v1, 0x1090008

    invoke-direct {v0, p1, v1, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    const p1, 0x1090009

    .line 87
    invoke-virtual {v0, p1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 88
    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 91
    :cond_3f
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method static synthetic access$100(Lcom/chipsea/view/wheel/TosAbsSpinner;Landroid/view/View;Z)V
    .registers 3

    .line 42
    invoke-virtual {p0, p1, p2}, Lcom/chipsea/view/wheel/TosAbsSpinner;->removeDetachedView(Landroid/view/View;Z)V

    return-void
.end method

.method private initAbsSpinner()V
    .registers 2

    const/4 v0, 0x1

    .line 98
    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->setFocusable(Z)V

    const/4 v0, 0x0

    .line 99
    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->setWillNotDraw(Z)V

    return-void
.end method


# virtual methods
.method protected generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 4

    .line 290
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method public bridge synthetic getAdapter()Landroid/widget/Adapter;
    .registers 2

    .line 42
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->getAdapter()Landroid/widget/SpinnerAdapter;

    move-result-object v0

    return-object v0
.end method

.method public getAdapter()Landroid/widget/SpinnerAdapter;
    .registers 2

    .line 394
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mAdapter:Landroid/widget/SpinnerAdapter;

    return-object v0
.end method

.method getChildHeight(Landroid/view/View;)I
    .registers 2

    .line 281
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    return p1
.end method

.method getChildWidth(Landroid/view/View;)I
    .registers 2

    .line 285
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    return p1
.end method

.method public getCount()I
    .registers 2

    .line 399
    iget v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mItemCount:I

    return v0
.end method

.method protected getDataSetObserver()Landroid/database/DataSetObserver;
    .registers 2

    .line 61
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mDataSetObserver:Landroid/database/DataSetObserver;

    return-object v0
.end method

.method public getSelectedView()Landroid/view/View;
    .registers 3

    .line 372
    iget v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mItemCount:I

    if-lez v0, :cond_12

    iget v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSelectedPosition:I

    if-ltz v0, :cond_12

    .line 373
    iget v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSelectedPosition:I

    iget v1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mFirstPosition:I

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    return-object v0

    :cond_12
    const/4 v0, 0x0

    return-object v0
.end method

.method handleDataChanged()V
    .registers 1

    .line 311
    invoke-super {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->handleDataChanged()V

    return-void
.end method

.method abstract layout(IZ)V
.end method

.method protected onMeasure(II)V
    .registers 9

    .line 176
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 208
    iget-object v1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSpinnerPadding:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->getPaddingLeft()I

    move-result v2

    iget v3, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSelectionLeftPadding:I

    if-le v2, v3, :cond_12

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->getPaddingLeft()I

    move-result v3

    :cond_12
    iput v3, v1, Landroid/graphics/Rect;->left:I

    .line 210
    iget-object v1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSpinnerPadding:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->getPaddingTop()I

    move-result v2

    iget v3, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSelectionTopPadding:I

    if-le v2, v3, :cond_22

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->getPaddingTop()I

    move-result v3

    :cond_22
    iput v3, v1, Landroid/graphics/Rect;->top:I

    .line 212
    iget-object v1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSpinnerPadding:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->getPaddingRight()I

    move-result v2

    iget v3, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSelectionRightPadding:I

    if-le v2, v3, :cond_32

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->getPaddingRight()I

    move-result v3

    :cond_32
    iput v3, v1, Landroid/graphics/Rect;->right:I

    .line 214
    iget-object v1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSpinnerPadding:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->getPaddingBottom()I

    move-result v2

    iget v3, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSelectionBottomPadding:I

    if-le v2, v3, :cond_42

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->getPaddingBottom()I

    move-result v3

    :cond_42
    iput v3, v1, Landroid/graphics/Rect;->bottom:I

    .line 220
    iget-boolean v1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mDataChanged:Z

    if-eqz v1, :cond_4b

    .line 221
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->handleDataChanged()V

    .line 228
    :cond_4b
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->getSelectedItemPosition()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ltz v1, :cond_a3

    .line 229
    iget-object v4, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mAdapter:Landroid/widget/SpinnerAdapter;

    if-eqz v4, :cond_a3

    .line 232
    iget-object v4, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mRecycler:Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;

    invoke-virtual {v4, v1}, Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;->get(I)Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_66

    .line 235
    iget-object v4, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mAdapter:Landroid/widget/SpinnerAdapter;

    const/4 v5, 0x0

    invoke-interface {v4, v1, v5, p0}, Landroid/widget/SpinnerAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    :cond_66
    if-eqz v4, :cond_6d

    .line 240
    iget-object v5, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mRecycler:Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;

    invoke-virtual {v5, v1, v4}, Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;->put(ILandroid/view/View;)V

    :cond_6d
    if-eqz v4, :cond_a3

    .line 244
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-nez v1, :cond_80

    .line 245
    iput-boolean v2, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mBlockLayoutRequests:Z

    .line 246
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 247
    iput-boolean v3, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mBlockLayoutRequests:Z

    .line 249
    :cond_80
    invoke-virtual {p0, v4, p1, p2}, Lcom/chipsea/view/wheel/TosAbsSpinner;->measureChild(Landroid/view/View;II)V

    .line 251
    invoke-virtual {p0, v4}, Lcom/chipsea/view/wheel/TosAbsSpinner;->getChildHeight(Landroid/view/View;)I

    move-result v1

    iget-object v2, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSpinnerPadding:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSpinnerPadding:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, v2

    .line 253
    invoke-virtual {p0, v4}, Lcom/chipsea/view/wheel/TosAbsSpinner;->getChildWidth(Landroid/view/View;)I

    move-result v2

    iget-object v4, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSpinnerPadding:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->left:I

    add-int/2addr v2, v4

    iget-object v4, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSpinnerPadding:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    add-int/2addr v2, v4

    move v3, v1

    move v1, v2

    const/4 v2, 0x0

    goto :goto_a4

    :cond_a3
    const/4 v1, 0x0

    :goto_a4
    if-eqz v2, :cond_ba

    .line 262
    iget-object v2, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSpinnerPadding:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    iget-object v3, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSpinnerPadding:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v3, v2

    if-nez v0, :cond_ba

    .line 264
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSpinnerPadding:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    iget-object v1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSpinnerPadding:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    add-int/2addr v1, v0

    .line 269
    :cond_ba
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->getSuggestedMinimumHeight()I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 270
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->getSuggestedMinimumWidth()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 272
    invoke-static {v0, p2}, Lcom/chipsea/view/wheel/TosAbsSpinner;->resolveSize(II)I

    move-result v0

    .line 273
    invoke-static {v1, p1}, Lcom/chipsea/view/wheel/TosAbsSpinner;->resolveSize(II)I

    move-result v1

    .line 275
    invoke-virtual {p0, v1, v0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->setMeasuredDimension(II)V

    .line 276
    iput p2, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mHeightMeasureSpec:I

    .line 277
    iput p1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mWidthMeasureSpec:I

    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
    .registers 7

    .line 494
    check-cast p1, Lcom/chipsea/view/wheel/TosAbsSpinner$SavedState;

    .line 496
    invoke-virtual {p1}, Lcom/chipsea/view/wheel/TosAbsSpinner$SavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Lcom/chipsea/view/wheel/TosAdapterView;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 498
    iget-wide v0, p1, Lcom/chipsea/view/wheel/TosAbsSpinner$SavedState;->selectedId:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_24

    const/4 v0, 0x1

    .line 499
    iput-boolean v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mDataChanged:Z

    .line 500
    iput-boolean v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mNeedSync:Z

    .line 501
    iget-wide v0, p1, Lcom/chipsea/view/wheel/TosAbsSpinner$SavedState;->selectedId:J

    iput-wide v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSyncRowId:J

    .line 502
    iget p1, p1, Lcom/chipsea/view/wheel/TosAbsSpinner$SavedState;->position:I

    iput p1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSyncPosition:I

    const/4 p1, 0x0

    .line 503
    iput p1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSyncMode:I

    .line 504
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->requestLayout()V

    :cond_24
    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
    .registers 7

    .line 481
    invoke-super {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 482
    new-instance v1, Lcom/chipsea/view/wheel/TosAbsSpinner$SavedState;

    invoke-direct {v1, v0}, Lcom/chipsea/view/wheel/TosAbsSpinner$SavedState;-><init>(Landroid/os/Parcelable;)V

    .line 483
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->getSelectedItemId()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/chipsea/view/wheel/TosAbsSpinner$SavedState;->selectedId:J

    .line 484
    iget-wide v2, v1, Lcom/chipsea/view/wheel/TosAbsSpinner$SavedState;->selectedId:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-ltz v0, :cond_1e

    .line 485
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->getSelectedItemPosition()I

    move-result v0

    iput v0, v1, Lcom/chipsea/view/wheel/TosAbsSpinner$SavedState;->position:I

    goto :goto_21

    :cond_1e
    const/4 v0, -0x1

    .line 487
    iput v0, v1, Lcom/chipsea/view/wheel/TosAbsSpinner$SavedState;->position:I

    :goto_21
    return-object v1
.end method

.method public pointToPosition(II)I
    .registers 7

    .line 414
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mTouchFrame:Landroid/graphics/Rect;

    if-nez v0, :cond_b

    .line 416
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mTouchFrame:Landroid/graphics/Rect;

    .line 420
    :cond_b
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_11
    if-ltz v1, :cond_2d

    .line 422
    invoke-virtual {p0, v1}, Lcom/chipsea/view/wheel/TosAbsSpinner;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 423
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_2a

    .line 424
    invoke-virtual {v2, v0}, Landroid/view/View;->getHitRect(Landroid/graphics/Rect;)V

    .line 425
    invoke-virtual {v0, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 426
    iget p1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mFirstPosition:I

    add-int/2addr p1, v1

    return p1

    :cond_2a
    add-int/lit8 v1, v1, -0x1

    goto :goto_11

    :cond_2d
    const/4 p1, -0x1

    return p1
.end method

.method recycleAllViews()V
    .registers 6

    .line 295
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->getChildCount()I

    move-result v0

    .line 296
    iget-object v1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mRecycler:Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v0, :cond_16

    .line 300
    invoke-virtual {p0, v2}, Lcom/chipsea/view/wheel/TosAbsSpinner;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 301
    iget v4, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mFirstPosition:I

    add-int/2addr v4, v2

    .line 302
    invoke-virtual {v1, v4, v3}, Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;->put(ILandroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_16
    return-void
.end method

.method public requestLayout()V
    .registers 2

    .line 387
    iget-boolean v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mBlockLayoutRequests:Z

    if-nez v0, :cond_7

    .line 388
    invoke-super {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->requestLayout()V

    :cond_7
    return-void
.end method

.method resetList()V
    .registers 4

    const/4 v0, 0x0

    .line 154
    iput-boolean v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mDataChanged:Z

    .line 155
    iput-boolean v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mNeedSync:Z

    .line 157
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->removeAllViewsInLayout()V

    const/4 v0, -0x1

    .line 158
    iput v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mOldSelectedPosition:I

    const-wide/high16 v1, -0x8000000000000000L

    .line 159
    iput-wide v1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mOldSelectedRowId:J

    .line 161
    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->setSelectedPositionInt(I)V

    .line 162
    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->setNextSelectedPositionInt(I)V

    .line 163
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->invalidate()V

    return-void
.end method

.method public bridge synthetic setAdapter(Landroid/widget/Adapter;)V
    .registers 2

    .line 42
    check-cast p1, Landroid/widget/SpinnerAdapter;

    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosAbsSpinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    return-void
.end method

.method public setAdapter(Landroid/widget/SpinnerAdapter;)V
    .registers 4

    .line 112
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mAdapter:Landroid/widget/SpinnerAdapter;

    if-eqz v0, :cond_c

    .line 113
    iget-object v1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mDataSetObserver:Landroid/database/DataSetObserver;

    invoke-interface {v0, v1}, Landroid/widget/SpinnerAdapter;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 114
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->resetList()V

    .line 117
    :cond_c
    iput-object p1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mAdapter:Landroid/widget/SpinnerAdapter;

    const/4 p1, -0x1

    .line 119
    iput p1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mOldSelectedPosition:I

    const-wide/high16 v0, -0x8000000000000000L

    .line 120
    iput-wide v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mOldSelectedRowId:J

    .line 122
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mAdapter:Landroid/widget/SpinnerAdapter;

    if-eqz v0, :cond_47

    .line 123
    iget v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mItemCount:I

    iput v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mOldItemCount:I

    .line 124
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mAdapter:Landroid/widget/SpinnerAdapter;

    invoke-interface {v0}, Landroid/widget/SpinnerAdapter;->getCount()I

    move-result v0

    iput v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mItemCount:I

    .line 125
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->checkFocus()V

    .line 127
    new-instance v0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;

    invoke-direct {v0, p0}, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;-><init>(Lcom/chipsea/view/wheel/TosAdapterView;)V

    iput-object v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mDataSetObserver:Landroid/database/DataSetObserver;

    .line 128
    iget-object v1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mAdapter:Landroid/widget/SpinnerAdapter;

    invoke-interface {v1, v0}, Landroid/widget/SpinnerAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 130
    iget v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mItemCount:I

    if-lez v0, :cond_39

    const/4 p1, 0x0

    .line 132
    :cond_39
    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosAbsSpinner;->setSelectedPositionInt(I)V

    .line 133
    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosAbsSpinner;->setNextSelectedPositionInt(I)V

    .line 135
    iget p1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mItemCount:I

    if-nez p1, :cond_50

    .line 137
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->checkSelectionChanged()V

    goto :goto_50

    .line 141
    :cond_47
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->checkFocus()V

    .line 142
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->resetList()V

    .line 144
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->checkSelectionChanged()V

    .line 147
    :cond_50
    :goto_50
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->requestLayout()V

    return-void
.end method

.method public setSelection(I)V
    .registers 2

    .line 335
    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosAbsSpinner;->setNextSelectedPositionInt(I)V

    .line 336
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->requestLayout()V

    .line 337
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->invalidate()V

    .line 345
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->checkSelectionChanged()V

    return-void
.end method

.method public setSelection(IZ)V
    .registers 5

    const/4 v0, 0x1

    if-eqz p2, :cond_12

    .line 319
    iget p2, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mFirstPosition:I

    if-gt p2, p1, :cond_12

    iget p2, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mFirstPosition:I

    .line 320
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->getChildCount()I

    move-result v1

    add-int/2addr p2, v1

    sub-int/2addr p2, v0

    if-gt p1, p2, :cond_12

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    .line 321
    :goto_13
    invoke-virtual {p0, p1, v0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->setSelectionInt(IZ)V

    .line 329
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->checkSelectionChanged()V

    return-void
.end method

.method setSelectionInt(IZ)V
    .registers 4

    .line 359
    iget v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mOldSelectedPosition:I

    if-eq p1, v0, :cond_14

    const/4 v0, 0x1

    .line 360
    iput-boolean v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mBlockLayoutRequests:Z

    .line 361
    iget v0, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mSelectedPosition:I

    sub-int v0, p1, v0

    .line 362
    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosAbsSpinner;->setNextSelectedPositionInt(I)V

    .line 363
    invoke-virtual {p0, v0, p2}, Lcom/chipsea/view/wheel/TosAbsSpinner;->layout(IZ)V

    const/4 p1, 0x0

    .line 364
    iput-boolean p1, p0, Lcom/chipsea/view/wheel/TosAbsSpinner;->mBlockLayoutRequests:Z

    :cond_14
    return-void
.end method
