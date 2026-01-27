.class public Lcom/chipsea/view/wheel/TosGallery;
.super Lcom/chipsea/view/wheel/TosAbsSpinner;
.source "TosGallery.java"

# interfaces
.implements Landroid/view/GestureDetector$OnGestureListener;
.implements Landroid/view/GestureDetector$OnDoubleTapListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/view/wheel/TosGallery$OnEndFlingListener;,
        Lcom/chipsea/view/wheel/TosGallery$LayoutParams;,
        Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;
    }
.end annotation


# static fields
.field public static final HORIZONTAL:I = 0x1

.field private static final SCROLL_TO_FLING_UNCERTAINTY_TIMEOUT:I = 0xfa

.field private static final TAG:Ljava/lang/String; = "Gallery"

.field public static final VERTICAL:I = 0x2

.field private static final localLOGV:Z = false


# instance fields
.field private mAnimationDuration:I

.field private mContextMenuInfo:Lcom/chipsea/view/wheel/TosAdapterView$AdapterContextMenuInfo;

.field private mDisableSuppressSelectionChangedRunnable:Ljava/lang/Runnable;

.field private mDownTouchPosition:I

.field private mDownTouchView:Landroid/view/View;

.field private mFirstChildOffset:I

.field private mFlingRunnable:Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;

.field private mGestureDetector:Landroid/view/GestureDetector;

.field private mGravity:I

.field private mIsDisableScroll:Z

.field private mIsFirstScroll:Z

.field private mIsScrollCycle:Z

.field private mIsScrollCycleTemp:Z

.field private mIsSlotCenter:Z

.field private mLeftMost:I

.field private mOnEndFlingListener:Lcom/chipsea/view/wheel/TosGallery$OnEndFlingListener;

.field private mOrientation:I

.field private mReceivedInvokeKeyDown:Z

.field private mRightMost:I

.field private mScrollBarBottomMargin:I

.field private mScrollBarSize:I

.field private mScrolling:Z

.field private mSelectedChild:Landroid/view/View;

.field private mShouldCallbackDuringFling:Z

.field private mShouldCallbackOnUnselectedItemClick:Z

.field private mShouldStopFling:Z

.field private mSpacing:I

.field private mSuppressSelectionChanged:Z

.field private mUnselectedAlpha:F

.field private mVelocityRatio:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 175
    invoke-direct {p0, p1, v0}, Lcom/chipsea/view/wheel/TosGallery;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    .line 179
    sget v0, Lcom/leaone/btcontrol/view_library/R$attr;->galleryStyle:I

    invoke-direct {p0, p1, p2, v0}, Lcom/chipsea/view/wheel/TosGallery;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 7

    .line 183
    invoke-direct {p0, p1, p2, p3}, Lcom/chipsea/view/wheel/TosAbsSpinner;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    .line 74
    iput v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpacing:I

    const/16 v1, 0x190

    .line 80
    iput v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mAnimationDuration:I

    .line 117
    new-instance v1, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;

    invoke-direct {v1, p0}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;-><init>(Lcom/chipsea/view/wheel/TosGallery;)V

    iput-object v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFlingRunnable:Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;

    .line 123
    new-instance v1, Lcom/chipsea/view/wheel/TosGallery$1;

    invoke-direct {v1, p0}, Lcom/chipsea/view/wheel/TosGallery$1;-><init>(Lcom/chipsea/view/wheel/TosGallery;)V

    iput-object v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mDisableSuppressSelectionChangedRunnable:Ljava/lang/Runnable;

    const/4 v1, 0x1

    .line 147
    iput-boolean v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mShouldCallbackDuringFling:Z

    .line 152
    iput-boolean v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mShouldCallbackOnUnselectedItemClick:Z

    .line 2665
    iput-boolean v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mIsDisableScroll:Z

    .line 2670
    iput-boolean v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mScrolling:Z

    .line 2675
    iput v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstChildOffset:I

    .line 2680
    iput v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mScrollBarBottomMargin:I

    const/4 v2, 0x5

    .line 2685
    iput v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mScrollBarSize:I

    const/high16 v2, 0x3f800000    # 1.0f

    .line 2690
    iput v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mVelocityRatio:F

    .line 2695
    iput-boolean v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mIsScrollCycle:Z

    .line 2700
    iput-boolean v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mIsScrollCycleTemp:Z

    .line 2706
    iput-boolean v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mIsSlotCenter:Z

    .line 2711
    iput v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mOrientation:I

    const/4 v2, 0x0

    .line 2716
    iput-object v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mOnEndFlingListener:Lcom/chipsea/view/wheel/TosGallery$OnEndFlingListener;

    .line 185
    new-instance v2, Landroid/view/GestureDetector;

    invoke-direct {v2, p1, p0}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mGestureDetector:Landroid/view/GestureDetector;

    .line 186
    invoke-virtual {v2, v1}, Landroid/view/GestureDetector;->setIsLongpressEnabled(Z)V

    .line 188
    sget-object v2, Lcom/leaone/btcontrol/view_library/R$styleable;->Gallery:[I

    invoke-virtual {p1, p2, v2, p3, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 191
    sget p3, Lcom/leaone/btcontrol/view_library/R$styleable;->Gallery_gravity:I

    const/4 v2, -0x1

    invoke-virtual {p2, p3, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p3

    if-ltz p3, :cond_53

    .line 193
    invoke-virtual {p0, p3}, Lcom/chipsea/view/wheel/TosGallery;->setGravity(I)V

    .line 196
    :cond_53
    sget p3, Lcom/leaone/btcontrol/view_library/R$styleable;->Gallery_animationDuration:I

    invoke-virtual {p2, p3, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p3

    if-lez p3, :cond_5e

    .line 199
    invoke-virtual {p0, p3}, Lcom/chipsea/view/wheel/TosGallery;->setAnimationDuration(I)V

    .line 202
    :cond_5e
    sget p3, Lcom/leaone/btcontrol/view_library/R$styleable;->Gallery_spacing:I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p3

    .line 203
    invoke-virtual {p0, p3}, Lcom/chipsea/view/wheel/TosGallery;->setSpacing(I)V

    .line 205
    sget p3, Lcom/leaone/btcontrol/view_library/R$styleable;->Gallery_unselectedAlpha:I

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p3

    .line 207
    invoke-virtual {p0, p3}, Lcom/chipsea/view/wheel/TosGallery;->setUnselectedAlpha(F)V

    .line 209
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 236
    invoke-virtual {p0, v1}, Lcom/chipsea/view/wheel/TosGallery;->setChildrenDrawingOrderEnabled(Z)V

    .line 238
    invoke-virtual {p0, v1}, Lcom/chipsea/view/wheel/TosGallery;->setStaticTransformationsEnabled(Z)V

    .line 241
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    .line 242
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledScrollBarSize()I

    move-result p1

    iput p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mScrollBarSize:I

    .line 244
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->isOrientationVertical()Z

    move-result p1

    if-eqz p1, :cond_8e

    .line 245
    iput v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mGravity:I

    goto :goto_92

    :cond_8e
    const/16 p1, 0x10

    .line 247
    iput p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mGravity:I

    :goto_92
    return-void
.end method

.method static synthetic access$002(Lcom/chipsea/view/wheel/TosGallery;Z)Z
    .registers 2

    .line 58
    iput-boolean p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSuppressSelectionChanged:Z

    return p1
.end method

.method static synthetic access$300(Lcom/chipsea/view/wheel/TosGallery;)Z
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->isOrientationVertical()Z

    move-result p0

    return p0
.end method

.method static synthetic access$402(Lcom/chipsea/view/wheel/TosGallery;Z)Z
    .registers 2

    .line 58
    iput-boolean p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mScrolling:Z

    return p1
.end method

.method static synthetic access$500(Lcom/chipsea/view/wheel/TosGallery;)I
    .registers 1

    .line 58
    iget p0, p0, Lcom/chipsea/view/wheel/TosGallery;->mAnimationDuration:I

    return p0
.end method

.method static synthetic access$600(Lcom/chipsea/view/wheel/TosGallery;)Z
    .registers 1

    .line 58
    iget-boolean p0, p0, Lcom/chipsea/view/wheel/TosGallery;->mShouldStopFling:Z

    return p0
.end method

.method static synthetic access$602(Lcom/chipsea/view/wheel/TosGallery;Z)Z
    .registers 2

    .line 58
    iput-boolean p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mShouldStopFling:Z

    return p1
.end method

.method static synthetic access$702(Lcom/chipsea/view/wheel/TosGallery;I)I
    .registers 2

    .line 58
    iput p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mDownTouchPosition:I

    return p1
.end method

.method private calculateLeft(Landroid/view/View;Z)I
    .registers 6

    if-eqz p2, :cond_7

    .line 1895
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getMeasuredWidth()I

    move-result v0

    goto :goto_b

    :cond_7
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getWidth()I

    move-result v0

    :goto_b
    if-eqz p2, :cond_12

    .line 1896
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    goto :goto_16

    .line 1897
    :cond_12
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    :goto_16
    const/4 p2, 0x0

    .line 1901
    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mGravity:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_30

    const/4 v2, 0x3

    if-eq v1, v2, :cond_2b

    const/4 v2, 0x5

    if-eq v1, v2, :cond_23

    goto :goto_43

    .line 1911
    :cond_23
    iget-object p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpinnerPadding:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->right:I

    sub-int/2addr v0, p2

    sub-int p2, v0, p1

    goto :goto_43

    .line 1903
    :cond_2b
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpinnerPadding:Landroid/graphics/Rect;

    iget p2, p1, Landroid/graphics/Rect;->left:I

    goto :goto_43

    .line 1906
    :cond_30
    iget-object p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpinnerPadding:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->right:I

    sub-int/2addr v0, p2

    iget-object p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpinnerPadding:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->left:I

    sub-int/2addr v0, p2

    sub-int/2addr v0, p1

    .line 1908
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpinnerPadding:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->left:I

    div-int/lit8 v0, v0, 0x2

    add-int p2, p1, v0

    :goto_43
    return p2
.end method

.method private calculateTop(Landroid/view/View;Z)I
    .registers 6

    if-eqz p2, :cond_7

    .line 1871
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getMeasuredHeight()I

    move-result v0

    goto :goto_b

    :cond_7
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getHeight()I

    move-result v0

    :goto_b
    if-eqz p2, :cond_12

    .line 1872
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    goto :goto_16

    .line 1873
    :cond_12
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    :goto_16
    const/4 p2, 0x0

    .line 1877
    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mGravity:I

    const/16 v2, 0x10

    if-eq v1, v2, :cond_33

    const/16 v2, 0x30

    if-eq v1, v2, :cond_2e

    const/16 v2, 0x50

    if-eq v1, v2, :cond_26

    goto :goto_46

    .line 1887
    :cond_26
    iget-object p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpinnerPadding:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v0, p2

    sub-int p2, v0, p1

    goto :goto_46

    .line 1879
    :cond_2e
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpinnerPadding:Landroid/graphics/Rect;

    iget p2, p1, Landroid/graphics/Rect;->top:I

    goto :goto_46

    .line 1882
    :cond_33
    iget-object p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpinnerPadding:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v0, p2

    iget-object p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpinnerPadding:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->top:I

    sub-int/2addr v0, p2

    sub-int/2addr v0, p1

    .line 1884
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpinnerPadding:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->top:I

    div-int/lit8 v0, v0, 0x2

    add-int p2, p1, v0

    :goto_46
    return p2
.end method

.method private detachOffScreenChildren(Z)V
    .registers 12

    .line 806
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v0

    .line 807
    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    const/4 v2, 0x0

    if-eqz p1, :cond_2d

    .line 812
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingLeft()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_f
    if-ge v4, v0, :cond_28

    .line 814
    invoke-virtual {p0, v4}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 815
    invoke-virtual {v6}, Landroid/view/View;->getRight()I

    move-result v7

    if-lt v7, v3, :cond_1c

    goto :goto_28

    :cond_1c
    add-int/lit8 v5, v5, 0x1

    .line 819
    iget-object v7, p0, Lcom/chipsea/view/wheel/TosGallery;->mRecycler:Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;

    add-int v8, v1, v4

    invoke-virtual {v7, v8, v6}, Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;->put(ILandroid/view/View;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    :cond_28
    :goto_28
    if-ne v5, v0, :cond_5f

    add-int/lit8 v5, v5, -0x1

    goto :goto_5f

    .line 830
    :cond_2d
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingRight()I

    move-result v4

    sub-int/2addr v3, v4

    add-int/lit8 v0, v0, -0x1

    move v2, v0

    const/4 v0, 0x0

    const/4 v4, 0x0

    :goto_3b
    if-ltz v2, :cond_57

    .line 832
    invoke-virtual {p0, v2}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 833
    invoke-virtual {v5}, Landroid/view/View;->getLeft()I

    move-result v6

    if-gt v6, v3, :cond_48

    goto :goto_57

    :cond_48
    add-int/lit8 v0, v0, 0x1

    .line 838
    iget-object v4, p0, Lcom/chipsea/view/wheel/TosGallery;->mRecycler:Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;

    add-int v6, v1, v2

    invoke-virtual {v4, v6, v5}, Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;->put(ILandroid/view/View;)V

    add-int/lit8 v4, v2, -0x1

    move v9, v4

    move v4, v2

    move v2, v9

    goto :goto_3b

    :cond_57
    :goto_57
    if-nez v4, :cond_5d

    add-int/lit8 v2, v4, 0x1

    move v5, v0

    goto :goto_5f

    :cond_5d
    move v5, v0

    move v2, v4

    .line 849
    :cond_5f
    :goto_5f
    invoke-virtual {p0, v2, v5}, Lcom/chipsea/view/wheel/TosGallery;->detachViewsFromParent(II)V

    if-eqz p1, :cond_76

    .line 852
    iget p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    add-int/2addr p1, v5

    iput p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    .line 855
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->isScrollCycle()Z

    move-result p1

    if-eqz p1, :cond_76

    .line 856
    iget p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    rem-int/2addr p1, v0

    iput p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    :cond_76
    return-void
.end method

.method private detachOffScreenChildrenVertical(Z)V
    .registers 12

    .line 863
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v0

    .line 864
    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    const/4 v2, 0x0

    if-eqz p1, :cond_2d

    .line 869
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingTop()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_f
    if-ge v4, v0, :cond_28

    .line 871
    invoke-virtual {p0, v4}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 872
    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v7

    if-lt v7, v3, :cond_1c

    goto :goto_28

    :cond_1c
    add-int/lit8 v5, v5, 0x1

    .line 876
    iget-object v7, p0, Lcom/chipsea/view/wheel/TosGallery;->mRecycler:Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;

    add-int v8, v1, v4

    invoke-virtual {v7, v8, v6}, Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;->put(ILandroid/view/View;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    :cond_28
    :goto_28
    if-ne v5, v0, :cond_5f

    add-int/lit8 v5, v5, -0x1

    goto :goto_5f

    .line 886
    :cond_2d
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getHeight()I

    move-result v3

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingBottom()I

    move-result v4

    sub-int/2addr v3, v4

    add-int/lit8 v0, v0, -0x1

    move v2, v0

    const/4 v0, 0x0

    const/4 v4, 0x0

    :goto_3b
    if-ltz v2, :cond_57

    .line 888
    invoke-virtual {p0, v2}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 889
    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    move-result v6

    if-gt v6, v3, :cond_48

    goto :goto_57

    :cond_48
    add-int/lit8 v0, v0, 0x1

    .line 894
    iget-object v4, p0, Lcom/chipsea/view/wheel/TosGallery;->mRecycler:Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;

    add-int v6, v1, v2

    invoke-virtual {v4, v6, v5}, Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;->put(ILandroid/view/View;)V

    add-int/lit8 v4, v2, -0x1

    move v9, v4

    move v4, v2

    move v2, v9

    goto :goto_3b

    :cond_57
    :goto_57
    if-nez v4, :cond_5d

    add-int/lit8 v2, v4, 0x1

    move v5, v0

    goto :goto_5f

    :cond_5d
    move v5, v0

    move v2, v4

    .line 905
    :cond_5f
    :goto_5f
    invoke-virtual {p0, v2, v5}, Lcom/chipsea/view/wheel/TosGallery;->detachViewsFromParent(II)V

    if-eqz p1, :cond_76

    .line 908
    iget p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    add-int/2addr p1, v5

    iput p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    .line 911
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->isScrollCycle()Z

    move-result p1

    if-eqz p1, :cond_76

    .line 912
    iget p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    rem-int/2addr p1, v0

    iput p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    :cond_76
    return-void
.end method

.method private dispatchLongPress(Landroid/view/View;IJ)Z
    .registers 13

    .line 2215
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mOnItemLongClickListener:Lcom/chipsea/view/wheel/TosAdapterView$OnItemLongClickListener;

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    .line 2216
    iget-object v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mOnItemLongClickListener:Lcom/chipsea/view/wheel/TosAdapterView$OnItemLongClickListener;

    iget-object v4, p0, Lcom/chipsea/view/wheel/TosGallery;->mDownTouchView:Landroid/view/View;

    iget v5, p0, Lcom/chipsea/view/wheel/TosGallery;->mDownTouchPosition:I

    move-object v3, p0

    move-wide v6, p3

    invoke-interface/range {v2 .. v7}, Lcom/chipsea/view/wheel/TosAdapterView$OnItemLongClickListener;->onItemLongClick(Lcom/chipsea/view/wheel/TosAdapterView;Landroid/view/View;IJ)Z

    move-result v0

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    if-nez v0, :cond_20

    .line 2221
    new-instance v0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterContextMenuInfo;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/chipsea/view/wheel/TosAdapterView$AdapterContextMenuInfo;-><init>(Landroid/view/View;IJ)V

    iput-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mContextMenuInfo:Lcom/chipsea/view/wheel/TosAdapterView$AdapterContextMenuInfo;

    .line 2222
    invoke-super {p0, p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->showContextMenuForChild(Landroid/view/View;)Z

    move-result v0

    :cond_20
    if-eqz v0, :cond_25

    .line 2226
    invoke-virtual {p0, v1}, Lcom/chipsea/view/wheel/TosGallery;->performHapticFeedback(I)Z

    :cond_25
    return v0
.end method

.method private dispatchPress(Landroid/view/View;)V
    .registers 3

    const/4 v0, 0x1

    if-eqz p1, :cond_6

    .line 2150
    invoke-virtual {p1, v0}, Landroid/view/View;->setPressed(Z)V

    .line 2153
    :cond_6
    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/TosGallery;->setPressed(Z)V

    return-void
.end method

.method private fillToGalleryBottom()V
    .registers 8

    .line 1621
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->isScrollCycle()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1622
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->fillToGalleryBottomCycle()V

    return-void

    .line 1627
    :cond_a
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpacing:I

    .line 1630
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getBottom()I

    move-result v1

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getTop()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    .line 1632
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v2

    .line 1633
    iget v3, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    add-int/lit8 v4, v2, -0x1

    .line 1636
    invoke-virtual {p0, v4}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    const/4 v5, 0x1

    if-eqz v4, :cond_32

    .line 1641
    iget v6, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    add-int/2addr v6, v2

    .line 1642
    invoke-virtual {v4}, Landroid/view/View;->getBottom()I

    move-result v2

    add-int/2addr v2, v0

    goto :goto_3e

    .line 1644
    :cond_32
    iget v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    add-int/lit8 v6, v2, -0x1

    iput v6, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    .line 1645
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingTop()I

    move-result v2

    .line 1646
    iput-boolean v5, p0, Lcom/chipsea/view/wheel/TosGallery;->mShouldStopFling:Z

    :goto_3e
    if-ge v2, v1, :cond_52

    if-ge v6, v3, :cond_52

    .line 1651
    iget v4, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    sub-int v4, v6, v4

    invoke-direct {p0, v6, v4, v2, v5}, Lcom/chipsea/view/wheel/TosGallery;->makeAndAddViewVertical(IIIZ)Landroid/view/View;

    move-result-object v2

    .line 1655
    invoke-virtual {v2}, Landroid/view/View;->getBottom()I

    move-result v2

    add-int/2addr v2, v0

    add-int/lit8 v6, v6, 0x1

    goto :goto_3e

    :cond_52
    return-void
.end method

.method private fillToGalleryBottomCycle()V
    .registers 8

    .line 3287
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpacing:I

    .line 3290
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getBottom()I

    move-result v1

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getTop()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    .line 3292
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v2

    .line 3293
    iget v3, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    add-int/lit8 v4, v2, -0x1

    .line 3296
    invoke-virtual {p0, v4}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 3300
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "  fillToGalleryRightCycle mFirstPosition = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/chipsea/view/wheel/TosGallery;->Log(Ljava/lang/String;)V

    const/4 v5, 0x1

    if-eqz v4, :cond_40

    .line 3303
    iget v6, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    add-int/2addr v6, v2

    .line 3304
    invoke-virtual {v4}, Landroid/view/View;->getBottom()I

    move-result v2

    add-int/2addr v2, v0

    goto :goto_4c

    .line 3306
    :cond_40
    iget v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    add-int/lit8 v6, v2, -0x1

    iput v6, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    .line 3307
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingTop()I

    move-result v2

    .line 3308
    iput-boolean v5, p0, Lcom/chipsea/view/wheel/TosGallery;->mShouldStopFling:Z

    :goto_4c
    if-ge v2, v1, :cond_60

    if-ge v6, v3, :cond_60

    .line 3313
    iget v4, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    sub-int v4, v6, v4

    invoke-direct {p0, v6, v4, v2, v5}, Lcom/chipsea/view/wheel/TosGallery;->makeAndAddViewVertical(IIIZ)Landroid/view/View;

    move-result-object v2

    .line 3317
    invoke-virtual {v2}, Landroid/view/View;->getBottom()I

    move-result v2

    add-int/2addr v2, v0

    add-int/lit8 v6, v6, 0x1

    goto :goto_4c

    .line 3322
    :cond_60
    rem-int/2addr v6, v3

    :goto_61
    if-gt v2, v1, :cond_7a

    .line 3323
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v3

    iget v4, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    if-ge v3, v4, :cond_7a

    .line 3324
    iget v3, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    sub-int v3, v6, v3

    invoke-direct {p0, v6, v3, v2, v5}, Lcom/chipsea/view/wheel/TosGallery;->makeAndAddViewVertical(IIIZ)Landroid/view/View;

    move-result-object v2

    .line 3328
    invoke-virtual {v2}, Landroid/view/View;->getBottom()I

    move-result v2

    add-int/2addr v2, v0

    add-int/2addr v6, v5

    goto :goto_61

    :cond_7a
    return-void
.end method

.method private fillToGalleryLeft()V
    .registers 7

    .line 1497
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->isScrollCycle()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1498
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->fillToGalleryLeftCycle()V

    return-void

    .line 1503
    :cond_a
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpacing:I

    .line 1504
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingLeft()I

    move-result v1

    const/4 v2, 0x0

    .line 1507
    invoke-virtual {p0, v2}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    const/4 v4, 0x1

    if-eqz v3, :cond_21

    .line 1512
    iget v5, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    sub-int/2addr v5, v4

    .line 1513
    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v3

    sub-int/2addr v3, v0

    goto :goto_32

    .line 1518
    :cond_21
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getRight()I

    move-result v3

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getLeft()I

    move-result v5

    sub-int/2addr v3, v5

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingRight()I

    move-result v5

    sub-int/2addr v3, v5

    .line 1519
    iput-boolean v4, p0, Lcom/chipsea/view/wheel/TosGallery;->mShouldStopFling:Z

    const/4 v5, 0x0

    :goto_32
    if-le v3, v1, :cond_48

    if-ltz v5, :cond_48

    .line 1523
    iget v4, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    sub-int v4, v5, v4

    invoke-direct {p0, v5, v4, v3, v2}, Lcom/chipsea/view/wheel/TosGallery;->makeAndAddView(IIIZ)Landroid/view/View;

    move-result-object v3

    .line 1527
    iput v5, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    .line 1530
    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v3

    sub-int/2addr v3, v0

    add-int/lit8 v5, v5, -0x1

    goto :goto_32

    :cond_48
    return-void
.end method

.method private fillToGalleryLeftCycle()V
    .registers 8

    .line 3143
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpacing:I

    .line 3144
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingLeft()I

    move-result v1

    const/4 v2, 0x0

    .line 3147
    invoke-virtual {p0, v2}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    const/4 v4, 0x1

    if-eqz v3, :cond_17

    .line 3152
    iget v5, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    sub-int/2addr v5, v4

    .line 3153
    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v3

    sub-int/2addr v3, v0

    goto :goto_28

    .line 3158
    :cond_17
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getRight()I

    move-result v3

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getLeft()I

    move-result v5

    sub-int/2addr v3, v5

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingRight()I

    move-result v5

    sub-int/2addr v3, v5

    .line 3159
    iput-boolean v4, p0, Lcom/chipsea/view/wheel/TosGallery;->mShouldStopFling:Z

    const/4 v5, 0x0

    :goto_28
    if-le v3, v1, :cond_3e

    if-ltz v5, :cond_3e

    .line 3163
    iget v6, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    sub-int v6, v5, v6

    invoke-direct {p0, v5, v6, v3, v2}, Lcom/chipsea/view/wheel/TosGallery;->makeAndAddView(IIIZ)Landroid/view/View;

    move-result-object v3

    .line 3167
    iput v5, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    .line 3170
    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v3

    sub-int/2addr v3, v0

    add-int/lit8 v5, v5, -0x1

    goto :goto_28

    .line 3175
    :cond_3e
    iget v5, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    sub-int/2addr v5, v4

    :goto_41
    if-le v3, v1, :cond_5d

    .line 3176
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v4

    iget v6, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    if-ge v4, v6, :cond_5d

    .line 3177
    iget v4, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    sub-int v4, v5, v4

    invoke-direct {p0, v5, v4, v3, v2}, Lcom/chipsea/view/wheel/TosGallery;->makeAndAddView(IIIZ)Landroid/view/View;

    move-result-object v3

    .line 3181
    iput v5, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    .line 3184
    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v3

    sub-int/2addr v3, v0

    add-int/lit8 v5, v5, -0x1

    goto :goto_41

    :cond_5d
    return-void
.end method

.method private fillToGalleryRight()V
    .registers 8

    .line 1579
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->isScrollCycle()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1580
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->fillToGalleryRightCycle()V

    return-void

    .line 1585
    :cond_a
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpacing:I

    .line 1588
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getRight()I

    move-result v1

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getLeft()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    .line 1590
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v2

    .line 1591
    iget v3, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    add-int/lit8 v4, v2, -0x1

    .line 1594
    invoke-virtual {p0, v4}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    const/4 v5, 0x1

    if-eqz v4, :cond_32

    .line 1599
    iget v6, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    add-int/2addr v6, v2

    .line 1600
    invoke-virtual {v4}, Landroid/view/View;->getRight()I

    move-result v2

    add-int/2addr v2, v0

    goto :goto_3e

    .line 1602
    :cond_32
    iget v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    add-int/lit8 v6, v2, -0x1

    iput v6, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    .line 1603
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingLeft()I

    move-result v2

    .line 1604
    iput-boolean v5, p0, Lcom/chipsea/view/wheel/TosGallery;->mShouldStopFling:Z

    :goto_3e
    if-ge v2, v1, :cond_52

    if-ge v6, v3, :cond_52

    .line 1609
    iget v4, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    sub-int v4, v6, v4

    invoke-direct {p0, v6, v4, v2, v5}, Lcom/chipsea/view/wheel/TosGallery;->makeAndAddView(IIIZ)Landroid/view/View;

    move-result-object v2

    .line 1613
    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result v2

    add-int/2addr v2, v0

    add-int/lit8 v6, v6, 0x1

    goto :goto_3e

    :cond_52
    return-void
.end method

.method private fillToGalleryRightCycle()V
    .registers 8

    .line 3239
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpacing:I

    .line 3242
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getRight()I

    move-result v1

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getLeft()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    .line 3244
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v2

    .line 3245
    iget v3, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    add-int/lit8 v4, v2, -0x1

    .line 3248
    invoke-virtual {p0, v4}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 3252
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "  fillToGalleryRightCycle mFirstPosition = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/chipsea/view/wheel/TosGallery;->Log(Ljava/lang/String;)V

    const/4 v5, 0x1

    if-eqz v4, :cond_40

    .line 3255
    iget v6, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    add-int/2addr v6, v2

    .line 3256
    invoke-virtual {v4}, Landroid/view/View;->getRight()I

    move-result v2

    add-int/2addr v2, v0

    goto :goto_4c

    .line 3258
    :cond_40
    iget v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    add-int/lit8 v6, v2, -0x1

    iput v6, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    .line 3259
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingLeft()I

    move-result v2

    .line 3260
    iput-boolean v5, p0, Lcom/chipsea/view/wheel/TosGallery;->mShouldStopFling:Z

    :goto_4c
    if-ge v2, v1, :cond_60

    if-ge v6, v3, :cond_60

    .line 3265
    iget v4, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    sub-int v4, v6, v4

    invoke-direct {p0, v6, v4, v2, v5}, Lcom/chipsea/view/wheel/TosGallery;->makeAndAddView(IIIZ)Landroid/view/View;

    move-result-object v2

    .line 3269
    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result v2

    add-int/2addr v2, v0

    add-int/lit8 v6, v6, 0x1

    goto :goto_4c

    .line 3274
    :cond_60
    rem-int/2addr v6, v3

    :goto_61
    if-gt v2, v1, :cond_7a

    .line 3275
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v3

    iget v4, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    if-ge v3, v4, :cond_7a

    .line 3276
    iget v3, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    sub-int v3, v6, v3

    invoke-direct {p0, v6, v3, v2, v5}, Lcom/chipsea/view/wheel/TosGallery;->makeAndAddView(IIIZ)Landroid/view/View;

    move-result-object v2

    .line 3280
    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result v2

    add-int/2addr v2, v0

    add-int/2addr v6, v5

    goto :goto_61

    :cond_7a
    return-void
.end method

.method private fillToGalleryTop()V
    .registers 7

    .line 1538
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->isScrollCycle()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1539
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->fillToGalleryTopCycle()V

    return-void

    .line 1544
    :cond_a
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpacing:I

    .line 1545
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingTop()I

    move-result v1

    const/4 v2, 0x0

    .line 1548
    invoke-virtual {p0, v2}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    const/4 v4, 0x1

    if-eqz v3, :cond_21

    .line 1553
    iget v5, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    sub-int/2addr v5, v4

    .line 1554
    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    sub-int/2addr v3, v0

    goto :goto_32

    .line 1559
    :cond_21
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getBottom()I

    move-result v3

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getTop()I

    move-result v5

    sub-int/2addr v3, v5

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingBottom()I

    move-result v5

    sub-int/2addr v3, v5

    .line 1560
    iput-boolean v4, p0, Lcom/chipsea/view/wheel/TosGallery;->mShouldStopFling:Z

    const/4 v5, 0x0

    :goto_32
    if-le v3, v1, :cond_48

    if-ltz v5, :cond_48

    .line 1564
    iget v4, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    sub-int v4, v5, v4

    invoke-direct {p0, v5, v4, v3, v2}, Lcom/chipsea/view/wheel/TosGallery;->makeAndAddViewVertical(IIIZ)Landroid/view/View;

    move-result-object v3

    .line 1568
    iput v5, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    .line 1571
    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    sub-int/2addr v3, v0

    add-int/lit8 v5, v5, -0x1

    goto :goto_32

    :cond_48
    return-void
.end method

.method private fillToGalleryTopCycle()V
    .registers 8

    .line 3191
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpacing:I

    .line 3192
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingTop()I

    move-result v1

    const/4 v2, 0x0

    .line 3195
    invoke-virtual {p0, v2}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    const/4 v4, 0x1

    if-eqz v3, :cond_17

    .line 3200
    iget v5, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    sub-int/2addr v5, v4

    .line 3201
    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    sub-int/2addr v3, v0

    goto :goto_28

    .line 3206
    :cond_17
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getBottom()I

    move-result v3

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getTop()I

    move-result v5

    sub-int/2addr v3, v5

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingBottom()I

    move-result v5

    sub-int/2addr v3, v5

    .line 3207
    iput-boolean v4, p0, Lcom/chipsea/view/wheel/TosGallery;->mShouldStopFling:Z

    const/4 v5, 0x0

    :goto_28
    if-le v3, v1, :cond_3e

    if-ltz v5, :cond_3e

    .line 3211
    iget v6, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    sub-int v6, v5, v6

    invoke-direct {p0, v5, v6, v3, v2}, Lcom/chipsea/view/wheel/TosGallery;->makeAndAddViewVertical(IIIZ)Landroid/view/View;

    move-result-object v3

    .line 3215
    iput v5, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    .line 3218
    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    sub-int/2addr v3, v0

    add-int/lit8 v5, v5, -0x1

    goto :goto_28

    .line 3223
    :cond_3e
    iget v5, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    sub-int/2addr v5, v4

    :goto_41
    if-le v3, v1, :cond_5d

    .line 3224
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v4

    iget v6, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    if-ge v4, v6, :cond_5d

    .line 3225
    iget v4, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    sub-int v4, v5, v4

    invoke-direct {p0, v5, v4, v3, v2}, Lcom/chipsea/view/wheel/TosGallery;->makeAndAddViewVertical(IIIZ)Landroid/view/View;

    move-result-object v3

    .line 3229
    iput v5, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    .line 3232
    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    sub-int/2addr v3, v0

    add-int/lit8 v5, v5, -0x1

    goto :goto_41

    :cond_5d
    return-void
.end method

.method private getCenterOfView(Landroid/view/View;)I
    .registers 3

    .line 791
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->isOrientationVertical()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 792
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    :goto_10
    add-int/2addr v0, p1

    return v0

    .line 795
    :cond_12
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    goto :goto_10
.end method

.method private getStopFlingPosition()F
    .registers 3

    .line 771
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->isOrientationVertical()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 772
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingTop()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    .line 773
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->onStopFlingPosRatio()F

    move-result v1

    mul-float v0, v0, v1

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingTop()I

    move-result v1

    :goto_1f
    int-to-float v1, v1

    add-float/2addr v0, v1

    return v0

    .line 776
    :cond_22
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    .line 777
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->onStopFlingPosRatio()F

    move-result v1

    mul-float v0, v0, v1

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingLeft()I

    move-result v1

    goto :goto_1f
.end method

.method private isOrientationVertical()Z
    .registers 3

    .line 2791
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mOrientation:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method private makeAndAddView(IIIZ)Landroid/view/View;
    .registers 8

    .line 1684
    iget-boolean v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mDataChanged:Z

    if-nez v0, :cond_29

    .line 1685
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mRecycler:Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;

    invoke-virtual {v0, p1}, Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;->get(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_29

    .line 1689
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result p1

    .line 1692
    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mRightMost:I

    .line 1693
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    add-int/2addr v2, p1

    .line 1692
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mRightMost:I

    .line 1694
    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mLeftMost:I

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mLeftMost:I

    .line 1697
    invoke-direct {p0, v0, p2, p3, p4}, Lcom/chipsea/view/wheel/TosGallery;->setUpChild(Landroid/view/View;IIZ)V

    return-object v0

    .line 1704
    :cond_29
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mAdapter:Landroid/widget/SpinnerAdapter;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1, p0}, Landroid/widget/SpinnerAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 1707
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/chipsea/view/wheel/TosGallery;->setUpChild(Landroid/view/View;IIZ)V

    return-object p1
.end method

.method private makeAndAddViewVertical(IIIZ)Landroid/view/View;
    .registers 8

    .line 1717
    iget-boolean v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mDataChanged:Z

    if-nez v0, :cond_29

    .line 1718
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mRecycler:Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;

    invoke-virtual {v0, p1}, Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;->get(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_29

    .line 1722
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result p1

    .line 1725
    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mRightMost:I

    .line 1726
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    add-int/2addr v2, p1

    .line 1725
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mRightMost:I

    .line 1727
    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mLeftMost:I

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mLeftMost:I

    .line 1730
    invoke-direct {p0, v0, p2, p3, p4}, Lcom/chipsea/view/wheel/TosGallery;->setUpChildVertical(Landroid/view/View;IIZ)V

    return-object v0

    .line 1737
    :cond_29
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mAdapter:Landroid/widget/SpinnerAdapter;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1, p0}, Landroid/widget/SpinnerAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 1740
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/chipsea/view/wheel/TosGallery;->setUpChildVertical(Landroid/view/View;IIZ)V

    return-object p1
.end method

.method private offsetChildrenLeftAndRight(I)V
    .registers 4

    .line 737
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_6
    if-ltz v0, :cond_12

    .line 738
    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/view/View;->offsetLeftAndRight(I)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    :cond_12
    return-void
.end method

.method private offsetChildrenTopAndBottom(I)V
    .registers 4

    .line 743
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_6
    if-ltz v0, :cond_12

    .line 744
    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/view/View;->offsetTopAndBottom(I)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    :cond_12
    return-void
.end method

.method private onFinishedMovement()V
    .registers 2

    .line 1129
    iget-boolean v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSuppressSelectionChanged:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    .line 1130
    iput-boolean v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSuppressSelectionChanged:Z

    .line 1133
    invoke-super {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->selectionChanged()V

    .line 1135
    :cond_a
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->invalidate()V

    return-void
.end method

.method private performItemSelect(I)Z
    .registers 3

    .line 2732
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    if-eq p1, v0, :cond_f

    .line 2733
    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->setSelectedPositionInt(I)V

    .line 2734
    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->setNextSelectedPositionInt(I)V

    .line 2735
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->checkSelectionChanged()V

    const/4 p1, 0x1

    return p1

    :cond_f
    const/4 p1, 0x0

    return p1
.end method

.method private scrollIntoSlotsVertical()V
    .registers 6

    .line 1031
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->isSlotInCenter()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 1032
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedChild:Landroid/view/View;

    if-nez v0, :cond_11

    goto :goto_25

    .line 1035
    :cond_11
    invoke-direct {p0, v0}, Lcom/chipsea/view/wheel/TosGallery;->getCenterOfView(Landroid/view/View;)I

    move-result v0

    .line 1036
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getCenterOfGallery()I

    move-result v1

    sub-int/2addr v1, v0

    if-eqz v1, :cond_22

    .line 1040
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mFlingRunnable:Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;

    invoke-virtual {v0, v1}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->startUsingDistance(I)V

    goto :goto_25

    .line 1042
    :cond_22
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->onFinishedMovement()V

    :cond_25
    :goto_25
    return-void

    .line 1058
    :cond_26
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v0

    if-nez v0, :cond_2d

    return-void

    .line 1064
    :cond_2d
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    const/4 v1, 0x0

    if-nez v0, :cond_8a

    .line 1071
    invoke-virtual {p0, v1}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 1076
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v2

    if-ltz v2, :cond_46

    .line 1077
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingTop()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    goto/16 :goto_bb

    .line 1094
    :cond_46
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {p0, v2}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1096
    invoke-virtual {v2}, Landroid/view/View;->getBottom()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    sub-int/2addr v3, v0

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getBottom()I

    move-result v0

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingBottom()I

    move-result v4

    sub-int/2addr v0, v4

    if-ge v3, v0, :cond_6d

    .line 1097
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingLeft()I

    move-result v0

    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstChildOffset:I

    :goto_6a
    sub-int/2addr v0, v1

    move v1, v0

    goto :goto_bc

    .line 1098
    :cond_6d
    invoke-virtual {v2}, Landroid/view/View;->getBottom()I

    move-result v0

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getBottom()I

    move-result v3

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingBottom()I

    move-result v4

    sub-int/2addr v3, v4

    if-ge v0, v3, :cond_bc

    .line 1099
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    .line 1100
    invoke-virtual {v2}, Landroid/view/View;->getBottom()I

    move-result v1

    goto :goto_6a

    .line 1105
    :cond_8a
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v2

    add-int/2addr v0, v2

    iget v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    if-ne v0, v2, :cond_bc

    .line 1106
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 1110
    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v2

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getBottom()I

    move-result v3

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingBottom()I

    move-result v4

    sub-int/2addr v3, v4

    if-ge v2, v3, :cond_bc

    .line 1111
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    .line 1112
    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v0

    :goto_bb
    sub-int/2addr v1, v0

    :cond_bc
    :goto_bc
    if-eqz v1, :cond_c4

    .line 1118
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mFlingRunnable:Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;

    invoke-virtual {v0, v1}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->startUsingDistance(I)V

    goto :goto_c7

    .line 1120
    :cond_c4
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->onFinishedMovement()V

    :goto_c7
    return-void
.end method

.method private scrollToChild(I)Z
    .registers 3

    .line 2321
    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_16

    .line 2324
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getCenterOfGallery()I

    move-result v0

    invoke-direct {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->getCenterOfView(Landroid/view/View;)I

    move-result p1

    sub-int/2addr v0, p1

    .line 2325
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFlingRunnable:Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;

    invoke-virtual {p1, v0}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->startUsingDistance(I)V

    const/4 p1, 0x1

    return p1

    :cond_16
    const/4 p1, 0x0

    return p1
.end method

.method private setSelectionToCenterChild()V
    .registers 7

    .line 1151
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedChild:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    .line 1155
    :cond_5
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getCenterOfGallery()I

    move-result v1

    .line 1158
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v2

    if-gt v2, v1, :cond_16

    .line 1159
    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    if-lt v0, v1, :cond_16

    return-void

    :cond_16
    const v0, 0x7fffffff

    const/4 v2, 0x0

    .line 1166
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    :goto_20
    if-ltz v3, :cond_51

    .line 1168
    invoke-virtual {p0, v3}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 1170
    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v5

    if-gt v5, v1, :cond_34

    .line 1171
    invoke-virtual {v4}, Landroid/view/View;->getRight()I

    move-result v5

    if-lt v5, v1, :cond_34

    move v2, v3

    goto :goto_51

    .line 1178
    :cond_34
    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v5

    sub-int/2addr v5, v1

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    .line 1179
    invoke-virtual {v4}, Landroid/view/View;->getRight()I

    move-result v4

    sub-int/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    .line 1177
    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-ge v4, v0, :cond_4e

    move v2, v3

    move v0, v4

    :cond_4e
    add-int/lit8 v3, v3, -0x1

    goto :goto_20

    .line 1186
    :cond_51
    :goto_51
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    add-int/2addr v0, v2

    .line 1189
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->isScrollCycle()Z

    move-result v1

    if-eqz v1, :cond_5d

    .line 1190
    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    rem-int/2addr v0, v1

    .line 1194
    :cond_5d
    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    if-eq v0, v1, :cond_6a

    .line 1195
    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/TosGallery;->setSelectedPositionInt(I)V

    .line 1196
    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/TosGallery;->setNextSelectedPositionInt(I)V

    .line 1197
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->checkSelectionChanged()V

    :cond_6a
    return-void
.end method

.method private setSelectionToCenterChildVertical()V
    .registers 7

    .line 1207
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedChild:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    .line 1211
    :cond_5
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getCenterOfGallery()I

    move-result v1

    if-eqz v0, :cond_18

    .line 1215
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v2

    if-gt v2, v1, :cond_18

    .line 1216
    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v0

    if-lt v0, v1, :cond_18

    return-void

    :cond_18
    const v0, 0x7fffffff

    const/4 v2, 0x0

    .line 1224
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    :goto_22
    if-ltz v3, :cond_53

    .line 1226
    invoke-virtual {p0, v3}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 1228
    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v5

    if-gt v5, v1, :cond_36

    .line 1229
    invoke-virtual {v4}, Landroid/view/View;->getBottom()I

    move-result v5

    if-lt v5, v1, :cond_36

    move v2, v3

    goto :goto_53

    .line 1236
    :cond_36
    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v5

    sub-int/2addr v5, v1

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    .line 1237
    invoke-virtual {v4}, Landroid/view/View;->getBottom()I

    move-result v4

    sub-int/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    .line 1235
    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-ge v4, v0, :cond_50

    move v2, v3

    move v0, v4

    :cond_50
    add-int/lit8 v3, v3, -0x1

    goto :goto_22

    .line 1244
    :cond_53
    :goto_53
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    add-int/2addr v0, v2

    .line 1247
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->isScrollCycle()Z

    move-result v1

    if-eqz v1, :cond_5f

    .line 1248
    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    rem-int/2addr v0, v1

    .line 1252
    :cond_5f
    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    if-eq v0, v1, :cond_6c

    .line 1253
    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/TosGallery;->setSelectedPositionInt(I)V

    .line 1254
    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/TosGallery;->setNextSelectedPositionInt(I)V

    .line 1255
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->checkSelectionChanged()V

    :cond_6c
    return-void
.end method

.method private setUpChild(Landroid/view/View;IIZ)V
    .registers 10

    .line 1766
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/wheel/TosGallery$LayoutParams;

    if-nez v0, :cond_e

    .line 1768
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/wheel/TosGallery$LayoutParams;

    :cond_e
    const/4 v1, 0x0

    if-eqz p4, :cond_13

    const/4 v2, -0x1

    goto :goto_14

    :cond_13
    const/4 v2, 0x0

    .line 1771
    :goto_14
    invoke-virtual {p0, p1, v2, v0}, Lcom/chipsea/view/wheel/TosGallery;->addViewInLayout(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)Z

    const/4 v2, 0x1

    if-nez p2, :cond_1b

    const/4 v1, 0x1

    .line 1773
    :cond_1b
    invoke-virtual {p1, v1}, Landroid/view/View;->setSelected(Z)V

    .line 1776
    iget p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mHeightMeasureSpec:I

    iget-object v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpinnerPadding:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    iget-object v3, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpinnerPadding:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, v3

    iget v3, v0, Lcom/chipsea/view/wheel/TosGallery$LayoutParams;->height:I

    invoke-static {p2, v1, v3}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result p2

    .line 1778
    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mWidthMeasureSpec:I

    iget-object v3, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpinnerPadding:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    iget-object v4, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpinnerPadding:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    add-int/2addr v3, v4

    iget v0, v0, Lcom/chipsea/view/wheel/TosGallery$LayoutParams;->width:I

    invoke-static {v1, v3, v0}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result v0

    .line 1782
    invoke-virtual {p1, v0, p2}, Landroid/view/View;->measure(II)V

    .line 1788
    invoke-direct {p0, p1, v2}, Lcom/chipsea/view/wheel/TosGallery;->calculateTop(Landroid/view/View;Z)I

    move-result p2

    .line 1789
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    add-int/2addr v0, p2

    .line 1791
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    if-eqz p4, :cond_54

    add-int/2addr v1, p3

    goto :goto_58

    :cond_54
    sub-int p4, p3, v1

    move v1, p3

    move p3, p4

    .line 1800
    :goto_58
    invoke-virtual {p1, p3, p2, v1, v0}, Landroid/view/View;->layout(IIII)V

    return-void
.end method

.method private setUpChildVertical(Landroid/view/View;IIZ)V
    .registers 10

    .line 1825
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/wheel/TosGallery$LayoutParams;

    if-nez v0, :cond_e

    .line 1827
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/wheel/TosGallery$LayoutParams;

    :cond_e
    const/4 v1, 0x0

    if-eqz p4, :cond_13

    const/4 v2, -0x1

    goto :goto_14

    :cond_13
    const/4 v2, 0x0

    .line 1830
    :goto_14
    invoke-virtual {p0, p1, v2, v0}, Lcom/chipsea/view/wheel/TosGallery;->addViewInLayout(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)Z

    const/4 v2, 0x1

    if-nez p2, :cond_1b

    const/4 v1, 0x1

    .line 1832
    :cond_1b
    invoke-virtual {p1, v1}, Landroid/view/View;->setSelected(Z)V

    .line 1835
    iget p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mHeightMeasureSpec:I

    iget-object v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpinnerPadding:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    iget-object v3, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpinnerPadding:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, v3

    iget v3, v0, Lcom/chipsea/view/wheel/TosGallery$LayoutParams;->height:I

    invoke-static {p2, v1, v3}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result p2

    .line 1837
    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mWidthMeasureSpec:I

    iget-object v3, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpinnerPadding:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    iget-object v4, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpinnerPadding:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    add-int/2addr v3, v4

    iget v0, v0, Lcom/chipsea/view/wheel/TosGallery$LayoutParams;->width:I

    invoke-static {v1, v3, v0}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result v0

    .line 1841
    invoke-virtual {p1, v0, p2}, Landroid/view/View;->measure(II)V

    .line 1847
    invoke-direct {p0, p1, v2}, Lcom/chipsea/view/wheel/TosGallery;->calculateLeft(Landroid/view/View;Z)I

    move-result p2

    .line 1848
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    add-int/2addr v0, p2

    .line 1850
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    if-eqz p4, :cond_54

    add-int/2addr v1, p3

    goto :goto_58

    :cond_54
    sub-int p4, p3, v1

    move v1, p3

    move p3, p4

    .line 1859
    :goto_58
    invoke-virtual {p1, p2, p3, v0, v1}, Landroid/view/View;->layout(IIII)V

    return-void
.end method

.method private updateSelectedItemMetadata()V
    .registers 5

    .line 2342
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedChild:Landroid/view/View;

    .line 2344
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " updateSelectedItemMetadata   mSelectedPosition =  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "   mFirstPosition = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/chipsea/view/wheel/TosGallery;->Log(Ljava/lang/String;)V

    .line 2347
    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    iget v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    sub-int/2addr v1, v2

    .line 2348
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->isScrollCycle()Z

    move-result v2

    if-eqz v2, :cond_3f

    .line 2349
    iget v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    iget v3, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    if-le v2, v3, :cond_3f

    .line 2350
    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    iget v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    add-int/2addr v1, v2

    .line 2354
    :cond_3f
    invoke-virtual {p0, v1}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedChild:Landroid/view/View;

    if-nez v1, :cond_48

    return-void

    :cond_48
    const/4 v2, 0x1

    .line 2359
    invoke-virtual {v1, v2}, Landroid/view/View;->setSelected(Z)V

    .line 2360
    invoke-virtual {v1, v2}, Landroid/view/View;->setFocusable(Z)V

    .line 2362
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->hasFocus()Z

    move-result v2

    if-eqz v2, :cond_58

    .line 2363
    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    :cond_58
    if-eqz v0, :cond_61

    const/4 v1, 0x0

    .line 2371
    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 2375
    invoke-virtual {v0, v1}, Landroid/view/View;->setFocusable(Z)V

    :cond_61
    return-void
.end method


# virtual methods
.method protected Log(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method protected checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    .registers 2

    .line 461
    instance-of p1, p1, Lcom/chipsea/view/wheel/TosGallery$LayoutParams;

    return p1
.end method

.method protected computeHorizontalScrollExtent()I
    .registers 8

    .line 384
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_51

    mul-int/lit8 v2, v0, 0x64

    .line 388
    invoke-virtual {p0, v1}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 389
    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v4

    .line 390
    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    const/4 v5, 0x1

    if-lez v3, :cond_27

    .line 392
    iget v6, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    if-nez v6, :cond_1e

    const/4 v6, 0x1

    goto :goto_1f

    :cond_1e
    const/4 v6, 0x0

    :goto_1f
    if-eqz v6, :cond_23

    if-gtz v4, :cond_27

    :cond_23
    mul-int/lit8 v4, v4, 0x64

    .line 397
    div-int/2addr v4, v3

    add-int/2addr v2, v4

    :cond_27
    add-int/lit8 v3, v0, -0x1

    .line 401
    invoke-virtual {p0, v3}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 402
    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v4

    .line 403
    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    if-lez v3, :cond_50

    .line 405
    iget v6, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    add-int/2addr v6, v0

    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    if-ne v6, v0, :cond_3f

    const/4 v1, 0x1

    :cond_3f
    if-eqz v1, :cond_47

    .line 407
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getWidth()I

    move-result v0

    if-lt v4, v0, :cond_50

    .line 408
    :cond_47
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getWidth()I

    move-result v0

    sub-int/2addr v4, v0

    mul-int/lit8 v4, v4, 0x64

    div-int/2addr v4, v3

    sub-int/2addr v2, v4

    :cond_50
    return v2

    :cond_51
    return v1
.end method

.method protected computeHorizontalScrollOffset()I
    .registers 5

    .line 429
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    if-ltz v0, :cond_28

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v0

    if-lez v0, :cond_28

    const/4 v0, 0x0

    .line 430
    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 431
    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v2

    .line 432
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    if-lez v1, :cond_28

    .line 434
    iget v3, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    div-int/lit8 v3, v3, 0x1

    mul-int/lit8 v3, v3, 0x64

    mul-int/lit8 v2, v2, 0x64

    .line 435
    div-int/2addr v2, v1

    sub-int/2addr v3, v2

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0

    .line 439
    :cond_28
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    return v0
.end method

.method protected computeHorizontalScrollRange()I
    .registers 3

    .line 454
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v0, v0, -0x1

    div-int/lit8 v0, v0, 0x1

    mul-int/lit8 v0, v0, 0x64

    const/4 v1, 0x0

    .line 455
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .registers 2

    .line 2236
    invoke-virtual {p1, p0}, Landroid/view/KeyEvent;->dispatch(Landroid/view/KeyEvent$Callback;)Z

    move-result p1

    return p1
.end method

.method protected dispatchSetPressed(Z)V
    .registers 3

    .line 2178
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedChild:Landroid/view/View;

    if-eqz v0, :cond_7

    .line 2179
    invoke-virtual {v0, p1}, Landroid/view/View;->setPressed(Z)V

    :cond_7
    return-void
.end method

.method public dispatchSetSelected(Z)V
    .registers 2

    return-void
.end method

.method protected dispatchUnpress()V
    .registers 4

    .line 2158
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_6
    const/4 v1, 0x0

    if-ltz v0, :cond_13

    .line 2159
    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/View;->setPressed(Z)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    .line 2162
    :cond_13
    invoke-virtual {p0, v1}, Lcom/chipsea/view/wheel/TosGallery;->setPressed(Z)V

    return-void
.end method

.method protected generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 3

    .line 480
    new-instance v0, Lcom/chipsea/view/wheel/TosGallery$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Lcom/chipsea/view/wheel/TosGallery$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method public generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 4

    .line 472
    new-instance v0, Lcom/chipsea/view/wheel/TosGallery$LayoutParams;

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/chipsea/view/wheel/TosGallery$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object v0
.end method

.method protected generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .registers 3

    .line 467
    new-instance v0, Lcom/chipsea/view/wheel/TosGallery$LayoutParams;

    invoke-direct {v0, p1}, Lcom/chipsea/view/wheel/TosGallery$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method protected getCenterOfGallery()I
    .registers 3

    .line 752
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->isOrientationVertical()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 753
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingTop()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    .line 754
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingTop()I

    move-result v1

    :goto_1a
    add-int/2addr v0, v1

    return v0

    .line 761
    :cond_1c
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    .line 762
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingLeft()I

    move-result v1

    goto :goto_1a
.end method

.method protected getChildDrawingOrder(II)I
    .registers 5

    .line 2401
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    sub-int/2addr v0, v1

    if-gez v0, :cond_8

    return p2

    :cond_8
    add-int/lit8 p1, p1, -0x1

    if-ne p2, p1, :cond_d

    return v0

    :cond_d
    if-lt p2, v0, :cond_11

    add-int/lit8 p2, p2, 0x1

    :cond_11
    return p2
.end method

.method getChildHeight(Landroid/view/View;)I
    .registers 2

    .line 499
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    return p1
.end method

.method protected getChildStaticTransformation(Landroid/view/View;Landroid/view/animation/Transformation;)Z
    .registers 4

    .line 321
    invoke-virtual {p2}, Landroid/view/animation/Transformation;->clear()V

    .line 322
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedChild:Landroid/view/View;

    if-ne p1, v0, :cond_a

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_c

    :cond_a
    iget p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mUnselectedAlpha:F

    :goto_c
    invoke-virtual {p2, p1}, Landroid/view/animation/Transformation;->setAlpha(F)V

    .line 324
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, " getChildStaticTransformation   mSelectedPosition =  "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "   mFirstPosition = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "     mSelectedChild = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedChild:Landroid/view/View;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->Log(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method protected getContextMenuInfo()Landroid/view/ContextMenu$ContextMenuInfo;
    .registers 2

    .line 2185
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mContextMenuInfo:Lcom/chipsea/view/wheel/TosAdapterView$AdapterContextMenuInfo;

    return-object v0
.end method

.method public getFirstPosition()I
    .registers 2

    .line 2866
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    return v0
.end method

.method public getItemIndexFromPoint(Landroid/graphics/Point;)I
    .registers 8

    .line 2970
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v0

    .line 2972
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 2973
    invoke-virtual {p0, v1}, Lcom/chipsea/view/wheel/TosGallery;->getDrawingRect(Landroid/graphics/Rect;)V

    .line 2975
    iget v2, p1, Landroid/graphics/Point;->x:I

    iget v3, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Rect;->contains(II)Z

    move-result v2

    const/4 v3, -0x1

    if-eqz v2, :cond_2f

    const/4 v2, 0x0

    :goto_18
    if-ge v2, v0, :cond_2f

    .line 2978
    invoke-virtual {p0, v2}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/view/View;->getHitRect(Landroid/graphics/Rect;)V

    .line 2980
    iget v4, p1, Landroid/graphics/Point;->x:I

    iget v5, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Rect;->contains(II)Z

    move-result v4

    if-eqz v4, :cond_2c

    goto :goto_30

    :cond_2c
    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    :cond_2f
    const/4 v2, -0x1

    :goto_30
    if-ltz v2, :cond_36

    .line 2987
    iget p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    add-int v3, v2, p1

    :cond_36
    return v3
.end method

.method getLimitedMotionScrollAmount(ZI)I
    .registers 6

    const/4 v0, 0x0

    if-eqz p1, :cond_8

    .line 699
    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    add-int/lit8 v1, v1, -0x1

    goto :goto_9

    :cond_8
    const/4 v1, 0x0

    .line 700
    :goto_9
    iget v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    sub-int/2addr v1, v2

    invoke-virtual {p0, v1}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_13

    return p2

    .line 706
    :cond_13
    invoke-direct {p0, v1}, Lcom/chipsea/view/wheel/TosGallery;->getCenterOfView(Landroid/view/View;)I

    move-result v1

    .line 707
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getCenterOfGallery()I

    move-result v2

    if-eqz p1, :cond_20

    if-gt v1, v2, :cond_23

    return v0

    :cond_20
    if-lt v1, v2, :cond_23

    return v0

    :cond_23
    sub-int/2addr v2, v1

    if-eqz p1, :cond_2b

    .line 725
    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    goto :goto_2f

    :cond_2b
    invoke-static {v2, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    :goto_2f
    return p1
.end method

.method public getOrientation()I
    .registers 2

    .line 2798
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mOrientation:I

    return v0
.end method

.method public getSpacing()I
    .registers 2

    .line 2877
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpacing:I

    return v0
.end method

.method public getVelocityRatio()F
    .registers 2

    .line 3010
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mVelocityRatio:F

    return v0
.end method

.method public invalidate(IIII)V
    .registers 7

    .line 368
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mScrollBarSize:I

    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mScrollBarBottomMargin:I

    add-int/2addr v0, v1

    sub-int/2addr p2, v0

    .line 370
    invoke-super {p0, p1, p2, p3, p4}, Lcom/chipsea/view/wheel/TosAbsSpinner;->invalidate(IIII)V

    return-void
.end method

.method public isPointInChild(FF)Z
    .registers 8

    .line 3103
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_35

    .line 3105
    invoke-virtual {p0, v2}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 3106
    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v4, p1, v4

    if-ltz v4, :cond_32

    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v4

    int-to-float v4, v4

    cmpg-float v4, p1, v4

    if-gtz v4, :cond_32

    .line 3107
    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v4, p2, v4

    if-ltz v4, :cond_32

    invoke-virtual {v3}, Landroid/view/View;->getBottom()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v3, p2, v3

    if-gtz v3, :cond_32

    const/4 p1, 0x1

    return p1

    :cond_32
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_35
    return v1
.end method

.method public isScrollCycle()Z
    .registers 2

    .line 3130
    iget-boolean v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mIsScrollCycle:Z

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mIsScrollCycleTemp:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public isScrolling()Z
    .registers 2

    .line 2888
    iget-boolean v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mScrolling:Z

    return v0
.end method

.method public isSlotInCenter()Z
    .registers 2

    .line 2782
    iget-boolean v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mIsSlotCenter:Z

    return v0
.end method

.method layout(IZ)V
    .registers 7

    .line 1272
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->isOrientationVertical()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1273
    invoke-virtual {p0, p1, p2}, Lcom/chipsea/view/wheel/TosGallery;->layoutVertical(IZ)V

    return-void

    .line 1280
    :cond_a
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpinnerPadding:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->left:I

    iget p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstChildOffset:I

    add-int/2addr p1, p2

    .line 1291
    iget-boolean p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mDataChanged:Z

    if-eqz p2, :cond_18

    .line 1292
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->handleDataChanged()V

    .line 1296
    :cond_18
    iget p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    if-nez p2, :cond_20

    .line 1297
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->resetList()V

    return-void

    .line 1302
    :cond_20
    iget p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mNextSelectedPosition:I

    if-ltz p2, :cond_29

    .line 1303
    iget p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mNextSelectedPosition:I

    invoke-virtual {p0, p2}, Lcom/chipsea/view/wheel/TosGallery;->setSelectedPositionInt(I)V

    .line 1307
    :cond_29
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->recycleAllViews()V

    .line 1311
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->detachAllViewsFromParent()V

    const/4 p2, 0x0

    .line 1317
    iput p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mRightMost:I

    .line 1318
    iput p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mLeftMost:I

    .line 1328
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    iput v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    .line 1329
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    const/4 v1, 0x1

    invoke-direct {p0, v0, p2, p2, v1}, Lcom/chipsea/view/wheel/TosGallery;->makeAndAddView(IIIZ)Landroid/view/View;

    move-result-object v0

    .line 1343
    iget v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpacing:I

    add-int/2addr v2, p1

    .line 1345
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->isSlotInCenter()Z

    move-result v3

    if-eqz v3, :cond_66

    .line 1346
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getRight()I

    move-result v2

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getLeft()I

    move-result v3

    sub-int/2addr v2, v3

    iget-object v3, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpinnerPadding:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    sub-int/2addr v2, v3

    iget-object v3, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpinnerPadding:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    sub-int/2addr v2, v3

    .line 1348
    div-int/lit8 v2, v2, 0x2

    add-int/2addr p1, v2

    .line 1349
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int v2, p1, v2

    .line 1355
    :cond_66
    invoke-virtual {v0, v2}, Landroid/view/View;->offsetLeftAndRight(I)V

    .line 1357
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->fillToGalleryRight()V

    .line 1358
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->fillToGalleryLeft()V

    .line 1361
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mRecycler:Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;

    invoke-virtual {p1}, Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;->clear()V

    .line 1363
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->invalidate()V

    .line 1366
    iput-boolean p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mDataChanged:Z

    .line 1367
    iput-boolean p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mNeedSync:Z

    .line 1368
    iget p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->setNextSelectedPositionInt(I)V

    .line 1370
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->updateSelectedItemMetadata()V

    .line 1381
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result p1

    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    if-ge p1, v0, :cond_8c

    const/4 p2, 0x1

    :cond_8c
    iput-boolean p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mIsScrollCycleTemp:Z

    return-void
.end method

.method layoutVertical(IZ)V
    .registers 7

    .line 1389
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpinnerPadding:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->top:I

    iget p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstChildOffset:I

    add-int/2addr p1, p2

    .line 1400
    iget-boolean p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mDataChanged:Z

    if-eqz p2, :cond_e

    .line 1401
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->handleDataChanged()V

    .line 1405
    :cond_e
    iget p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    if-nez p2, :cond_16

    .line 1406
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->resetList()V

    return-void

    .line 1411
    :cond_16
    iget p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mNextSelectedPosition:I

    if-ltz p2, :cond_1f

    .line 1412
    iget p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mNextSelectedPosition:I

    invoke-virtual {p0, p2}, Lcom/chipsea/view/wheel/TosGallery;->setSelectedPositionInt(I)V

    .line 1416
    :cond_1f
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->recycleAllViews()V

    .line 1420
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->detachAllViewsFromParent()V

    const/4 p2, 0x0

    .line 1426
    iput p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mRightMost:I

    .line 1427
    iput p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mLeftMost:I

    .line 1437
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    iput v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    .line 1438
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    const/4 v1, 0x1

    invoke-direct {p0, v0, p2, p2, v1}, Lcom/chipsea/view/wheel/TosGallery;->makeAndAddViewVertical(IIIZ)Landroid/view/View;

    move-result-object v0

    .line 1452
    iget v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpacing:I

    add-int/2addr v2, p1

    .line 1454
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->isSlotInCenter()Z

    move-result v3

    if-eqz v3, :cond_5c

    .line 1455
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getBottom()I

    move-result v2

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getTop()I

    move-result v3

    sub-int/2addr v2, v3

    iget-object v3, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpinnerPadding:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    sub-int/2addr v2, v3

    iget-object v3, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpinnerPadding:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v2, v3

    .line 1457
    div-int/lit8 v2, v2, 0x2

    add-int/2addr p1, v2

    .line 1458
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int v2, p1, v2

    .line 1464
    :cond_5c
    invoke-virtual {v0, v2}, Landroid/view/View;->offsetTopAndBottom(I)V

    .line 1466
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->fillToGalleryBottom()V

    .line 1467
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->fillToGalleryTop()V

    .line 1470
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mRecycler:Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;

    invoke-virtual {p1}, Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;->clear()V

    .line 1472
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->invalidate()V

    .line 1475
    iput-boolean p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mDataChanged:Z

    .line 1476
    iput-boolean p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mNeedSync:Z

    .line 1477
    iget p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->setNextSelectedPositionInt(I)V

    .line 1479
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->updateSelectedItemMetadata()V

    .line 1490
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result p1

    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    if-ge p1, v0, :cond_82

    const/4 p2, 0x1

    :cond_82
    iput-boolean p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mIsScrollCycleTemp:Z

    return-void
.end method

.method moveNext()Z
    .registers 4

    .line 2312
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    if-lez v0, :cond_d

    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-ge v0, v1, :cond_d

    return v2

    :cond_d
    const/4 v0, 0x0

    return v0
.end method

.method movePrevious()Z
    .registers 2

    .line 2303
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    if-lez v0, :cond_a

    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    if-lez v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method onCancel()V
    .registers 1

    .line 2120
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->onUp()V

    return-void
.end method

.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public onDoubleTapEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 3069
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    if-ne v0, p1, :cond_23

    .line 3070
    iget p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mDownTouchPosition:I

    if-ltz p1, :cond_23

    .line 3072
    iget-boolean v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mShouldCallbackOnUnselectedItemClick:Z

    if-nez v1, :cond_13

    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    if-ne p1, v1, :cond_22

    .line 3074
    :cond_13
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mDownTouchView:Landroid/view/View;

    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mDownTouchPosition:I

    iget-object v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mAdapter:Landroid/widget/SpinnerAdapter;

    iget v3, p0, Lcom/chipsea/view/wheel/TosGallery;->mDownTouchPosition:I

    .line 3075
    invoke-interface {v2, v3}, Landroid/widget/SpinnerAdapter;->getItemId(I)J

    move-result-wide v2

    .line 3074
    invoke-virtual {p0, p1, v1, v2, v3}, Lcom/chipsea/view/wheel/TosGallery;->performItemDoubleClick(Landroid/view/View;IJ)Z

    :cond_22
    return v0

    :cond_23
    const/4 p1, 0x0

    return p1
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .registers 4

    .line 2087
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mFlingRunnable:Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->stop(Z)V

    .line 2090
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, v0, p1}, Lcom/chipsea/view/wheel/TosGallery;->pointToPosition(II)I

    move-result p1

    iput p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mDownTouchPosition:I

    const/4 v0, 0x1

    if-ltz p1, :cond_25

    .line 2093
    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    sub-int/2addr p1, v1

    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mDownTouchView:Landroid/view/View;

    .line 2094
    invoke-virtual {p1, v0}, Landroid/view/View;->setPressed(Z)V

    .line 2098
    :cond_25
    iput-boolean v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mIsFirstScroll:Z

    return v0
.end method

.method protected onDrawHorizontalScrollBar(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;IIII)V
    .registers 7

    .line 343
    iget p4, p0, Lcom/chipsea/view/wheel/TosGallery;->mScrollBarBottomMargin:I

    sub-int/2addr p6, p4

    .line 345
    iget p4, p0, Lcom/chipsea/view/wheel/TosGallery;->mScrollBarSize:I

    sub-int p4, p6, p4

    .line 347
    invoke-virtual {p2, p3, p4, p5, p6}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 348
    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onEndFling()V
    .registers 2

    .line 2996
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mOnEndFlingListener:Lcom/chipsea/view/wheel/TosGallery$OnEndFlingListener;

    if-eqz v0, :cond_7

    .line 2997
    invoke-interface {v0, p0}, Lcom/chipsea/view/wheel/TosGallery$OnEndFlingListener;->onEndFling(Lcom/chipsea/view/wheel/TosGallery;)V

    :cond_7
    return-void
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .registers 5

    .line 1979
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->shouldDisableScroll()Z

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_8

    return p2

    .line 1988
    :cond_8
    iget-boolean p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mShouldCallbackDuringFling:Z

    if-nez p1, :cond_17

    .line 1992
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mDisableSuppressSelectionChangedRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1995
    iget-boolean p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSuppressSelectionChanged:Z

    if-nez p1, :cond_17

    .line 1996
    iput-boolean p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mSuppressSelectionChanged:Z

    .line 1999
    :cond_17
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->isOrientationVertical()Z

    move-result p1

    if-eqz p1, :cond_2b

    .line 2001
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getVelocityRatio()F

    move-result p1

    mul-float p4, p4, p1

    .line 2003
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFlingRunnable:Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;

    neg-float p3, p4

    float-to-int p3, p3

    invoke-virtual {p1, p3}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->startUsingVelocity(I)V

    goto :goto_38

    .line 2006
    :cond_2b
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getVelocityRatio()F

    move-result p1

    mul-float p3, p3, p1

    .line 2008
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFlingRunnable:Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;

    neg-float p3, p3

    float-to-int p3, p3

    invoke-virtual {p1, p3}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->startUsingVelocity(I)V

    :goto_38
    return p2
.end method

.method protected onFocusChanged(ZILandroid/graphics/Rect;)V
    .registers 4

    .line 2426
    invoke-super {p0, p1, p2, p3}, Lcom/chipsea/view/wheel/TosAbsSpinner;->onFocusChanged(ZILandroid/graphics/Rect;)V

    if-eqz p1, :cond_c

    .line 2433
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedChild:Landroid/view/View;

    if-eqz p1, :cond_c

    .line 2434
    invoke-virtual {p1, p2}, Landroid/view/View;->requestFocus(I)Z

    :cond_c
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 5

    const/16 v0, 0x42

    const/4 v1, 0x1

    if-eq p1, v0, :cond_1e

    packed-switch p1, :pswitch_data_26

    goto :goto_20

    .line 2255
    :pswitch_9
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->moveNext()Z

    move-result p1

    if-eqz p1, :cond_13

    const/4 p1, 0x3

    .line 2256
    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->playSoundEffect(I)V

    :cond_13
    return v1

    .line 2249
    :pswitch_14
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->movePrevious()Z

    move-result p1

    if-eqz p1, :cond_1d

    .line 2250
    invoke-virtual {p0, v1}, Lcom/chipsea/view/wheel/TosGallery;->playSoundEffect(I)V

    :cond_1d
    return v1

    .line 2262
    :cond_1e
    :pswitch_1e
    iput-boolean v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mReceivedInvokeKeyDown:Z

    .line 2266
    :goto_20
    invoke-super {p0, p1, p2}, Lcom/chipsea/view/wheel/TosAbsSpinner;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    nop

    :pswitch_data_26
    .packed-switch 0x15
        :pswitch_14
        :pswitch_9
        :pswitch_1e
    .end packed-switch
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .registers 5

    const/16 v0, 0x17

    if-eq p1, v0, :cond_d

    const/16 v0, 0x42

    if-eq p1, v0, :cond_d

    .line 2299
    invoke-super {p0, p1, p2}, Lcom/chipsea/view/wheel/TosAbsSpinner;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 2275
    :cond_d
    iget-boolean p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mReceivedInvokeKeyDown:Z

    if-eqz p1, :cond_3d

    .line 2276
    iget p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    if-lez p1, :cond_3d

    .line 2278
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedChild:Landroid/view/View;

    invoke-direct {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->dispatchPress(Landroid/view/View;)V

    .line 2279
    new-instance p1, Lcom/chipsea/view/wheel/TosGallery$2;

    invoke-direct {p1, p0}, Lcom/chipsea/view/wheel/TosGallery$2;-><init>(Lcom/chipsea/view/wheel/TosGallery;)V

    .line 2283
    invoke-static {}, Landroid/view/ViewConfiguration;->getPressedStateDuration()I

    move-result p2

    int-to-long v0, p2

    .line 2279
    invoke-virtual {p0, p1, v0, v1}, Lcom/chipsea/view/wheel/TosGallery;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2285
    iget p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    iget p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    sub-int/2addr p1, p2

    .line 2286
    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    iget p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mAdapter:Landroid/widget/SpinnerAdapter;

    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    .line 2288
    invoke-interface {v0, v1}, Landroid/widget/SpinnerAdapter;->getItemId(I)J

    move-result-wide v0

    .line 2286
    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/chipsea/view/wheel/TosGallery;->performItemClick(Landroid/view/View;IJ)Z

    :cond_3d
    const/4 p1, 0x0

    .line 2293
    iput-boolean p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mReceivedInvokeKeyDown:Z

    const/4 p1, 0x1

    return p1
.end method

.method protected onLayout(ZIIII)V
    .registers 6

    .line 486
    invoke-super/range {p0 .. p5}, Lcom/chipsea/view/wheel/TosAbsSpinner;->onLayout(ZIIII)V

    const/4 p1, 0x1

    .line 492
    iput-boolean p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mInLayout:Z

    const/4 p1, 0x0

    .line 493
    invoke-virtual {p0, p1, p1}, Lcom/chipsea/view/wheel/TosGallery;->layout(IZ)V

    .line 494
    iput-boolean p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mInLayout:Z

    return-void
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .registers 5

    .line 2128
    iget p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mDownTouchPosition:I

    if-gez p1, :cond_5

    return-void

    :cond_5
    const/4 p1, 0x0

    .line 2132
    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->performHapticFeedback(I)Z

    .line 2133
    iget p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mDownTouchPosition:I

    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->getItemIdAtPosition(I)J

    move-result-wide v0

    .line 2134
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mDownTouchView:Landroid/view/View;

    iget v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mDownTouchPosition:I

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/chipsea/view/wheel/TosGallery;->dispatchLongPress(Landroid/view/View;IJ)Z

    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .registers 8

    .line 2025
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->shouldDisableScroll()Z

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_8

    return p2

    .line 2031
    :cond_8
    iput-boolean p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mScrolling:Z

    .line 2048
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, p2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 2053
    iget-boolean p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mShouldCallbackDuringFling:Z

    const/4 v0, 0x0

    if-nez p1, :cond_28

    .line 2054
    iget-boolean p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mIsFirstScroll:Z

    if-eqz p1, :cond_2e

    .line 2060
    iget-boolean p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSuppressSelectionChanged:Z

    if-nez p1, :cond_20

    .line 2061
    iput-boolean p2, p0, Lcom/chipsea/view/wheel/TosGallery;->mSuppressSelectionChanged:Z

    .line 2062
    :cond_20
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mDisableSuppressSelectionChangedRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0xfa

    invoke-virtual {p0, p1, v1, v2}, Lcom/chipsea/view/wheel/TosGallery;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_2e

    .line 2066
    :cond_28
    iget-boolean p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSuppressSelectionChanged:Z

    if-eqz p1, :cond_2e

    .line 2067
    iput-boolean v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSuppressSelectionChanged:Z

    .line 2071
    :cond_2e
    :goto_2e
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->isOrientationVertical()Z

    move-result p1

    if-eqz p1, :cond_3b

    float-to-int p1, p4

    mul-int/lit8 p1, p1, -0x1

    .line 2072
    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->trackMotionScrollVertical(I)V

    goto :goto_41

    :cond_3b
    float-to-int p1, p3

    mul-int/lit8 p1, p1, -0x1

    .line 2074
    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->trackMotionScroll(I)V

    .line 2077
    :goto_41
    iput-boolean v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mIsFirstScroll:Z

    return p2
.end method

.method public onShowPress(Landroid/view/MotionEvent;)V
    .registers 2

    return-void
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 1940
    iget p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mDownTouchPosition:I

    if-ltz p1, :cond_41

    .line 1944
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->isScrollCycle()Z

    move-result p1

    if-eqz p1, :cond_13

    .line 1945
    iget p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mDownTouchPosition:I

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getCount()I

    move-result v0

    rem-int/2addr p1, v0

    iput p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mDownTouchPosition:I

    .line 1948
    :cond_13
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->isSlotInCenter()Z

    move-result p1

    if-eqz p1, :cond_21

    .line 1950
    iget p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mDownTouchPosition:I

    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    sub-int/2addr p1, v0

    invoke-direct {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->scrollToChild(I)Z

    .line 1953
    :cond_21
    iget p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mDownTouchPosition:I

    invoke-direct {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->performItemSelect(I)Z

    .line 1956
    iget-boolean p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mShouldCallbackOnUnselectedItemClick:Z

    if-nez p1, :cond_30

    iget p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mDownTouchPosition:I

    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    if-ne p1, v0, :cond_3f

    .line 1958
    :cond_30
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mDownTouchView:Landroid/view/View;

    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mDownTouchPosition:I

    iget-object v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mAdapter:Landroid/widget/SpinnerAdapter;

    iget v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mDownTouchPosition:I

    .line 1959
    invoke-interface {v1, v2}, Landroid/widget/SpinnerAdapter;->getItemId(I)J

    move-result-wide v1

    .line 1958
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/chipsea/view/wheel/TosGallery;->performItemClick(Landroid/view/View;IJ)Z

    :cond_3f
    const/4 p1, 0x1

    return p1

    :cond_41
    const/4 p1, 0x0

    return p1
.end method

.method protected onStopFlingPosRatio()F
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4

    .line 1922
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mGestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 1924
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_11

    .line 1927
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->onUp()V

    goto :goto_17

    :cond_11
    const/4 v1, 0x3

    if-ne p1, v1, :cond_17

    .line 1929
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->onCancel()V

    :cond_17
    :goto_17
    return v0
.end method

.method protected onUp()V
    .registers 2

    .line 2109
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mFlingRunnable:Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;

    invoke-static {v0}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->access$200(Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;)Landroid/widget/Scroller;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 2110
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->scrollIntoSlots()V

    .line 2113
    :cond_f
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->dispatchUnpress()V

    return-void
.end method

.method public scrollGalleryItems(I)I
    .registers 4

    .line 2951
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mFlingRunnable:Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;

    if-eqz v0, :cond_9

    mul-int/lit8 v1, p1, -0x1

    .line 2952
    invoke-virtual {v0, v1}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->startUsingDistance(I)V

    :cond_9
    mul-int/lit8 p1, p1, -0x1

    return p1
.end method

.method public scrollGalleryItems(Z)I
    .registers 6

    .line 2903
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    if-eqz p1, :cond_3b

    .line 2910
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 2911
    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result v0

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getRight()I

    move-result v2

    sub-int/2addr v0, v2

    .line 2912
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingRight()I

    move-result v2

    add-int/2addr v0, v2

    .line 2913
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    if-nez v0, :cond_59

    .line 2916
    iget v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v3

    add-int/2addr v2, v3

    iget v3, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    if-eq v2, v3, :cond_59

    if-eqz p1, :cond_39

    .line 2917
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    :cond_39
    add-int/2addr v0, v1

    goto :goto_59

    .line 2920
    :cond_3b
    invoke-virtual {p0, v1}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 2921
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v0

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v0, v2

    .line 2922
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-nez v0, :cond_59

    .line 2925
    iget v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    if-eqz v2, :cond_59

    if-eqz p1, :cond_58

    .line 2926
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    :cond_58
    sub-int/2addr v0, v1

    :cond_59
    :goto_59
    if-eqz v0, :cond_64

    .line 2933
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFlingRunnable:Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;

    if-eqz p1, :cond_64

    mul-int/lit8 v1, v0, -0x1

    .line 2934
    invoke-virtual {p1, v1}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->startUsingDistance(I)V

    :cond_64
    mul-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public scrollIntoSlots()V
    .registers 6

    .line 923
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->isOrientationVertical()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 924
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->scrollIntoSlotsVertical()V

    return-void

    .line 931
    :cond_a
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->isSlotInCenter()Z

    move-result v0

    if-eqz v0, :cond_30

    .line 932
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedChild:Landroid/view/View;

    if-nez v0, :cond_1b

    goto :goto_2f

    .line 935
    :cond_1b
    invoke-direct {p0, v0}, Lcom/chipsea/view/wheel/TosGallery;->getCenterOfView(Landroid/view/View;)I

    move-result v0

    .line 936
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getCenterOfGallery()I

    move-result v1

    sub-int/2addr v1, v0

    if-eqz v1, :cond_2c

    .line 940
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mFlingRunnable:Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;

    invoke-virtual {v0, v1}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->startUsingDistance(I)V

    goto :goto_2f

    .line 942
    :cond_2c
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->onFinishedMovement()V

    :cond_2f
    :goto_2f
    return-void

    .line 957
    :cond_30
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v0

    if-nez v0, :cond_37

    return-void

    .line 963
    :cond_37
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    const/4 v1, 0x0

    if-nez v0, :cond_94

    .line 970
    invoke-virtual {p0, v1}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 975
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v2

    if-ltz v2, :cond_50

    .line 976
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingLeft()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    goto/16 :goto_c5

    .line 993
    :cond_50
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {p0, v2}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 995
    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    sub-int/2addr v3, v0

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getRight()I

    move-result v0

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingRight()I

    move-result v4

    sub-int/2addr v0, v4

    if-ge v3, v0, :cond_77

    .line 996
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingLeft()I

    move-result v0

    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstChildOffset:I

    :goto_74
    sub-int/2addr v0, v1

    move v1, v0

    goto :goto_c6

    .line 997
    :cond_77
    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result v0

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getRight()I

    move-result v3

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingRight()I

    move-result v4

    sub-int/2addr v3, v4

    if-ge v0, v3, :cond_c6

    .line 998
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    .line 999
    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result v1

    goto :goto_74

    .line 1004
    :cond_94
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v2

    add-int/2addr v0, v2

    iget v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    if-ne v0, v2, :cond_c6

    .line 1005
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 1009
    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v2

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getRight()I

    move-result v3

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingRight()I

    move-result v4

    sub-int/2addr v3, v4

    if-ge v2, v3, :cond_c6

    .line 1010
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    .line 1011
    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    :goto_c5
    sub-int/2addr v1, v0

    :cond_c6
    :goto_c6
    if-eqz v1, :cond_ce

    .line 1017
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mFlingRunnable:Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;

    invoke-virtual {v0, v1}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->startUsingDistance(I)V

    goto :goto_d1

    .line 1019
    :cond_ce
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->onFinishedMovement()V

    :goto_d1
    return-void
.end method

.method protected selectionChanged()V
    .registers 2

    .line 1140
    iget-boolean v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSuppressSelectionChanged:Z

    if-nez v0, :cond_7

    .line 1141
    invoke-super {p0}, Lcom/chipsea/view/wheel/TosAbsSpinner;->selectionChanged()V

    :cond_7
    return-void
.end method

.method public setAnimationDuration(I)V
    .registers 2

    .line 292
    iput p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mAnimationDuration:I

    return-void
.end method

.method public setCallbackDuringFling(Z)V
    .registers 2

    .line 265
    iput-boolean p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mShouldCallbackDuringFling:Z

    return-void
.end method

.method public setCallbackOnUnselectedItemClick(Z)V
    .registers 2

    .line 279
    iput-boolean p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mShouldCallbackOnUnselectedItemClick:Z

    return-void
.end method

.method public setDisableScroll(Z)V
    .registers 2

    .line 2832
    iput-boolean p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mIsDisableScroll:Z

    return-void
.end method

.method public setFirstChildOffset(I)V
    .registers 2

    .line 2752
    iput p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstChildOffset:I

    return-void
.end method

.method public setFirstPosition(I)V
    .registers 2

    .line 2764
    iput p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    return-void
.end method

.method public setGravity(I)V
    .registers 3

    .line 2388
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mGravity:I

    if-eq v0, p1, :cond_9

    .line 2389
    iput p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mGravity:I

    .line 2390
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->requestLayout()V

    :cond_9
    return-void
.end method

.method public setOnEndFlingListener(Lcom/chipsea/view/wheel/TosGallery$OnEndFlingListener;)V
    .registers 2

    .line 2818
    iput-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mOnEndFlingListener:Lcom/chipsea/view/wheel/TosGallery$OnEndFlingListener;

    return-void
.end method

.method public setOrientation(I)V
    .registers 2

    .line 2806
    iput p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mOrientation:I

    return-void
.end method

.method public setScrollBarBottomMargin(I)V
    .registers 2

    .line 2843
    iput p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mScrollBarBottomMargin:I

    return-void
.end method

.method public setScrollBarSize(I)V
    .registers 2

    .line 2855
    iput p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mScrollBarSize:I

    return-void
.end method

.method public setScrollCycle(Z)V
    .registers 2

    .line 3121
    iput-boolean p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mIsScrollCycle:Z

    return-void
.end method

.method protected setSelectedPositionInt(I)V
    .registers 2

    .line 2334
    invoke-super {p0, p1}, Lcom/chipsea/view/wheel/TosAbsSpinner;->setSelectedPositionInt(I)V

    .line 2337
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->updateSelectedItemMetadata()V

    return-void
.end method

.method public setSlotInCenter(Z)V
    .registers 2

    .line 2773
    iput-boolean p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mIsSlotCenter:Z

    return-void
.end method

.method public setSpacing(I)V
    .registers 2

    .line 304
    iput p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSpacing:I

    return-void
.end method

.method public setUnselectedAlpha(F)V
    .registers 2

    .line 316
    iput p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mUnselectedAlpha:F

    return-void
.end method

.method public setVelocityRatio(F)V
    .registers 4

    .line 3022
    iput p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mVelocityRatio:F

    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float v1, p1, v0

    if-gez v1, :cond_b

    .line 3025
    iput v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mVelocityRatio:F

    goto :goto_13

    :cond_b
    const/high16 v0, 0x3fc00000    # 1.5f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_13

    .line 3027
    iput v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mVelocityRatio:F

    :cond_13
    :goto_13
    return-void
.end method

.method protected shouldDisableScroll()Z
    .registers 5

    .line 3039
    iget-boolean v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mIsDisableScroll:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_37

    .line 3040
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v0

    iget v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    if-ge v0, v2, :cond_e

    return v1

    .line 3045
    :cond_e
    invoke-virtual {p0, v1}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1f

    .line 3046
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getLeft()I

    move-result v2

    if-ge v0, v2, :cond_1f

    return v1

    .line 3051
    :cond_1f
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_36

    .line 3052
    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getRight()I

    move-result v3

    if-le v0, v3, :cond_36

    return v1

    :cond_36
    return v2

    :cond_37
    return v1
.end method

.method public showContextMenu()Z
    .registers 5

    .line 2203
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->isPressed()Z

    move-result v0

    if-eqz v0, :cond_1c

    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    if-ltz v0, :cond_1c

    .line 2204
    iget v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    sub-int/2addr v0, v1

    .line 2205
    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 2206
    iget v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedPosition:I

    iget-wide v2, p0, Lcom/chipsea/view/wheel/TosGallery;->mSelectedRowId:J

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/chipsea/view/wheel/TosGallery;->dispatchLongPress(Landroid/view/View;IJ)Z

    move-result v0

    return v0

    :cond_1c
    const/4 v0, 0x0

    return v0
.end method

.method public showContextMenuForChild(Landroid/view/View;)Z
    .registers 5

    .line 2191
    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->getPositionForView(Landroid/view/View;)I

    move-result v0

    if-gez v0, :cond_8

    const/4 p1, 0x0

    return p1

    .line 2196
    :cond_8
    iget-object v1, p0, Lcom/chipsea/view/wheel/TosGallery;->mAdapter:Landroid/widget/SpinnerAdapter;

    invoke-interface {v1, v0}, Landroid/widget/SpinnerAdapter;->getItemId(I)J

    move-result-wide v1

    .line 2197
    invoke-direct {p0, p1, v0, v1, v2}, Lcom/chipsea/view/wheel/TosGallery;->dispatchLongPress(Landroid/view/View;IJ)Z

    move-result p1

    return p1
.end method

.method trackMotionScroll(I)V
    .registers 7

    .line 512
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-gez p1, :cond_d

    const/4 v2, 0x1

    goto :goto_e

    :cond_d
    const/4 v2, 0x0

    .line 520
    :goto_e
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->isSlotInCenter()Z

    move-result v3

    if-eqz v3, :cond_4b

    .line 523
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->isScrollCycle()Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v0

    iget v3, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    if-lt v0, v3, :cond_30

    .line 524
    :cond_22
    invoke-virtual {p0, v2, p1}, Lcom/chipsea/view/wheel/TosGallery;->getLimitedMotionScrollAmount(ZI)I

    move-result v0

    if-eq v0, p1, :cond_30

    .line 528
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mFlingRunnable:Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;

    invoke-static {v0, v1}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->access$100(Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;Z)V

    .line 529
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->onFinishedMovement()V

    .line 533
    :cond_30
    invoke-direct {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->offsetChildrenLeftAndRight(I)V

    .line 535
    invoke-direct {p0, v2}, Lcom/chipsea/view/wheel/TosGallery;->detachOffScreenChildren(Z)V

    if-eqz v2, :cond_3c

    .line 539
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->fillToGalleryRight()V

    goto :goto_3f

    .line 542
    :cond_3c
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->fillToGalleryLeft()V

    .line 546
    :goto_3f
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mRecycler:Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;

    invoke-virtual {p1}, Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;->clear()V

    .line 548
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->setSelectionToCenterChild()V

    .line 550
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->invalidate()V

    return-void

    :cond_4b
    if-eqz v2, :cond_6d

    .line 558
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-virtual {p0, v3}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_8e

    .line 560
    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->getStopFlingPosition()F

    move-result v3

    cmpg-float v0, v0, v3

    if-gez v0, :cond_8e

    .line 562
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFlingRunnable:Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;

    if-eqz p1, :cond_8d

    .line 563
    invoke-virtual {p1, v1}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->stop(Z)V

    goto :goto_8d

    .line 568
    :cond_6d
    invoke-virtual {p0, v1}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_8e

    .line 570
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->getStopFlingPosition()F

    move-result v4

    sub-float/2addr v3, v4

    cmpl-float v0, v0, v3

    if-lez v0, :cond_8e

    .line 573
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFlingRunnable:Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;

    if-eqz p1, :cond_8d

    .line 574
    invoke-virtual {p1, v1}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->stop(Z)V

    :cond_8d
    :goto_8d
    const/4 p1, 0x0

    .line 580
    :cond_8e
    invoke-direct {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->offsetChildrenLeftAndRight(I)V

    .line 582
    invoke-direct {p0, v2}, Lcom/chipsea/view/wheel/TosGallery;->detachOffScreenChildren(Z)V

    if-eqz v2, :cond_9a

    .line 586
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->fillToGalleryRight()V

    goto :goto_9d

    .line 589
    :cond_9a
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->fillToGalleryLeft()V

    .line 593
    :goto_9d
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mRecycler:Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;

    invoke-virtual {p1}, Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;->clear()V

    .line 597
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->setSelectionToCenterChild()V

    .line 600
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->awakenScrollBars()Z

    .line 601
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->invalidate()V

    return-void
.end method

.method trackMotionScrollVertical(I)V
    .registers 7

    .line 606
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-gez p1, :cond_d

    const/4 v2, 0x1

    goto :goto_e

    :cond_d
    const/4 v2, 0x0

    .line 614
    :goto_e
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->isSlotInCenter()Z

    move-result v3

    if-eqz v3, :cond_4b

    .line 617
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->isScrollCycle()Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v0

    iget v3, p0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    if-lt v0, v3, :cond_30

    .line 618
    :cond_22
    invoke-virtual {p0, v2, p1}, Lcom/chipsea/view/wheel/TosGallery;->getLimitedMotionScrollAmount(ZI)I

    move-result v0

    if-eq v0, p1, :cond_30

    .line 622
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery;->mFlingRunnable:Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;

    invoke-static {v0, v1}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->access$100(Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;Z)V

    .line 623
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->onFinishedMovement()V

    .line 627
    :cond_30
    invoke-direct {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->offsetChildrenTopAndBottom(I)V

    .line 629
    invoke-direct {p0, v2}, Lcom/chipsea/view/wheel/TosGallery;->detachOffScreenChildrenVertical(Z)V

    if-eqz v2, :cond_3c

    .line 633
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->fillToGalleryBottom()V

    goto :goto_3f

    .line 636
    :cond_3c
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->fillToGalleryTop()V

    .line 640
    :goto_3f
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mRecycler:Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;

    invoke-virtual {p1}, Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;->clear()V

    .line 642
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->setSelectionToCenterChildVertical()V

    .line 644
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->invalidate()V

    return-void

    :cond_4b
    if-eqz v2, :cond_6d

    .line 652
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-virtual {p0, v3}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_8e

    .line 654
    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->getStopFlingPosition()F

    move-result v3

    cmpg-float v0, v0, v3

    if-gez v0, :cond_8e

    .line 656
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFlingRunnable:Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;

    if-eqz p1, :cond_8d

    .line 657
    invoke-virtual {p1, v1}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->stop(Z)V

    goto :goto_8d

    .line 662
    :cond_6d
    invoke-virtual {p0, v1}, Lcom/chipsea/view/wheel/TosGallery;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_8e

    .line 664
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->getStopFlingPosition()F

    move-result v4

    sub-float/2addr v3, v4

    cmpl-float v0, v0, v3

    if-lez v0, :cond_8e

    .line 667
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mFlingRunnable:Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;

    if-eqz p1, :cond_8d

    .line 668
    invoke-virtual {p1, v1}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->stop(Z)V

    :cond_8d
    :goto_8d
    const/4 p1, 0x0

    .line 674
    :cond_8e
    invoke-direct {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->offsetChildrenTopAndBottom(I)V

    .line 676
    invoke-direct {p0, v2}, Lcom/chipsea/view/wheel/TosGallery;->detachOffScreenChildrenVertical(Z)V

    if-eqz v2, :cond_9a

    .line 680
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->fillToGalleryBottom()V

    goto :goto_9d

    .line 683
    :cond_9a
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->fillToGalleryTop()V

    .line 687
    :goto_9d
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery;->mRecycler:Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;

    invoke-virtual {p1}, Lcom/chipsea/view/wheel/TosAbsSpinner$RecycleBin;->clear()V

    .line 691
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery;->setSelectionToCenterChild()V

    .line 694
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->awakenScrollBars()Z

    .line 695
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery;->invalidate()V

    return-void
.end method
