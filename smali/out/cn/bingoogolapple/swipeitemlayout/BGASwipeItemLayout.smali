.class public Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;
.super Landroid/widget/RelativeLayout;
.source "BGASwipeItemLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BGASwipeItemLayoutDelegate;,
        Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;,
        Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;,
        Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;
    }
.end annotation


# static fields
.field private static final INSTANCE_STATUS:Ljava/lang/String; = "instance_status"

.field private static final STATUS_OPEN_CLOSE:Ljava/lang/String; = "status_open_close"

.field private static final TAG:Ljava/lang/String; = "BGASwipeItemLayout"

.field private static final VEL_THRESHOLD:I = 0x190


# instance fields
.field private mBottomLp:Landroid/view/ViewGroup$MarginLayoutParams;

.field private mBottomModel:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;

.field private mBottomView:Landroid/view/View;

.field private mCancelPressedTask:Ljava/lang/Runnable;

.field private mCurrentStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

.field private mDelegate:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BGASwipeItemLayoutDelegate;

.field private mDragHelper:Landroidx/customview/widget/ViewDragHelper;

.field private mDragHelperCallback:Landroidx/customview/widget/ViewDragHelper$Callback;

.field private mDragRange:I

.field private mDragRatio:F

.field private mGestureDetectorCompat:Landroidx/core/view/GestureDetectorCompat;

.field private mOnClickListener:Landroid/view/View$OnClickListener;

.field private mOnLongClickListener:Landroid/view/View$OnLongClickListener;

.field private mPreStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

.field private mSimpleOnGestureListener:Landroid/view/GestureDetector$SimpleOnGestureListener;

.field private mSpringDistance:I

.field private mSwipeDirection:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

.field private mSwipeable:Z

.field private mTopLeft:I

.field private mTopLp:Landroid/view/ViewGroup$MarginLayoutParams;

.field private mTopView:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    .line 69
    invoke-direct {p0, p1, p2, v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 73
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x0

    .line 38
    iput p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mSpringDistance:I

    .line 42
    sget-object p3, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;->Left:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    iput-object p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mSwipeDirection:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    .line 44
    sget-object p3, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;->PullOut:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;

    iput-object p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomModel:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;

    .line 46
    sget-object p3, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Closed:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    iput-object p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mCurrentStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    .line 48
    iput-object p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mPreStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    const/4 p3, 0x1

    .line 66
    iput-boolean p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mSwipeable:Z

    .line 253
    new-instance p3, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$3;

    invoke-direct {p3, p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$3;-><init>(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V

    iput-object p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mSimpleOnGestureListener:Landroid/view/GestureDetector$SimpleOnGestureListener;

    .line 319
    new-instance p3, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$4;

    invoke-direct {p3, p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$4;-><init>(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V

    iput-object p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mCancelPressedTask:Ljava/lang/Runnable;

    .line 530
    new-instance p3, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;

    invoke-direct {p3, p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;-><init>(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V

    iput-object p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mDragHelperCallback:Landroidx/customview/widget/ViewDragHelper$Callback;

    .line 74
    invoke-direct {p0, p1, p2}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->initAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 75
    invoke-direct {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->initProperty()V

    return-void
.end method

.method static synthetic access$000(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V
    .registers 1

    .line 27
    invoke-direct {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->performAdapterViewItemClick()V

    return-void
.end method

.method static synthetic access$100(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Z
    .registers 1

    .line 27
    invoke-direct {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->performAdapterViewItemLongClick()Z

    move-result p0

    return p0
.end method

.method static synthetic access$1000(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)I
    .registers 1

    .line 27
    iget p0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopLeft:I

    return p0
.end method

.method static synthetic access$1002(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;I)I
    .registers 2

    .line 27
    iput p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopLeft:I

    return p1
.end method

.method static synthetic access$1100(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)F
    .registers 1

    .line 27
    iget p0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mDragRatio:F

    return p0
.end method

.method static synthetic access$1102(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;F)F
    .registers 2

    .line 27
    iput p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mDragRatio:F

    return p1
.end method

.method static synthetic access$1200(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Landroid/view/View;
    .registers 1

    .line 27
    iget-object p0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1300(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V
    .registers 1

    .line 27
    invoke-direct {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->dispatchSwipeEvent()V

    return-void
.end method

.method static synthetic access$1400(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;
    .registers 1

    .line 27
    iget-object p0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mPreStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    return-object p0
.end method

.method static synthetic access$1500(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Landroidx/customview/widget/ViewDragHelper;
    .registers 1

    .line 27
    iget-object p0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;

    return-object p0
.end method

.method static synthetic access$200(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V
    .registers 1

    .line 27
    invoke-direct {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->requestParentDisallowInterceptTouchEvent()V

    return-void
.end method

.method static synthetic access$300(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Ljava/lang/Runnable;
    .registers 1

    .line 27
    iget-object p0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mCancelPressedTask:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$400(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Z
    .registers 1

    .line 27
    iget-boolean p0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mSwipeable:Z

    return p0
.end method

.method static synthetic access$500(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Landroid/view/View;
    .registers 1

    .line 27
    iget-object p0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$600(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Landroid/view/ViewGroup$MarginLayoutParams;
    .registers 1

    .line 27
    iget-object p0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopLp:Landroid/view/ViewGroup$MarginLayoutParams;

    return-object p0
.end method

.method static synthetic access$700(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)I
    .registers 1

    .line 27
    iget p0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mDragRange:I

    return p0
.end method

.method static synthetic access$800(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)I
    .registers 1

    .line 27
    iget p0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mSpringDistance:I

    return p0
.end method

.method static synthetic access$900(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;
    .registers 1

    .line 27
    iget-object p0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mSwipeDirection:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    return-object p0
.end method

.method private dispatchSwipeEvent()V
    .registers 4

    .line 636
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mCurrentStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    .line 637
    invoke-direct {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->updateCurrentStatus()V

    .line 638
    iget-object v1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mCurrentStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    if-eq v1, v0, :cond_50

    .line 639
    sget-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Closed:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    if-ne v1, v0, :cond_25

    .line 640
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomView:Landroid/view/View;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 641
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mDelegate:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BGASwipeItemLayoutDelegate;

    if-eqz v0, :cond_20

    iget-object v1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mPreStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    iget-object v2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mCurrentStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    if-eq v1, v2, :cond_20

    .line 642
    invoke-interface {v0, p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BGASwipeItemLayoutDelegate;->onBGASwipeItemLayoutClosed(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V

    .line 644
    :cond_20
    sget-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Closed:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    iput-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mPreStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    goto :goto_50

    .line 645
    :cond_25
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mCurrentStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    sget-object v1, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Opened:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    if-ne v0, v1, :cond_3d

    .line 646
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mDelegate:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BGASwipeItemLayoutDelegate;

    if-eqz v0, :cond_38

    iget-object v1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mPreStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    iget-object v2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mCurrentStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    if-eq v1, v2, :cond_38

    .line 647
    invoke-interface {v0, p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BGASwipeItemLayoutDelegate;->onBGASwipeItemLayoutOpened(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V

    .line 649
    :cond_38
    sget-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Opened:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    iput-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mPreStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    goto :goto_50

    .line 650
    :cond_3d
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mPreStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    sget-object v1, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Closed:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    if-ne v0, v1, :cond_50

    .line 651
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 652
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mDelegate:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BGASwipeItemLayoutDelegate;

    if-eqz v0, :cond_50

    .line 653
    invoke-interface {v0, p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BGASwipeItemLayoutDelegate;->onBGASwipeItemLayoutStartOpen(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V

    :cond_50
    :goto_50
    return-void
.end method

.method private getAdapterView()Landroid/widget/AdapterView;
    .registers 3

    .line 239
    invoke-virtual {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 240
    instance-of v1, v0, Landroid/widget/AdapterView;

    if-eqz v1, :cond_b

    .line 241
    check-cast v0, Landroid/widget/AdapterView;

    return-object v0

    :cond_b
    const/4 v0, 0x0

    return-object v0
.end method

.method private getCloseOrOpenTopViewFinalLeft(I)I
    .registers 5

    .line 498
    invoke-virtual {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getPaddingLeft()I

    move-result v0

    iget-object v1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopLp:Landroid/view/ViewGroup$MarginLayoutParams;

    iget v1, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr v0, v1

    .line 499
    iget-object v1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mSwipeDirection:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    sget-object v2, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;->Left:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    if-ne v1, v2, :cond_15

    .line 500
    iget v1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mDragRange:I

    mul-int p1, p1, v1

    sub-int/2addr v0, p1

    goto :goto_1a

    .line 502
    :cond_15
    iget v1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mDragRange:I

    mul-int p1, p1, v1

    add-int/2addr v0, p1

    :goto_1a
    return v0
.end method

.method private initAttr(ILandroid/content/res/TypedArray;)V
    .registers 4

    .line 88
    sget v0, Lcn/bingoogolapple/swipeitemlayout/R$styleable;->BGASwipeItemLayout_bga_sil_swipeDirection:I

    if-ne p1, v0, :cond_1b

    .line 90
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mSwipeDirection:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    invoke-virtual {v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;->ordinal()I

    move-result v0

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    .line 92
    sget-object p2, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;->Right:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    invoke-virtual {p2}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;->ordinal()I

    move-result p2

    if-ne p1, p2, :cond_59

    .line 93
    sget-object p1, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;->Right:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    iput-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mSwipeDirection:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    goto :goto_59

    .line 95
    :cond_1b
    sget v0, Lcn/bingoogolapple/swipeitemlayout/R$styleable;->BGASwipeItemLayout_bga_sil_bottomMode:I

    if-ne p1, v0, :cond_36

    .line 97
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomModel:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;

    invoke-virtual {v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;->ordinal()I

    move-result v0

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    .line 99
    sget-object p2, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;->LayDown:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;

    invoke-virtual {p2}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;->ordinal()I

    move-result p2

    if-ne p1, p2, :cond_59

    .line 100
    sget-object p1, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;->LayDown:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;

    iput-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomModel:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;

    goto :goto_59

    .line 102
    :cond_36
    sget v0, Lcn/bingoogolapple/swipeitemlayout/R$styleable;->BGASwipeItemLayout_bga_sil_springDistance:I

    if-ne p1, v0, :cond_4d

    .line 104
    iget v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mSpringDistance:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mSpringDistance:I

    if-ltz p1, :cond_45

    goto :goto_59

    .line 106
    :cond_45
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "bga_sil_springDistance\u4e0d\u80fd\u5c0f\u4e8e0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 108
    :cond_4d
    sget v0, Lcn/bingoogolapple/swipeitemlayout/R$styleable;->BGASwipeItemLayout_bga_sil_swipeAble:I

    if-ne p1, v0, :cond_59

    .line 109
    iget-boolean v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mSwipeable:Z

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mSwipeable:Z

    :cond_59
    :goto_59
    return-void
.end method

.method private initAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    .line 79
    sget-object v0, Lcn/bingoogolapple/swipeitemlayout/R$styleable;->BGASwipeItemLayout:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 80
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result p2

    const/4 v0, 0x0

    :goto_b
    if-ge v0, p2, :cond_17

    .line 82
    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v1

    invoke-direct {p0, v1, p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->initAttr(ILandroid/content/res/TypedArray;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 84
    :cond_17
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private initProperty()V
    .registers 4

    .line 114
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mDragHelperCallback:Landroidx/customview/widget/ViewDragHelper$Callback;

    invoke-static {p0, v0}, Landroidx/customview/widget/ViewDragHelper;->create(Landroid/view/ViewGroup;Landroidx/customview/widget/ViewDragHelper$Callback;)Landroidx/customview/widget/ViewDragHelper;

    move-result-object v0

    iput-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;

    const/4 v1, 0x1

    .line 115
    invoke-virtual {v0, v1}, Landroidx/customview/widget/ViewDragHelper;->setEdgeTrackingEnabled(I)V

    .line 116
    new-instance v0, Landroidx/core/view/GestureDetectorCompat;

    invoke-virtual {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mSimpleOnGestureListener:Landroid/view/GestureDetector$SimpleOnGestureListener;

    invoke-direct {v0, v1, v2}, Landroidx/core/view/GestureDetectorCompat;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mGestureDetectorCompat:Landroidx/core/view/GestureDetectorCompat;

    return-void
.end method

.method private insideAdapterView()Z
    .registers 2

    .line 235
    invoke-direct {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getAdapterView()Landroid/widget/AdapterView;

    move-result-object v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private performAdapterViewItemClick()V
    .registers 6

    .line 196
    invoke-virtual {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 197
    instance-of v1, v0, Landroid/widget/AdapterView;

    if-eqz v1, :cond_26

    .line 198
    check-cast v0, Landroid/widget/AdapterView;

    .line 199
    invoke-virtual {v0, p0}, Landroid/widget/AdapterView;->getPositionForView(Landroid/view/View;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_26

    .line 201
    invoke-virtual {v0}, Landroid/widget/AdapterView;->getFirstVisiblePosition()I

    move-result v2

    sub-int v2, v1, v2

    invoke-virtual {v0, v2}, Landroid/widget/AdapterView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0}, Landroid/widget/AdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v3

    invoke-interface {v3, v1}, Landroid/widget/Adapter;->getItemId(I)J

    move-result-wide v3

    invoke-virtual {v0, v2, v1, v3, v4}, Landroid/widget/AdapterView;->performItemClick(Landroid/view/View;IJ)Z

    :cond_26
    return-void
.end method

.method private performAdapterViewItemLongClick()Z
    .registers 13

    .line 207
    invoke-virtual {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 208
    instance-of v1, v0, Landroid/widget/AdapterView;

    const/4 v2, 0x0

    if-eqz v1, :cond_6b

    .line 209
    check-cast v0, Landroid/widget/AdapterView;

    .line 210
    invoke-virtual {v0, p0}, Landroid/widget/AdapterView;->getPositionForView(Landroid/view/View;)I

    move-result v6

    const/4 v1, -0x1

    if-ne v6, v1, :cond_13

    return v2

    .line 212
    :cond_13
    invoke-virtual {v0, v6}, Landroid/widget/AdapterView;->getItemIdAtPosition(I)J

    move-result-wide v7

    .line 215
    :try_start_17
    const-class v1, Landroid/widget/AbsListView;

    const-string v3, "performLongPress"

    const/4 v4, 0x3

    new-array v5, v4, [Ljava/lang/Class;

    const-class v9, Landroid/view/View;

    aput-object v9, v5, v2

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x1

    aput-object v9, v5, v10

    sget-object v9, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v11, 0x2

    aput-object v9, v5, v11

    invoke-virtual {v1, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 216
    invoke-virtual {v1, v10}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v3, v4, [Ljava/lang/Object;

    aput-object p0, v3, v2

    .line 217
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v10

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v3, v11

    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_4d} :catch_4e

    goto :goto_6a

    :catch_4e
    move-exception v1

    .line 220
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 222
    invoke-virtual {v0}, Landroid/widget/AdapterView;->getOnItemLongClickListener()Landroid/widget/AdapterView$OnItemLongClickListener;

    move-result-object v1

    if-eqz v1, :cond_63

    .line 223
    invoke-virtual {v0}, Landroid/widget/AdapterView;->getOnItemLongClickListener()Landroid/widget/AdapterView$OnItemLongClickListener;

    move-result-object v3

    move-object v4, v0

    move-object v5, p0

    invoke-interface/range {v3 .. v8}, Landroid/widget/AdapterView$OnItemLongClickListener;->onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z

    move-result v1

    goto :goto_64

    :cond_63
    const/4 v1, 0x0

    :goto_64
    if-eqz v1, :cond_69

    .line 226
    invoke-virtual {v0, v2}, Landroid/widget/AdapterView;->performHapticFeedback(I)Z

    :cond_69
    move v0, v1

    :goto_6a
    return v0

    :cond_6b
    return v2
.end method

.method private requestParentDisallowInterceptTouchEvent()V
    .registers 3

    .line 247
    invoke-virtual {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_a

    const/4 v1, 0x1

    .line 249
    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_a
    return-void
.end method

.method private slideTo(I)V
    .registers 4

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1c

    .line 479
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 480
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomView:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Landroidx/core/view/ViewCompat;->setAlpha(Landroid/view/View;F)V

    .line 481
    sget-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Opened:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    iput-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mCurrentStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    .line 482
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mDelegate:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BGASwipeItemLayoutDelegate;

    if-eqz v0, :cond_2d

    .line 483
    invoke-interface {v0, p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BGASwipeItemLayoutDelegate;->onBGASwipeItemLayoutOpened(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V

    goto :goto_2d

    .line 486
    :cond_1c
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomView:Landroid/view/View;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 487
    sget-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Closed:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    iput-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mCurrentStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    .line 488
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mDelegate:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BGASwipeItemLayoutDelegate;

    if-eqz v0, :cond_2d

    .line 489
    invoke-interface {v0, p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BGASwipeItemLayoutDelegate;->onBGASwipeItemLayoutClosed(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V

    .line 492
    :cond_2d
    :goto_2d
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mCurrentStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    iput-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mPreStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    .line 493
    invoke-direct {p0, p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getCloseOrOpenTopViewFinalLeft(I)I

    move-result p1

    iput p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopLeft:I

    .line 494
    invoke-virtual {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->requestLayout()V

    return-void
.end method

.method private smoothSlideTo(I)V
    .registers 6

    .line 467
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;

    iget-object v1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopView:Landroid/view/View;

    invoke-direct {p0, p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getCloseOrOpenTopViewFinalLeft(I)I

    move-result p1

    invoke-virtual {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getPaddingTop()I

    move-result v2

    iget-object v3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopLp:Landroid/view/ViewGroup$MarginLayoutParams;

    iget v3, v3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    add-int/2addr v2, v3

    invoke-virtual {v0, v1, p1, v2}, Landroidx/customview/widget/ViewDragHelper;->smoothSlideViewTo(Landroid/view/View;II)Z

    move-result p1

    if-eqz p1, :cond_1a

    .line 468
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    :cond_1a
    return-void
.end method

.method private updateCurrentStatus()V
    .registers 4

    .line 660
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mSwipeDirection:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    sget-object v1, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;->Left:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    if-ne v0, v1, :cond_32

    .line 663
    iget v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopLeft:I

    invoke-virtual {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getPaddingLeft()I

    move-result v1

    iget-object v2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopLp:Landroid/view/ViewGroup$MarginLayoutParams;

    iget v2, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr v1, v2

    iget v2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mDragRange:I

    sub-int/2addr v1, v2

    if-ne v0, v1, :cond_1b

    .line 664
    sget-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Opened:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    iput-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mCurrentStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    goto :goto_5d

    .line 665
    :cond_1b
    iget v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopLeft:I

    invoke-virtual {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getPaddingLeft()I

    move-result v1

    iget-object v2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopLp:Landroid/view/ViewGroup$MarginLayoutParams;

    iget v2, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr v1, v2

    if-ne v0, v1, :cond_2d

    .line 666
    sget-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Closed:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    iput-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mCurrentStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    goto :goto_5d

    .line 668
    :cond_2d
    sget-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Moving:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    iput-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mCurrentStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    goto :goto_5d

    .line 673
    :cond_32
    iget v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopLeft:I

    invoke-virtual {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getPaddingLeft()I

    move-result v1

    iget-object v2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopLp:Landroid/view/ViewGroup$MarginLayoutParams;

    iget v2, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr v1, v2

    iget v2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mDragRange:I

    add-int/2addr v1, v2

    if-ne v0, v1, :cond_47

    .line 674
    sget-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Opened:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    iput-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mCurrentStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    goto :goto_5d

    .line 675
    :cond_47
    iget v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopLeft:I

    invoke-virtual {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getPaddingLeft()I

    move-result v1

    iget-object v2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopLp:Landroid/view/ViewGroup$MarginLayoutParams;

    iget v2, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr v1, v2

    if-ne v0, v1, :cond_59

    .line 676
    sget-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Closed:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    iput-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mCurrentStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    goto :goto_5d

    .line 678
    :cond_59
    sget-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Moving:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    iput-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mCurrentStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    :goto_5d
    return-void
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 421
    sget-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Moving:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    iput-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mPreStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    const/4 v0, 0x0

    .line 422
    invoke-direct {p0, v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->slideTo(I)V

    return-void
.end method

.method public closeWithAnim()V
    .registers 2

    .line 405
    sget-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Moving:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    iput-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mPreStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    const/4 v0, 0x0

    .line 406
    invoke-direct {p0, v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->smoothSlideTo(I)V

    return-void
.end method

.method public computeScroll()V
    .registers 3

    .line 145
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/customview/widget/ViewDragHelper;->continueSettling(Z)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 146
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    :cond_c
    return-void
.end method

.method public getBottomView()Landroid/view/View;
    .registers 2

    .line 458
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomView:Landroid/view/View;

    return-object v0
.end method

.method public getTopView()Landroid/view/View;
    .registers 2

    .line 449
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopView:Landroid/view/View;

    return-object v0
.end method

.method public isClosed()Z
    .registers 3

    .line 440
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mCurrentStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    sget-object v1, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Closed:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    if-eq v0, v1, :cond_15

    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mCurrentStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    sget-object v1, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Moving:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    if-ne v0, v1, :cond_13

    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mPreStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    sget-object v1, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Closed:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    if-ne v0, v1, :cond_13

    goto :goto_15

    :cond_13
    const/4 v0, 0x0

    goto :goto_16

    :cond_15
    :goto_15
    const/4 v0, 0x1

    :goto_16
    return v0
.end method

.method public isOpened()Z
    .registers 3

    .line 431
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mCurrentStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    sget-object v1, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Opened:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    if-eq v0, v1, :cond_15

    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mCurrentStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    sget-object v1, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Moving:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    if-ne v0, v1, :cond_13

    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mPreStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    sget-object v1, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Opened:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    if-ne v0, v1, :cond_13

    goto :goto_15

    :cond_13
    const/4 v0, 0x0

    goto :goto_16

    :cond_15
    :goto_15
    const/4 v0, 0x1

    :goto_16
    return v0
.end method

.method protected onAttachedToWindow()V
    .registers 2

    .line 172
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    .line 174
    invoke-direct {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->insideAdapterView()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 175
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mOnClickListener:Landroid/view/View$OnClickListener;

    if-nez v0, :cond_15

    .line 176
    new-instance v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$1;

    invoke-direct {v0, p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$1;-><init>(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V

    invoke-virtual {p0, v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 183
    :cond_15
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mOnLongClickListener:Landroid/view/View$OnLongClickListener;

    if-nez v0, :cond_21

    .line 184
    new-instance v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$2;

    invoke-direct {v0, p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$2;-><init>(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V

    invoke-virtual {p0, v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :cond_21
    return-void
.end method

.method protected onFinishInflate()V
    .registers 4

    .line 129
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onFinishInflate()V

    .line 130
    invoke-virtual {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3c

    const/4 v0, 0x1

    .line 133
    invoke-virtual {p0, v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopView:Landroid/view/View;

    const/4 v0, 0x0

    .line 134
    invoke-virtual {p0, v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomView:Landroid/view/View;

    const/4 v1, 0x4

    .line 136
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 138
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iput-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopLp:Landroid/view/ViewGroup$MarginLayoutParams;

    .line 139
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iput-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomLp:Landroid/view/ViewGroup$MarginLayoutParams;

    .line 140
    invoke-virtual {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getPaddingLeft()I

    move-result v0

    iget-object v1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopLp:Landroid/view/ViewGroup$MarginLayoutParams;

    iget v1, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr v0, v1

    iput v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopLeft:I

    return-void

    .line 131
    :cond_3c
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-class v2, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u5fc5\u987b\u6709\u4e14\u53ea\u6709\u4e24\u4e2a\u5b50\u63a7\u4ef6"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 152
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x3

    if-eq v0, v2, :cond_e

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v1, :cond_13

    .line 153
    :cond_e
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;

    invoke-virtual {v0}, Landroidx/customview/widget/ViewDragHelper;->cancel()V

    .line 155
    :cond_13
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;

    invoke-virtual {v0, p1}, Landroidx/customview/widget/ViewDragHelper;->shouldInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mGestureDetectorCompat:Landroidx/core/view/GestureDetectorCompat;

    invoke-virtual {v0, p1}, Landroidx/core/view/GestureDetectorCompat;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_24

    goto :goto_25

    :cond_24
    const/4 v1, 0x0

    :goto_25
    return v1
.end method

.method protected onLayout(ZIIII)V
    .registers 9

    .line 335
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    iget-object p2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomLp:Landroid/view/ViewGroup$MarginLayoutParams;

    iget p2, p2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr p1, p2

    iget-object p2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomLp:Landroid/view/ViewGroup$MarginLayoutParams;

    iget p2, p2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    add-int/2addr p1, p2

    iput p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mDragRange:I

    .line 337
    invoke-virtual {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getPaddingTop()I

    move-result p1

    iget-object p2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopLp:Landroid/view/ViewGroup$MarginLayoutParams;

    iget p2, p2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    add-int/2addr p1, p2

    .line 338
    iget-object p2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopView:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    add-int/2addr p2, p1

    .line 339
    iget p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopLeft:I

    iget-object p5, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopView:Landroid/view/View;

    invoke-virtual {p5}, Landroid/view/View;->getMeasuredWidth()I

    move-result p5

    add-int/2addr p3, p5

    .line 341
    invoke-virtual {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getPaddingTop()I

    move-result p5

    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomLp:Landroid/view/ViewGroup$MarginLayoutParams;

    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    add-int/2addr p5, v0

    .line 342
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    add-int/2addr v0, p5

    .line 346
    iget-object v1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mSwipeDirection:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    sget-object v2, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;->Left:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    if-ne v1, v2, :cond_89

    .line 349
    iget-object v1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomModel:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;

    sget-object v2, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;->LayDown:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;

    if-ne v1, v2, :cond_5a

    .line 352
    invoke-virtual {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getPaddingRight()I

    move-result v1

    sub-int/2addr p4, v1

    iget-object v1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomLp:Landroid/view/ViewGroup$MarginLayoutParams;

    iget v1, v1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    sub-int/2addr p4, v1

    .line 353
    iget-object v1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    sub-int v1, p4, v1

    goto :goto_b8

    .line 358
    :cond_5a
    iget v1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopLeft:I

    iget-object v2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopLp:Landroid/view/ViewGroup$MarginLayoutParams;

    iget v2, v2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    add-int/2addr v1, v2

    iget-object v2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomLp:Landroid/view/ViewGroup$MarginLayoutParams;

    iget v2, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr v1, v2

    .line 361
    invoke-virtual {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getPaddingRight()I

    move-result v2

    sub-int/2addr p4, v2

    iget-object v2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    sub-int/2addr p4, v2

    iget-object v2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomLp:Landroid/view/ViewGroup$MarginLayoutParams;

    iget v2, v2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    sub-int/2addr p4, v2

    .line 363
    invoke-static {v1, p4}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 365
    iget-object p4, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomView:Landroid/view/View;

    invoke-virtual {p4}, Landroid/view/View;->getMeasuredWidth()I

    move-result p4

    goto :goto_b7

    .line 370
    :cond_89
    iget-object p4, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomModel:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;

    sget-object v1, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;->LayDown:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;

    if-ne p4, v1, :cond_9f

    .line 373
    invoke-virtual {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getPaddingLeft()I

    move-result p4

    iget-object v1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomLp:Landroid/view/ViewGroup$MarginLayoutParams;

    iget v1, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr v1, p4

    .line 374
    iget-object p4, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomView:Landroid/view/View;

    invoke-virtual {p4}, Landroid/view/View;->getMeasuredWidth()I

    move-result p4

    goto :goto_b7

    .line 379
    :cond_9f
    iget p4, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopLeft:I

    iget v1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mDragRange:I

    sub-int/2addr p4, v1

    .line 381
    invoke-virtual {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getPaddingLeft()I

    move-result v1

    iget-object v2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomLp:Landroid/view/ViewGroup$MarginLayoutParams;

    iget v2, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr v1, v2

    .line 383
    invoke-static {v1, p4}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 385
    iget-object p4, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomView:Landroid/view/View;

    invoke-virtual {p4}, Landroid/view/View;->getMeasuredWidth()I

    move-result p4

    :goto_b7
    add-int/2addr p4, v1

    .line 389
    :goto_b8
    iget-object v2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mBottomView:Landroid/view/View;

    invoke-virtual {v2, v1, p5, p4, v0}, Landroid/view/View;->layout(IIII)V

    .line 390
    iget-object p4, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopView:Landroid/view/View;

    iget p5, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mTopLeft:I

    invoke-virtual {p4, p5, p1, p3, p2}, Landroid/view/View;->layout(IIII)V

    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
    .registers 4

    .line 517
    instance-of v0, p1, Landroid/os/Bundle;

    if-eqz v0, :cond_25

    .line 518
    check-cast p1, Landroid/os/Bundle;

    const-string v0, "status_open_close"

    .line 519
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    sget-object v1, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Opened:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    invoke-virtual {v1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->ordinal()I

    move-result v1

    if-ne v0, v1, :cond_18

    .line 520
    invoke-virtual {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->open()V

    goto :goto_1b

    .line 522
    :cond_18
    invoke-virtual {p0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->close()V

    :goto_1b
    const-string v0, "instance_status"

    .line 524
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    goto :goto_28

    .line 526
    :cond_25
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    :goto_28
    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
    .registers 4

    .line 509
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 510
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v1

    const-string v2, "instance_status"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 511
    iget-object v1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mCurrentStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    invoke-virtual {v1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->ordinal()I

    move-result v1

    const-string v2, "status_open_close"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3

    .line 328
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;

    invoke-virtual {v0, p1}, Landroidx/customview/widget/ViewDragHelper;->processTouchEvent(Landroid/view/MotionEvent;)V

    .line 329
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mGestureDetectorCompat:Landroidx/core/view/GestureDetectorCompat;

    invoke-virtual {v0, p1}, Landroidx/core/view/GestureDetectorCompat;->onTouchEvent(Landroid/view/MotionEvent;)Z

    const/4 p1, 0x1

    return p1
.end method

.method public open()V
    .registers 2

    .line 413
    sget-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Moving:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    iput-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mPreStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    const/4 v0, 0x1

    .line 414
    invoke-direct {p0, v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->slideTo(I)V

    return-void
.end method

.method public openWithAnim()V
    .registers 2

    .line 397
    sget-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Moving:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    iput-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mPreStatus:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    const/4 v0, 0x1

    .line 398
    invoke-direct {p0, v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->smoothSlideTo(I)V

    return-void
.end method

.method public setDelegate(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BGASwipeItemLayoutDelegate;)V
    .registers 2

    .line 120
    iput-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mDelegate:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BGASwipeItemLayoutDelegate;

    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .registers 2

    .line 160
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 161
    iput-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mOnClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    .registers 2

    .line 166
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 167
    iput-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mOnLongClickListener:Landroid/view/View$OnLongClickListener;

    return-void
.end method

.method public setSwipeAble(Z)V
    .registers 2

    .line 124
    iput-boolean p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->mSwipeable:Z

    return-void
.end method
