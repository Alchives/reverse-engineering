.class public abstract Lzrc/widget/ZrcAbsListView;
.super Lzrc/widget/ZrcAdapterView;
.source "ZrcAbsListView.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnTouchModeChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lzrc/widget/ZrcAbsListView$RecycleBin;,
        Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;,
        Lzrc/widget/ZrcAbsListView$FlingRunnable;,
        Lzrc/widget/ZrcAbsListView$CheckForLongPress;,
        Lzrc/widget/ZrcAbsListView$CheckForTap;,
        Lzrc/widget/ZrcAbsListView$PerformClick;,
        Lzrc/widget/ZrcAbsListView$WindowRunnnable;,
        Lzrc/widget/ZrcAbsListView$LayoutParams;,
        Lzrc/widget/ZrcAbsListView$SavedState;,
        Lzrc/widget/ZrcAbsListView$RecyclerListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lzrc/widget/ZrcAdapterView<",
        "Landroid/widget/ListAdapter;",
        ">;",
        "Landroid/view/ViewTreeObserver$OnTouchModeChangeListener;"
    }
.end annotation


# static fields
.field private static final INVALID_POINTER:I = -0x1

.field static final LAYOUT_FORCE_BOTTOM:I = 0x3

.field static final LAYOUT_FORCE_TOP:I = 0x1

.field static final LAYOUT_NORMAL:I = 0x0

.field public static final NOTHING:[I

.field static final TOUCH_MODE_DONE_WAITING:I = 0x2

.field static final TOUCH_MODE_DOWN:I = 0x0

.field static final TOUCH_MODE_FLING:I = 0x4

.field static final TOUCH_MODE_INVALID:I = -0x2

.field private static final TOUCH_MODE_OFF:I = 0x1

.field private static final TOUCH_MODE_ON:I = 0x0

.field static final TOUCH_MODE_RESCROLL:I = 0x5

.field static final TOUCH_MODE_REST:I = -0x1

.field static final TOUCH_MODE_SCROLL:I = 0x3

.field static final TOUCH_MODE_TAP:I = 0x1

.field private static final TOUCH_MODE_UNKNOWN:I = -0x1

.field public static final TRANSCRIPT_MODE_ALWAYS_SCROLL:I = 0x2

.field public static final TRANSCRIPT_MODE_DISABLED:I = 0x0

.field public static final TRANSCRIPT_MODE_NORMAL:I = 0x1


# instance fields
.field private isLoadMoreOn:Z

.field private isLoadingMore:Z

.field private isRefreshing:Z

.field private mActivePointerId:I

.field mAdapter:Landroid/widget/ListAdapter;

.field mAdapterHasStableIds:Z

.field private mCacheColorHint:I

.field mCachingActive:Z

.field mCachingStarted:Z

.field private mClearScrollingCache:Ljava/lang/Runnable;

.field mDataSetObserver:Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;

.field protected mDensity:F

.field mDrawSelectorOnTop:Z

.field protected mFirstTopOffset:I

.field private mFlingRunnable:Lzrc/widget/ZrcAbsListView$FlingRunnable;

.field protected mIsAttached:Z

.field private mIsChildViewEnabled:Z

.field final mIsScrap:[Z

.field protected mLastBottomOffset:I

.field private mLastScrollState:I

.field private mLastTouchMode:I

.field mLastY:I

.field mLayoutMode:I

.field mListPadding:Landroid/graphics/Rect;

.field private mLongPressRunnable:Ljava/lang/Runnable;

.field private mMaximumVelocity:I

.field private mMinimumVelocity:I

.field mMotionCorrection:I

.field mMotionPosition:I

.field mMotionX:I

.field mMotionY:I

.field private mOnScrollListener:Lzrc/widget/ZrcListView$OnScrollListener;

.field private mPendingCheckForLongPress:Lzrc/widget/ZrcAbsListView$CheckForLongPress;

.field private mPendingCheckForTap:Ljava/lang/Runnable;

.field private mPerformClick:Lzrc/widget/ZrcAbsListView$PerformClick;

.field mPositionScrollAfterLayout:Ljava/lang/Runnable;

.field final mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

.field private mResetRunnable:Ljava/lang/Runnable;

.field mScrollDown:Landroid/view/View;

.field private mScrollState:I

.field mScrollUp:Landroid/view/View;

.field mScrollingCacheEnabled:Z

.field mSelector:Landroid/graphics/drawable/Drawable;

.field mSelectorPosition:I

.field mSelectorRect:Landroid/graphics/Rect;

.field private mSmoothScrollbarEnabled:Z

.field private mTouchFrame:Landroid/graphics/Rect;

.field mTouchMode:I

.field private mTouchModeReset:Ljava/lang/Runnable;

.field private mTouchSlop:I

.field private mTranscriptMode:I

.field private mVelocityScale:F

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.field private mVerticalScrollFactor:F

.field mWidthMeasureSpec:I

.field private mZrcFooter:Lzrc/widget/Footable;

.field private mZrcHeader:Lzrc/widget/Headable;

.field private onLoadMoreStart:Lzrc/widget/ZrcListView$OnStartListener;

.field private onRefreshStart:Lzrc/widget/ZrcListView$OnStartListener;

.field private onScrollStateListener:Lzrc/widget/ZrcListView$OnScrollStateListener;

.field protected showHeader:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    aput v1, v0, v1

    .line 48
    sput-object v0, Lzrc/widget/ZrcAbsListView;->NOTHING:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    .line 132
    invoke-direct {p0, p1}, Lzrc/widget/ZrcAdapterView;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    .line 51
    iput p1, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    const/4 v0, 0x0

    .line 59
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mLayoutMode:I

    .line 63
    iput p1, p0, Lzrc/widget/ZrcAbsListView;->mLastTouchMode:I

    .line 67
    iput p1, p0, Lzrc/widget/ZrcAbsListView;->mActivePointerId:I

    .line 68
    new-instance v1, Lzrc/widget/ZrcAbsListView$RecycleBin;

    invoke-direct {v1, p0}, Lzrc/widget/ZrcAbsListView$RecycleBin;-><init>(Lzrc/widget/ZrcAbsListView;)V

    iput-object v1, p0, Lzrc/widget/ZrcAbsListView;->mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

    const/4 v1, 0x1

    new-array v2, v1, [Z

    .line 69
    iput-object v2, p0, Lzrc/widget/ZrcAbsListView;->mIsScrap:[Z

    .line 71
    iput-boolean v0, p0, Lzrc/widget/ZrcAbsListView;->showHeader:Z

    .line 72
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mFirstTopOffset:I

    .line 73
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mLastBottomOffset:I

    const/4 v2, 0x0

    .line 74
    iput v2, p0, Lzrc/widget/ZrcAbsListView;->mDensity:F

    .line 78
    iput-boolean v0, p0, Lzrc/widget/ZrcAbsListView;->mDrawSelectorOnTop:Z

    .line 80
    iput p1, p0, Lzrc/widget/ZrcAbsListView;->mSelectorPosition:I

    .line 81
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lzrc/widget/ZrcAbsListView;->mSelectorRect:Landroid/graphics/Rect;

    .line 82
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lzrc/widget/ZrcAbsListView;->mListPadding:Landroid/graphics/Rect;

    .line 83
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mWidthMeasureSpec:I

    .line 99
    iput-boolean v1, p0, Lzrc/widget/ZrcAbsListView;->mSmoothScrollbarEnabled:Z

    .line 107
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mLastScrollState:I

    const/high16 p1, 0x3f800000    # 1.0f

    .line 111
    iput p1, p0, Lzrc/widget/ZrcAbsListView;->mVelocityScale:F

    .line 117
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mScrollState:I

    .line 118
    iput-boolean v0, p0, Lzrc/widget/ZrcAbsListView;->isLoadingMore:Z

    .line 119
    iput-boolean v0, p0, Lzrc/widget/ZrcAbsListView;->isLoadMoreOn:Z

    .line 120
    iput-boolean v0, p0, Lzrc/widget/ZrcAbsListView;->isRefreshing:Z

    .line 123
    new-instance p1, Lzrc/widget/ZrcAbsListView$1;

    invoke-direct {p1, p0}, Lzrc/widget/ZrcAbsListView$1;-><init>(Lzrc/widget/ZrcAbsListView;)V

    iput-object p1, p0, Lzrc/widget/ZrcAbsListView;->mResetRunnable:Ljava/lang/Runnable;

    .line 133
    invoke-direct {p0}, Lzrc/widget/ZrcAbsListView;->initAbsListView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const v0, 0x101006a

    .line 137
    invoke-direct {p0, p1, p2, v0}, Lzrc/widget/ZrcAbsListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 8

    .line 141
    invoke-direct {p0, p1, p2, p3}, Lzrc/widget/ZrcAdapterView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, -0x1

    .line 51
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    const/4 v1, 0x0

    .line 59
    iput v1, p0, Lzrc/widget/ZrcAbsListView;->mLayoutMode:I

    .line 63
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mLastTouchMode:I

    .line 67
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mActivePointerId:I

    .line 68
    new-instance v2, Lzrc/widget/ZrcAbsListView$RecycleBin;

    invoke-direct {v2, p0}, Lzrc/widget/ZrcAbsListView$RecycleBin;-><init>(Lzrc/widget/ZrcAbsListView;)V

    iput-object v2, p0, Lzrc/widget/ZrcAbsListView;->mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

    const/4 v2, 0x1

    new-array v3, v2, [Z

    .line 69
    iput-object v3, p0, Lzrc/widget/ZrcAbsListView;->mIsScrap:[Z

    .line 71
    iput-boolean v1, p0, Lzrc/widget/ZrcAbsListView;->showHeader:Z

    .line 72
    iput v1, p0, Lzrc/widget/ZrcAbsListView;->mFirstTopOffset:I

    .line 73
    iput v1, p0, Lzrc/widget/ZrcAbsListView;->mLastBottomOffset:I

    const/4 v3, 0x0

    .line 74
    iput v3, p0, Lzrc/widget/ZrcAbsListView;->mDensity:F

    .line 78
    iput-boolean v1, p0, Lzrc/widget/ZrcAbsListView;->mDrawSelectorOnTop:Z

    .line 80
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mSelectorPosition:I

    .line 81
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lzrc/widget/ZrcAbsListView;->mSelectorRect:Landroid/graphics/Rect;

    .line 82
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lzrc/widget/ZrcAbsListView;->mListPadding:Landroid/graphics/Rect;

    .line 83
    iput v1, p0, Lzrc/widget/ZrcAbsListView;->mWidthMeasureSpec:I

    .line 99
    iput-boolean v2, p0, Lzrc/widget/ZrcAbsListView;->mSmoothScrollbarEnabled:Z

    .line 107
    iput v1, p0, Lzrc/widget/ZrcAbsListView;->mLastScrollState:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 111
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mVelocityScale:F

    .line 117
    iput v1, p0, Lzrc/widget/ZrcAbsListView;->mScrollState:I

    .line 118
    iput-boolean v1, p0, Lzrc/widget/ZrcAbsListView;->isLoadingMore:Z

    .line 119
    iput-boolean v1, p0, Lzrc/widget/ZrcAbsListView;->isLoadMoreOn:Z

    .line 120
    iput-boolean v1, p0, Lzrc/widget/ZrcAbsListView;->isRefreshing:Z

    .line 123
    new-instance v0, Lzrc/widget/ZrcAbsListView$1;

    invoke-direct {v0, p0}, Lzrc/widget/ZrcAbsListView$1;-><init>(Lzrc/widget/ZrcAbsListView;)V

    iput-object v0, p0, Lzrc/widget/ZrcAbsListView;->mResetRunnable:Ljava/lang/Runnable;

    .line 142
    invoke-direct {p0}, Lzrc/widget/ZrcAbsListView;->initAbsListView()V

    .line 143
    sget-object v0, Lcom/leaone/btcontrol/zrclistview/R$styleable;->ZrcAbsListView:[I

    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 145
    sget p2, Lcom/leaone/btcontrol/zrclistview/R$styleable;->ZrcAbsListView_android_listSelector:I

    .line 146
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    if-eqz p2, :cond_61

    .line 148
    invoke-virtual {p0, p2}, Lzrc/widget/ZrcAbsListView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    .line 150
    :cond_61
    sget p2, Lcom/leaone/btcontrol/zrclistview/R$styleable;->ZrcAbsListView_android_drawSelectorOnTop:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lzrc/widget/ZrcAbsListView;->mDrawSelectorOnTop:Z

    .line 152
    sget p2, Lcom/leaone/btcontrol/zrclistview/R$styleable;->ZrcAbsListView_android_scrollingCache:I

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    .line 154
    invoke-virtual {p0, p2}, Lzrc/widget/ZrcAbsListView;->setScrollingCacheEnabled(Z)V

    .line 155
    sget p2, Lcom/leaone/btcontrol/zrclistview/R$styleable;->ZrcAbsListView_android_transcriptMode:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    .line 158
    invoke-virtual {p0, p2}, Lzrc/widget/ZrcAbsListView;->setTranscriptMode(I)V

    .line 159
    sget p2, Lcom/leaone/btcontrol/zrclistview/R$styleable;->ZrcAbsListView_android_cacheColorHint:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    .line 161
    invoke-virtual {p0, p2}, Lzrc/widget/ZrcAbsListView;->setCacheColorHint(I)V

    .line 162
    sget p2, Lcom/leaone/btcontrol/zrclistview/R$styleable;->ZrcAbsListView_android_smoothScrollbar:I

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    .line 164
    invoke-virtual {p0, p2}, Lzrc/widget/ZrcAbsListView;->setSmoothScrollbarEnabled(Z)V

    .line 165
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method static synthetic access$000(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/Headable;
    .registers 1

    .line 43
    iget-object p0, p0, Lzrc/widget/ZrcAbsListView;->mZrcHeader:Lzrc/widget/Headable;

    return-object p0
.end method

.method static synthetic access$1000(Lzrc/widget/ZrcAbsListView;)Ljava/lang/Runnable;
    .registers 1

    .line 43
    iget-object p0, p0, Lzrc/widget/ZrcAbsListView;->mResetRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1300(Lzrc/widget/ZrcAbsListView;)I
    .registers 1

    .line 43
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getWindowAttachCount()I

    move-result p0

    return p0
.end method

.method static synthetic access$1400(Lzrc/widget/ZrcAbsListView;)I
    .registers 1

    .line 43
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getWindowAttachCount()I

    move-result p0

    return p0
.end method

.method static synthetic access$1600(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/ZrcAbsListView$CheckForLongPress;
    .registers 1

    .line 43
    iget-object p0, p0, Lzrc/widget/ZrcAbsListView;->mPendingCheckForLongPress:Lzrc/widget/ZrcAbsListView$CheckForLongPress;

    return-object p0
.end method

.method static synthetic access$1602(Lzrc/widget/ZrcAbsListView;Lzrc/widget/ZrcAbsListView$CheckForLongPress;)Lzrc/widget/ZrcAbsListView$CheckForLongPress;
    .registers 2

    .line 43
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView;->mPendingCheckForLongPress:Lzrc/widget/ZrcAbsListView$CheckForLongPress;

    return-object p1
.end method

.method static synthetic access$1800(Lzrc/widget/ZrcAbsListView;)V
    .registers 1

    .line 43
    invoke-direct {p0}, Lzrc/widget/ZrcAbsListView;->clearScrollingCache()V

    return-void
.end method

.method static synthetic access$1900(Lzrc/widget/ZrcAbsListView;)Z
    .registers 1

    .line 43
    iget-boolean p0, p0, Lzrc/widget/ZrcAbsListView;->isLoadingMore:Z

    return p0
.end method

.method static synthetic access$1902(Lzrc/widget/ZrcAbsListView;Z)Z
    .registers 2

    .line 43
    iput-boolean p1, p0, Lzrc/widget/ZrcAbsListView;->isLoadingMore:Z

    return p1
.end method

.method static synthetic access$2000(Lzrc/widget/ZrcAbsListView;)Z
    .registers 1

    .line 43
    iget-boolean p0, p0, Lzrc/widget/ZrcAbsListView;->isLoadMoreOn:Z

    return p0
.end method

.method static synthetic access$2100(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/ZrcListView$OnStartListener;
    .registers 1

    .line 43
    iget-object p0, p0, Lzrc/widget/ZrcAbsListView;->onLoadMoreStart:Lzrc/widget/ZrcListView$OnStartListener;

    return-object p0
.end method

.method static synthetic access$2200(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/Footable;
    .registers 1

    .line 43
    iget-object p0, p0, Lzrc/widget/ZrcAbsListView;->mZrcFooter:Lzrc/widget/Footable;

    return-object p0
.end method

.method static synthetic access$2300(Lzrc/widget/ZrcAbsListView;Landroid/view/View;Z)V
    .registers 3

    .line 43
    invoke-virtual {p0, p1, p2}, Lzrc/widget/ZrcAbsListView;->removeDetachedView(Landroid/view/View;Z)V

    return-void
.end method

.method static synthetic access$2400(Lzrc/widget/ZrcAbsListView;Landroid/view/View;Z)V
    .registers 3

    .line 43
    invoke-virtual {p0, p1, p2}, Lzrc/widget/ZrcAbsListView;->removeDetachedView(Landroid/view/View;Z)V

    return-void
.end method

.method static synthetic access$2500(Lzrc/widget/ZrcAbsListView;Landroid/view/View;Z)V
    .registers 3

    .line 43
    invoke-virtual {p0, p1, p2}, Lzrc/widget/ZrcAbsListView;->removeDetachedView(Landroid/view/View;Z)V

    return-void
.end method

.method static synthetic access$2600(Lzrc/widget/ZrcAbsListView;Landroid/view/View;Z)V
    .registers 3

    .line 43
    invoke-virtual {p0, p1, p2}, Lzrc/widget/ZrcAbsListView;->removeDetachedView(Landroid/view/View;Z)V

    return-void
.end method

.method static synthetic access$2700(Lzrc/widget/ZrcAbsListView;Landroid/view/View;Z)V
    .registers 3

    .line 43
    invoke-virtual {p0, p1, p2}, Lzrc/widget/ZrcAbsListView;->removeDetachedView(Landroid/view/View;Z)V

    return-void
.end method

.method static synthetic access$302(Lzrc/widget/ZrcAbsListView;Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .registers 2

    .line 43
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView;->mTouchModeReset:Ljava/lang/Runnable;

    return-object p1
.end method

.method static synthetic access$400(Lzrc/widget/ZrcAbsListView;Z)V
    .registers 2

    .line 43
    invoke-virtual {p0, p1}, Lzrc/widget/ZrcAbsListView;->setChildrenDrawnWithCacheEnabled(Z)V

    return-void
.end method

.method static synthetic access$500(Lzrc/widget/ZrcAbsListView;Z)V
    .registers 2

    .line 43
    invoke-virtual {p0, p1}, Lzrc/widget/ZrcAbsListView;->setChildrenDrawingCacheEnabled(Z)V

    return-void
.end method

.method static synthetic access$700(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/ZrcListView$OnStartListener;
    .registers 1

    .line 43
    iget-object p0, p0, Lzrc/widget/ZrcAbsListView;->onRefreshStart:Lzrc/widget/ZrcListView$OnStartListener;

    return-object p0
.end method

.method static synthetic access$800(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/ZrcAbsListView$FlingRunnable;
    .registers 1

    .line 43
    iget-object p0, p0, Lzrc/widget/ZrcAbsListView;->mFlingRunnable:Lzrc/widget/ZrcAbsListView$FlingRunnable;

    return-object p0
.end method

.method static synthetic access$802(Lzrc/widget/ZrcAbsListView;Lzrc/widget/ZrcAbsListView$FlingRunnable;)Lzrc/widget/ZrcAbsListView$FlingRunnable;
    .registers 2

    .line 43
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView;->mFlingRunnable:Lzrc/widget/ZrcAbsListView$FlingRunnable;

    return-object p1
.end method

.method static synthetic access$900(Lzrc/widget/ZrcAbsListView;)Z
    .registers 1

    .line 43
    iget-boolean p0, p0, Lzrc/widget/ZrcAbsListView;->isRefreshing:Z

    return p0
.end method

.method static synthetic access$902(Lzrc/widget/ZrcAbsListView;Z)Z
    .registers 2

    .line 43
    iput-boolean p1, p0, Lzrc/widget/ZrcAbsListView;->isRefreshing:Z

    return p1
.end method

.method private clearScrollingCache()V
    .registers 2

    .line 1390
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->isSupportHardwareAccelerated()Z

    move-result v0

    if-nez v0, :cond_16

    .line 1391
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mClearScrollingCache:Ljava/lang/Runnable;

    if-nez v0, :cond_11

    .line 1392
    new-instance v0, Lzrc/widget/ZrcAbsListView$3;

    invoke-direct {v0, p0}, Lzrc/widget/ZrcAbsListView$3;-><init>(Lzrc/widget/ZrcAbsListView;)V

    iput-object v0, p0, Lzrc/widget/ZrcAbsListView;->mClearScrollingCache:Ljava/lang/Runnable;

    .line 1408
    :cond_11
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mClearScrollingCache:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lzrc/widget/ZrcAbsListView;->post(Ljava/lang/Runnable;)Z

    :cond_16
    return-void
.end method

.method private createScrollingCache()V
    .registers 2

    .line 1380
    iget-boolean v0, p0, Lzrc/widget/ZrcAbsListView;->mScrollingCacheEnabled:Z

    if-eqz v0, :cond_19

    iget-boolean v0, p0, Lzrc/widget/ZrcAbsListView;->mCachingStarted:Z

    if-nez v0, :cond_19

    .line 1381
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->isSupportHardwareAccelerated()Z

    move-result v0

    if-nez v0, :cond_19

    const/4 v0, 0x1

    .line 1382
    invoke-virtual {p0, v0}, Lzrc/widget/ZrcAbsListView;->setChildrenDrawnWithCacheEnabled(Z)V

    .line 1383
    invoke-virtual {p0, v0}, Lzrc/widget/ZrcAbsListView;->setChildrenDrawingCacheEnabled(Z)V

    .line 1384
    iput-boolean v0, p0, Lzrc/widget/ZrcAbsListView;->mCachingActive:Z

    iput-boolean v0, p0, Lzrc/widget/ZrcAbsListView;->mCachingStarted:Z

    :cond_19
    return-void
.end method

.method private drawSelector(Landroid/graphics/Canvas;)V
    .registers 4

    .line 645
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mSelectorRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_12

    .line 646
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mSelector:Landroid/graphics/drawable/Drawable;

    .line 647
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView;->mSelectorRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 648
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_12
    return-void
.end method

.method static getDistance(Landroid/graphics/Rect;Landroid/graphics/Rect;I)I
    .registers 6

    const/4 v0, 0x1

    const/4 v1, 0x2

    if-eq p2, v0, :cond_70

    if-eq p2, v1, :cond_70

    const/16 v0, 0x11

    if-eq p2, v0, :cond_5c

    const/16 v0, 0x21

    if-eq p2, v0, :cond_47

    const/16 v0, 0x42

    if-eq p2, v0, :cond_33

    const/16 v0, 0x82

    if-ne p2, v0, :cond_2b

    .line 179
    iget p2, p0, Landroid/graphics/Rect;->left:I

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v0

    div-int/2addr v0, v1

    add-int/2addr p2, v0

    .line 180
    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    .line 181
    iget v0, p1, Landroid/graphics/Rect;->left:I

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v2

    div-int/2addr v2, v1

    add-int/2addr v0, v2

    .line 182
    iget p1, p1, Landroid/graphics/Rect;->top:I

    goto :goto_90

    .line 204
    :cond_2b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT, FOCUS_FORWARD, FOCUS_BACKWARD}."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 173
    :cond_33
    iget p2, p0, Landroid/graphics/Rect;->right:I

    .line 174
    iget v0, p0, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    div-int/2addr p0, v1

    add-int/2addr p0, v0

    .line 175
    iget v0, p1, Landroid/graphics/Rect;->left:I

    .line 176
    iget v2, p1, Landroid/graphics/Rect;->top:I

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    div-int/2addr p1, v1

    goto :goto_8f

    .line 191
    :cond_47
    iget p2, p0, Landroid/graphics/Rect;->left:I

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v0

    div-int/2addr v0, v1

    add-int/2addr p2, v0

    .line 192
    iget p0, p0, Landroid/graphics/Rect;->top:I

    .line 193
    iget v0, p1, Landroid/graphics/Rect;->left:I

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v2

    div-int/2addr v2, v1

    add-int/2addr v0, v2

    .line 194
    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    goto :goto_90

    .line 185
    :cond_5c
    iget p2, p0, Landroid/graphics/Rect;->left:I

    .line 186
    iget v0, p0, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    div-int/2addr p0, v1

    add-int/2addr p0, v0

    .line 187
    iget v0, p1, Landroid/graphics/Rect;->right:I

    .line 188
    iget v2, p1, Landroid/graphics/Rect;->top:I

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    div-int/2addr p1, v1

    goto :goto_8f

    .line 198
    :cond_70
    iget p2, p0, Landroid/graphics/Rect;->right:I

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v0

    div-int/2addr v0, v1

    add-int/2addr p2, v0

    .line 199
    iget v0, p0, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    div-int/2addr p0, v1

    add-int/2addr p0, v0

    .line 200
    iget v0, p1, Landroid/graphics/Rect;->left:I

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v2

    div-int/2addr v2, v1

    add-int/2addr v0, v2

    .line 201
    iget v2, p1, Landroid/graphics/Rect;->top:I

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    div-int/2addr p1, v1

    :goto_8f
    add-int/2addr p1, v2

    :goto_90
    sub-int/2addr v0, p2

    sub-int/2addr p1, p0

    mul-int p1, p1, p1

    mul-int v0, v0, v0

    add-int/2addr p1, v0

    return p1
.end method

.method private initAbsListView()V
    .registers 3

    const/4 v0, 0x1

    .line 231
    invoke-virtual {p0, v0}, Lzrc/widget/ZrcAbsListView;->setClickable(Z)V

    .line 232
    invoke-virtual {p0, v0}, Lzrc/widget/ZrcAbsListView;->setFocusableInTouchMode(Z)V

    const/4 v1, 0x0

    .line 233
    invoke-virtual {p0, v1}, Lzrc/widget/ZrcAbsListView;->setWillNotDraw(Z)V

    .line 234
    invoke-virtual {p0, v1}, Lzrc/widget/ZrcAbsListView;->setAlwaysDrawnWithCacheEnabled(Z)V

    .line 235
    invoke-virtual {p0, v0}, Lzrc/widget/ZrcAbsListView;->setScrollingCacheEnabled(Z)V

    .line 237
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    .line 238
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    iput v1, p0, Lzrc/widget/ZrcAbsListView;->mTouchSlop:I

    .line 239
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result v1

    iput v1, p0, Lzrc/widget/ZrcAbsListView;->mMinimumVelocity:I

    .line 240
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result v0

    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mMaximumVelocity:I

    .line 241
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mDensity:F

    return-void
.end method

.method private initOrResetVelocityTracker()V
    .registers 2

    .line 1201
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_b

    .line 1202
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lzrc/widget/ZrcAbsListView;->mVelocityTracker:Landroid/view/VelocityTracker;

    goto :goto_e

    .line 1204
    :cond_b
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->clear()V

    :goto_e
    return-void
.end method

.method private initVelocityTrackerIfNotExists()V
    .registers 2

    .line 1209
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_a

    .line 1210
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lzrc/widget/ZrcAbsListView;->mVelocityTracker:Landroid/view/VelocityTracker;

    :cond_a
    return-void
.end method

.method private onSecondaryPointerUp(Landroid/view/MotionEvent;)V
    .registers 5

    .line 1298
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const v1, 0xff00

    and-int/2addr v0, v1

    shr-int/lit8 v0, v0, 0x8

    .line 1299
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    .line 1300
    iget v2, p0, Lzrc/widget/ZrcAbsListView;->mActivePointerId:I

    if-ne v1, v2, :cond_2e

    const/4 v1, 0x0

    if-nez v0, :cond_17

    const/4 v0, 0x1

    goto :goto_18

    :cond_17
    const/4 v0, 0x0

    .line 1302
    :goto_18
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    float-to-int v2, v2

    iput v2, p0, Lzrc/widget/ZrcAbsListView;->mMotionX:I

    .line 1303
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    float-to-int v2, v2

    iput v2, p0, Lzrc/widget/ZrcAbsListView;->mMotionY:I

    .line 1304
    iput v1, p0, Lzrc/widget/ZrcAbsListView;->mMotionCorrection:I

    .line 1305
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lzrc/widget/ZrcAbsListView;->mActivePointerId:I

    :cond_2e
    return-void
.end method

.method private onTouchCancel()V
    .registers 5

    const/4 v0, -0x1

    .line 1138
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    const/4 v1, 0x0

    .line 1139
    invoke-virtual {p0, v1}, Lzrc/widget/ZrcAbsListView;->setPressed(Z)V

    .line 1140
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result v2

    if-nez v2, :cond_f

    const/4 v2, 0x0

    goto :goto_18

    :cond_f
    iget v2, p0, Lzrc/widget/ZrcAbsListView;->mMotionPosition:I

    iget v3, p0, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    sub-int/2addr v2, v3

    .line 1141
    invoke-virtual {p0, v2}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    :goto_18
    if-eqz v2, :cond_1d

    .line 1143
    invoke-virtual {v2, v1}, Landroid/view/View;->setPressed(Z)V

    .line 1145
    :cond_1d
    invoke-direct {p0}, Lzrc/widget/ZrcAbsListView;->clearScrollingCache()V

    .line 1146
    invoke-direct {p0}, Lzrc/widget/ZrcAbsListView;->recycleVelocityTracker()V

    .line 1147
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mSelectorPosition:I

    .line 1148
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->invalidate()V

    .line 1149
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mActivePointerId:I

    .line 1150
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->scrollToAdjustViewsUpOrDown()V

    return-void
.end method

.method private onTouchDown(Landroid/view/MotionEvent;)V
    .registers 8

    const/4 v0, 0x0

    .line 978
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    iput v1, p0, Lzrc/widget/ZrcAbsListView;->mActivePointerId:I

    .line 979
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    .line 980
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    .line 981
    invoke-virtual {p0, v1, p1}, Lzrc/widget/ZrcAbsListView;->pointToPosition(II)I

    move-result v2

    .line 982
    iget-boolean v3, p0, Lzrc/widget/ZrcAbsListView;->mDataChanged:Z

    if-nez v3, :cond_69

    .line 983
    iget v3, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    const/4 v4, 0x4

    const/4 v5, 0x3

    if-eq v3, v4, :cond_55

    const/4 v4, 0x5

    if-ne v3, v4, :cond_23

    goto :goto_55

    :cond_23
    if-ltz v2, :cond_49

    .line 991
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v3

    check-cast v3, Landroid/widget/ListAdapter;

    invoke-interface {v3, v2}, Landroid/widget/ListAdapter;->isEnabled(I)Z

    move-result v3

    if-eqz v3, :cond_49

    .line 992
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    .line 993
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mPendingCheckForTap:Ljava/lang/Runnable;

    if-nez v0, :cond_3e

    .line 994
    new-instance v0, Lzrc/widget/ZrcAbsListView$CheckForTap;

    invoke-direct {v0, p0}, Lzrc/widget/ZrcAbsListView$CheckForTap;-><init>(Lzrc/widget/ZrcAbsListView;)V

    iput-object v0, p0, Lzrc/widget/ZrcAbsListView;->mPendingCheckForTap:Ljava/lang/Runnable;

    .line 996
    :cond_3e
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mPendingCheckForTap:Ljava/lang/Runnable;

    .line 997
    invoke-static {}, Landroid/view/ViewConfiguration;->getTapTimeout()I

    move-result v3

    int-to-long v3, v3

    .line 996
    invoke-virtual {p0, v0, v3, v4}, Lzrc/widget/ZrcAbsListView;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_69

    .line 999
    :cond_49
    invoke-direct {p0}, Lzrc/widget/ZrcAbsListView;->createScrollingCache()V

    .line 1000
    iput v5, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    .line 1001
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mMotionCorrection:I

    .line 1002
    invoke-virtual {p0, p1}, Lzrc/widget/ZrcAbsListView;->findMotionRow(I)I

    move-result v2

    goto :goto_69

    .line 985
    :cond_55
    :goto_55
    invoke-direct {p0}, Lzrc/widget/ZrcAbsListView;->createScrollingCache()V

    .line 986
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView;->mFlingRunnable:Lzrc/widget/ZrcAbsListView$FlingRunnable;

    invoke-static {v2}, Lzrc/widget/ZrcAbsListView$FlingRunnable;->access$100(Lzrc/widget/ZrcAbsListView$FlingRunnable;)Landroid/widget/Scroller;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Scroller;->abortAnimation()V

    .line 987
    iput v5, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    .line 988
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mMotionCorrection:I

    .line 989
    invoke-virtual {p0, p1}, Lzrc/widget/ZrcAbsListView;->findMotionRow(I)I

    move-result v2

    .line 1005
    :cond_69
    :goto_69
    iput v1, p0, Lzrc/widget/ZrcAbsListView;->mMotionX:I

    .line 1006
    iput p1, p0, Lzrc/widget/ZrcAbsListView;->mMotionY:I

    .line 1007
    iput v2, p0, Lzrc/widget/ZrcAbsListView;->mMotionPosition:I

    const/high16 p1, -0x80000000

    .line 1008
    iput p1, p0, Lzrc/widget/ZrcAbsListView;->mLastY:I

    return-void
.end method

.method private onTouchMove(Landroid/view/MotionEvent;)V
    .registers 6

    .line 1012
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    const/4 v1, 0x3

    const/4 v2, -0x2

    if-ne v0, v2, :cond_8

    .line 1013
    iput v1, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    .line 1015
    :cond_8
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mActivePointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_18

    const/4 v0, 0x0

    .line 1018
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    iput v2, p0, Lzrc/widget/ZrcAbsListView;->mActivePointerId:I

    .line 1020
    :cond_18
    iget-boolean v2, p0, Lzrc/widget/ZrcAbsListView;->mDataChanged:Z

    if-eqz v2, :cond_1f

    .line 1021
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->layoutChildren()V

    .line 1023
    :cond_1f
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    float-to-int v2, v2

    .line 1024
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    float-to-int p1, p1

    .line 1025
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    if-eqz v0, :cond_3a

    const/4 v3, 0x1

    if-eq v0, v3, :cond_3a

    const/4 v3, 0x2

    if-eq v0, v3, :cond_3a

    if-eq v0, v1, :cond_36

    goto :goto_3d

    .line 1032
    :cond_36
    invoke-direct {p0, v2, p1}, Lzrc/widget/ZrcAbsListView;->scrollIfNeeded(II)V

    goto :goto_3d

    .line 1029
    :cond_3a
    invoke-direct {p0, v2, p1}, Lzrc/widget/ZrcAbsListView;->startScrollIfNeeded(II)Z

    :goto_3d
    return-void
.end method

.method private onTouchUp(Landroid/view/MotionEvent;)V
    .registers 10

    .line 1038
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_65

    if-eq v0, v3, :cond_65

    const/4 v4, 0x2

    if-eq v0, v4, :cond_65

    const/4 p1, 0x3

    if-eq v0, p1, :cond_11

    goto/16 :goto_120

    .line 1107
    :cond_11
    iget-object p1, p0, Lzrc/widget/ZrcAbsListView;->mFlingRunnable:Lzrc/widget/ZrcAbsListView$FlingRunnable;

    if-nez p1, :cond_1c

    .line 1108
    new-instance p1, Lzrc/widget/ZrcAbsListView$FlingRunnable;

    invoke-direct {p1, p0}, Lzrc/widget/ZrcAbsListView$FlingRunnable;-><init>(Lzrc/widget/ZrcAbsListView;)V

    iput-object p1, p0, Lzrc/widget/ZrcAbsListView;->mFlingRunnable:Lzrc/widget/ZrcAbsListView$FlingRunnable;

    .line 1110
    :cond_1c
    iget-object p1, p0, Lzrc/widget/ZrcAbsListView;->mFlingRunnable:Lzrc/widget/ZrcAbsListView$FlingRunnable;

    invoke-virtual {p1}, Lzrc/widget/ZrcAbsListView$FlingRunnable;->scrollToAdjustViewsUpOrDown()Z

    move-result p1

    if-nez p1, :cond_120

    .line 1111
    iget-object p1, p0, Lzrc/widget/ZrcAbsListView;->mVelocityTracker:Landroid/view/VelocityTracker;

    const/16 v0, 0x3e8

    .line 1112
    iget v3, p0, Lzrc/widget/ZrcAbsListView;->mMaximumVelocity:I

    int-to-float v3, v3

    invoke-virtual {p1, v0, v3}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    .line 1113
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mActivePointerId:I

    .line 1114
    invoke-virtual {p1, v0}, Landroid/view/VelocityTracker;->getYVelocity(I)F

    move-result p1

    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mVelocityScale:F

    mul-float p1, p1, v0

    float-to-int p1, p1

    .line 1115
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iget v3, p0, Lzrc/widget/ZrcAbsListView;->mMinimumVelocity:I

    if-le v0, v3, :cond_57

    .line 1116
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mFlingRunnable:Lzrc/widget/ZrcAbsListView$FlingRunnable;

    if-nez v0, :cond_4c

    .line 1117
    new-instance v0, Lzrc/widget/ZrcAbsListView$FlingRunnable;

    invoke-direct {v0, p0}, Lzrc/widget/ZrcAbsListView$FlingRunnable;-><init>(Lzrc/widget/ZrcAbsListView;)V

    iput-object v0, p0, Lzrc/widget/ZrcAbsListView;->mFlingRunnable:Lzrc/widget/ZrcAbsListView$FlingRunnable;

    .line 1119
    :cond_4c
    invoke-virtual {p0, v4}, Lzrc/widget/ZrcAbsListView;->reportScrollStateChange(I)V

    .line 1120
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mFlingRunnable:Lzrc/widget/ZrcAbsListView$FlingRunnable;

    neg-int p1, p1

    invoke-virtual {v0, p1}, Lzrc/widget/ZrcAbsListView$FlingRunnable;->start(I)V

    goto/16 :goto_120

    .line 1122
    :cond_57
    iput v1, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    .line 1123
    invoke-virtual {p0, v2}, Lzrc/widget/ZrcAbsListView;->reportScrollStateChange(I)V

    .line 1124
    iget-object p1, p0, Lzrc/widget/ZrcAbsListView;->mFlingRunnable:Lzrc/widget/ZrcAbsListView$FlingRunnable;

    if-eqz p1, :cond_120

    .line 1125
    invoke-virtual {p1}, Lzrc/widget/ZrcAbsListView$FlingRunnable;->endFling()V

    goto/16 :goto_120

    .line 1042
    :cond_65
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mMotionPosition:I

    .line 1043
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_70

    move-object v4, v5

    goto :goto_78

    :cond_70
    iget v4, p0, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    sub-int v4, v0, v4

    .line 1044
    invoke-virtual {p0, v4}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    :goto_78
    if-eqz v4, :cond_11b

    .line 1046
    iget v6, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    if-eqz v6, :cond_81

    .line 1047
    invoke-virtual {v4, v2}, Landroid/view/View;->setPressed(Z)V

    .line 1049
    :cond_81
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    .line 1050
    iget-object v6, p0, Lzrc/widget/ZrcAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v6, v6, Landroid/graphics/Rect;->left:I

    int-to-float v6, v6

    cmpl-float v6, p1, v6

    if-lez v6, :cond_9e

    .line 1051
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getWidth()I

    move-result v6

    iget-object v7, p0, Lzrc/widget/ZrcAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v7, v7, Landroid/graphics/Rect;->right:I

    sub-int/2addr v6, v7

    int-to-float v6, v6

    cmpg-float p1, p1, v6

    if-gez p1, :cond_9e

    const/4 p1, 0x1

    goto :goto_9f

    :cond_9e
    const/4 p1, 0x0

    :goto_9f
    if-eqz p1, :cond_11b

    .line 1052
    invoke-virtual {v4}, Landroid/view/View;->hasFocusable()Z

    move-result p1

    if-nez p1, :cond_11b

    .line 1053
    iget-object p1, p0, Lzrc/widget/ZrcAbsListView;->mPerformClick:Lzrc/widget/ZrcAbsListView$PerformClick;

    if-nez p1, :cond_b2

    .line 1054
    new-instance p1, Lzrc/widget/ZrcAbsListView$PerformClick;

    invoke-direct {p1, p0, v5}, Lzrc/widget/ZrcAbsListView$PerformClick;-><init>(Lzrc/widget/ZrcAbsListView;Lzrc/widget/ZrcAbsListView$1;)V

    iput-object p1, p0, Lzrc/widget/ZrcAbsListView;->mPerformClick:Lzrc/widget/ZrcAbsListView$PerformClick;

    .line 1056
    :cond_b2
    iget-object p1, p0, Lzrc/widget/ZrcAbsListView;->mPerformClick:Lzrc/widget/ZrcAbsListView$PerformClick;

    .line 1057
    iput v0, p1, Lzrc/widget/ZrcAbsListView$PerformClick;->mClickMotionPosition:I

    .line 1058
    invoke-virtual {p1}, Lzrc/widget/ZrcAbsListView$PerformClick;->rememberWindowAttachCount()V

    .line 1059
    iget v5, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    if-eqz v5, :cond_d0

    if-ne v5, v3, :cond_c0

    goto :goto_d0

    .line 1097
    :cond_c0
    iget-boolean v3, p0, Lzrc/widget/ZrcAbsListView;->mDataChanged:Z

    if-nez v3, :cond_11b

    iget-object v3, p0, Lzrc/widget/ZrcAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    .line 1098
    invoke-interface {v3, v0}, Landroid/widget/ListAdapter;->isEnabled(I)Z

    move-result v0

    if-eqz v0, :cond_11b

    .line 1099
    invoke-virtual {p1}, Lzrc/widget/ZrcAbsListView$PerformClick;->run()V

    goto :goto_11b

    .line 1061
    :cond_d0
    :goto_d0
    iput v2, p0, Lzrc/widget/ZrcAbsListView;->mLayoutMode:I

    .line 1062
    iget-boolean v2, p0, Lzrc/widget/ZrcAbsListView;->mDataChanged:Z

    if-nez v2, :cond_115

    iget-object v2, p0, Lzrc/widget/ZrcAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v2, v0}, Landroid/widget/ListAdapter;->isEnabled(I)Z

    move-result v0

    if-eqz v0, :cond_115

    .line 1063
    iput v3, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    .line 1064
    invoke-virtual {v4, v3}, Landroid/view/View;->setPressed(Z)V

    .line 1065
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mMotionPosition:I

    invoke-virtual {p0, v0, v4}, Lzrc/widget/ZrcAbsListView;->positionSelector(ILandroid/view/View;)V

    .line 1066
    invoke-virtual {p0, v3}, Lzrc/widget/ZrcAbsListView;->setPressed(Z)V

    .line 1067
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mSelector:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_fe

    .line 1068
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_fe

    .line 1069
    instance-of v1, v0, Landroid/graphics/drawable/TransitionDrawable;

    if-eqz v1, :cond_fe

    .line 1071
    check-cast v0, Landroid/graphics/drawable/TransitionDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/TransitionDrawable;->resetTransition()V

    .line 1074
    :cond_fe
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mTouchModeReset:Ljava/lang/Runnable;

    if-eqz v0, :cond_105

    .line 1075
    invoke-virtual {p0, v0}, Lzrc/widget/ZrcAbsListView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1077
    :cond_105
    new-instance v0, Lzrc/widget/ZrcAbsListView$2;

    invoke-direct {v0, p0, v4, p1}, Lzrc/widget/ZrcAbsListView$2;-><init>(Lzrc/widget/ZrcAbsListView;Landroid/view/View;Lzrc/widget/ZrcAbsListView$PerformClick;)V

    iput-object v0, p0, Lzrc/widget/ZrcAbsListView;->mTouchModeReset:Ljava/lang/Runnable;

    .line 1091
    invoke-static {}, Landroid/view/ViewConfiguration;->getPressedStateDuration()I

    move-result p1

    int-to-long v1, p1

    .line 1090
    invoke-virtual {p0, v0, v1, v2}, Lzrc/widget/ZrcAbsListView;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_11a

    .line 1093
    :cond_115
    iput v1, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    .line 1094
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->updateSelectorState()V

    :goto_11a
    return-void

    .line 1103
    :cond_11b
    :goto_11b
    iput v1, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    .line 1104
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->updateSelectorState()V

    .line 1131
    :cond_120
    :goto_120
    invoke-virtual {p0, v2}, Lzrc/widget/ZrcAbsListView;->setPressed(Z)V

    .line 1132
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->invalidate()V

    .line 1133
    invoke-direct {p0}, Lzrc/widget/ZrcAbsListView;->recycleVelocityTracker()V

    .line 1134
    iput v1, p0, Lzrc/widget/ZrcAbsListView;->mActivePointerId:I

    return-void
.end method

.method private recycleVelocityTracker()V
    .registers 2

    .line 1215
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_a

    .line 1216
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    .line 1217
    iput-object v0, p0, Lzrc/widget/ZrcAbsListView;->mVelocityTracker:Landroid/view/VelocityTracker;

    :cond_a
    return-void
.end method

.method static retrieveFromScrap(Ljava/util/ArrayList;I)Landroid/view/View;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;I)",
            "Landroid/view/View;"
        }
    .end annotation

    .line 214
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_29

    const/4 v1, 0x0

    :goto_7
    if-ge v1, v0, :cond_20

    .line 217
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 218
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Lzrc/widget/ZrcAbsListView$LayoutParams;

    iget v3, v3, Lzrc/widget/ZrcAbsListView$LayoutParams;->scrappedFromPosition:I

    if-ne v3, p1, :cond_1d

    .line 219
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    return-object v2

    :cond_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_20
    add-int/lit8 v0, v0, -0x1

    .line 223
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    return-object p0

    :cond_29
    const/4 p0, 0x0

    return-object p0
.end method

.method private scrollIfNeeded(II)V
    .registers 9

    .line 874
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mMotionY:I

    sub-int v0, p2, v0

    .line 875
    iget v1, p0, Lzrc/widget/ZrcAbsListView;->mMotionCorrection:I

    sub-int v1, v0, v1

    .line 876
    iget v2, p0, Lzrc/widget/ZrcAbsListView;->mLastY:I

    const/high16 v3, -0x80000000

    if-eq v2, v3, :cond_11

    sub-int v3, p2, v2

    goto :goto_12

    :cond_11
    move v3, v1

    .line 878
    :goto_12
    iget v4, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    const/4 v5, 0x3

    if-ne v4, v5, :cond_41

    if-eq p2, v2, :cond_41

    .line 880
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iget v2, p0, Lzrc/widget/ZrcAbsListView;->mTouchSlop:I

    if-le v0, v2, :cond_2b

    .line 881
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_2b

    const/4 v2, 0x1

    .line 883
    invoke-interface {v0, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_2b
    const/4 v0, 0x0

    if-eqz v3, :cond_32

    .line 888
    invoke-virtual {p0, v1, v3}, Lzrc/widget/ZrcAbsListView;->trackMotionScroll(II)Z

    move-result v0

    :cond_32
    if-eqz v0, :cond_3b

    .line 891
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_3b

    .line 892
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->clear()V

    .line 895
    :cond_3b
    iput p1, p0, Lzrc/widget/ZrcAbsListView;->mMotionX:I

    .line 896
    iput p2, p0, Lzrc/widget/ZrcAbsListView;->mMotionY:I

    .line 897
    iput p2, p0, Lzrc/widget/ZrcAbsListView;->mLastY:I

    :cond_41
    return-void
.end method

.method private setRefreshDone(Ljava/lang/String;I)V
    .registers 8

    .line 1840
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mZrcHeader:Lzrc/widget/Headable;

    if-eqz v0, :cond_49

    .line 1841
    invoke-interface {v0}, Lzrc/widget/Headable;->getState()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_49

    const/4 v1, 0x0

    .line 1842
    iput-boolean v1, p0, Lzrc/widget/ZrcAbsListView;->isRefreshing:Z

    .line 1843
    invoke-interface {v0, p2, p1}, Lzrc/widget/Headable;->stateChange(ILjava/lang/String;)V

    .line 1844
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result p1

    if-nez p1, :cond_1a

    .line 1845
    iget p1, p0, Lzrc/widget/ZrcAbsListView;->mFirstTop:I

    goto :goto_22

    :cond_1a
    invoke-virtual {p0, v1}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 1846
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    .line 1847
    :goto_22
    iget v3, p0, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    if-gtz v3, :cond_36

    iget-object v3, p0, Lzrc/widget/ZrcAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    iget v4, p0, Lzrc/widget/ZrcAbsListView;->mFirstTopOffset:I

    add-int/2addr v3, v4

    .line 1849
    invoke-interface {v0}, Lzrc/widget/Headable;->getHeight()I

    move-result v4

    add-int/2addr v3, v4

    if-ge p1, v3, :cond_35

    goto :goto_36

    :cond_35
    const/4 v2, 0x0

    .line 1850
    :cond_36
    :goto_36
    new-instance p1, Lzrc/widget/ZrcAbsListView$5;

    invoke-direct {p1, p0, v0}, Lzrc/widget/ZrcAbsListView$5;-><init>(Lzrc/widget/ZrcAbsListView;Lzrc/widget/Headable;)V

    const-wide/16 v3, 0x3e8

    invoke-virtual {p0, p1, v3, v4}, Lzrc/widget/ZrcAbsListView;->postDelayed(Ljava/lang/Runnable;J)Z

    if-eqz v2, :cond_49

    .line 1870
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Lzrc/widget/Headable;->toastResultInOtherWay(Landroid/content/Context;I)V

    :cond_49
    return-void
.end method

.method private startScrollIfNeeded(II)Z
    .registers 8

    .line 840
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mMotionX:I

    sub-int v0, p1, v0

    .line 841
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    .line 842
    iget v1, p0, Lzrc/widget/ZrcAbsListView;->mMotionY:I

    sub-int v1, p2, v1

    .line 843
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v2

    .line 844
    iget v3, p0, Lzrc/widget/ZrcAbsListView;->mTouchSlop:I

    const/4 v4, 0x0

    if-gt v0, v3, :cond_17

    if-le v2, v3, :cond_57

    :cond_17
    mul-int/lit8 v0, v0, 0x2

    if-le v2, v0, :cond_54

    .line 846
    invoke-direct {p0}, Lzrc/widget/ZrcAbsListView;->createScrollingCache()V

    const/4 v0, 0x3

    .line 847
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    .line 848
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mTouchSlop:I

    if-lez v1, :cond_26

    goto :goto_27

    :cond_26
    neg-int v0, v0

    :goto_27
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mMotionCorrection:I

    .line 849
    invoke-virtual {p0, v4}, Lzrc/widget/ZrcAbsListView;->setPressed(Z)V

    .line 850
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result v0

    if-lez v0, :cond_40

    .line 851
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mMotionPosition:I

    iget v1, p0, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_40

    .line 854
    invoke-virtual {v0, v4}, Landroid/view/View;->setPressed(Z)V

    :cond_40
    const/4 v0, -0x1

    .line 857
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mSelectorPosition:I

    const/4 v0, 0x1

    .line 858
    invoke-virtual {p0, v0}, Lzrc/widget/ZrcAbsListView;->reportScrollStateChange(I)V

    .line 859
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_50

    .line 861
    invoke-interface {v1, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 863
    :cond_50
    invoke-direct {p0, p1, p2}, Lzrc/widget/ZrcAbsListView;->scrollIfNeeded(II)V

    return v0

    :cond_54
    const/4 p1, -0x2

    .line 866
    iput p1, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    :cond_57
    return v4
.end method

.method private useDefaultSelector()V
    .registers 3

    .line 301
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x1080062

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lzrc/widget/ZrcAbsListView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method


# virtual methods
.method public addTouchables(Ljava/util/ArrayList;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 1311
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result v0

    .line 1312
    iget v1, p0, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    .line 1313
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    if-nez v2, :cond_b

    return-void

    :cond_b
    const/4 v3, 0x0

    :goto_c
    if-ge v3, v0, :cond_23

    .line 1318
    invoke-virtual {p0, v3}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    add-int v5, v1, v3

    .line 1319
    invoke-interface {v2, v5}, Landroid/widget/ListAdapter;->isEnabled(I)Z

    move-result v5

    if-eqz v5, :cond_1d

    .line 1320
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1322
    :cond_1d
    invoke-virtual {v4, p1}, Landroid/view/View;->addTouchables(Ljava/util/ArrayList;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    :cond_23
    return-void
.end method

.method public bridge synthetic addView(Landroid/view/View;)V
    .registers 2

    .line 43
    invoke-super {p0, p1}, Lzrc/widget/ZrcAdapterView;->addView(Landroid/view/View;)V

    return-void
.end method

.method public bridge synthetic addView(Landroid/view/View;I)V
    .registers 3

    .line 43
    invoke-super {p0, p1, p2}, Lzrc/widget/ZrcAdapterView;->addView(Landroid/view/View;I)V

    return-void
.end method

.method public bridge synthetic addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .registers 4

    .line 43
    invoke-super {p0, p1, p2, p3}, Lzrc/widget/ZrcAdapterView;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public bridge synthetic addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .registers 3

    .line 43
    invoke-super {p0, p1, p2}, Lzrc/widget/ZrcAdapterView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public canScrollList(I)Z
    .registers 7

    .line 1417
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 1421
    :cond_8
    iget v2, p0, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    .line 1422
    iget-object v3, p0, Lzrc/widget/ZrcAbsListView;->mListPadding:Landroid/graphics/Rect;

    const/4 v4, 0x1

    if-lez p1, :cond_2c

    add-int/lit8 p1, v0, -0x1

    .line 1424
    invoke-virtual {p0, p1}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result p1

    add-int/2addr v2, v0

    .line 1426
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mItemCount:I

    if-lt v2, v0, :cond_2a

    .line 1427
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getHeight()I

    move-result v0

    iget v2, v3, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v0, v2

    iget v2, p0, Lzrc/widget/ZrcAbsListView;->mLastBottomOffset:I

    sub-int/2addr v0, v2

    if-le p1, v0, :cond_2b

    :cond_2a
    const/4 v1, 0x1

    :cond_2b
    return v1

    .line 1430
    :cond_2c
    invoke-virtual {p0, v1}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    if-gtz v2, :cond_3d

    .line 1431
    iget v0, v3, Landroid/graphics/Rect;->top:I

    iget v2, p0, Lzrc/widget/ZrcAbsListView;->mFirstTopOffset:I

    add-int/2addr v0, v2

    if-ge p1, v0, :cond_3e

    :cond_3d
    const/4 v1, 0x1

    :cond_3e
    return v1
.end method

.method protected checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    .registers 2

    .line 1704
    instance-of p1, p1, Lzrc/widget/ZrcAbsListView$LayoutParams;

    return p1
.end method

.method protected computeVerticalScrollExtent()I
    .registers 8

    .line 346
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_53

    .line 348
    iget-boolean v2, p0, Lzrc/widget/ZrcAbsListView;->mSmoothScrollbarEnabled:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_52

    .line 349
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getHeight()I

    move-result v2

    iget v4, p0, Lzrc/widget/ZrcAbsListView;->mFirstTopOffset:I

    sub-int/2addr v2, v4

    iget v4, p0, Lzrc/widget/ZrcAbsListView;->mLastBottomOffset:I

    sub-int/2addr v2, v4

    mul-int/lit8 v2, v2, 0xa

    .line 350
    iget v4, p0, Lzrc/widget/ZrcAbsListView;->mItemCount:I

    mul-int v5, v0, v2

    .line 351
    div-int/2addr v5, v4

    .line 352
    invoke-virtual {p0, v1}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 353
    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v6

    .line 354
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    if-lez v1, :cond_32

    if-gez v6, :cond_32

    mul-int v6, v6, v2

    .line 356
    div-int/2addr v6, v1

    div-int/2addr v6, v4

    add-int/2addr v5, v6

    :cond_32
    sub-int/2addr v0, v3

    .line 358
    invoke-virtual {p0, v0}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 359
    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v1

    .line 360
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-lez v0, :cond_51

    .line 361
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getHeight()I

    move-result v3

    if-le v1, v3, :cond_51

    .line 362
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getHeight()I

    move-result v3

    sub-int/2addr v1, v3

    mul-int v1, v1, v2

    div-int/2addr v1, v0

    div-int/2addr v1, v4

    sub-int/2addr v5, v1

    :cond_51
    return v5

    :cond_52
    return v3

    :cond_53
    return v1
.end method

.method protected computeVerticalScrollOffset()I
    .registers 8

    .line 374
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    .line 375
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result v1

    .line 376
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getScrollY()I

    move-result v2

    const/4 v3, 0x0

    if-ltz v0, :cond_60

    if-lez v1, :cond_60

    .line 378
    iget-boolean v4, p0, Lzrc/widget/ZrcAbsListView;->mSmoothScrollbarEnabled:Z

    if-eqz v4, :cond_48

    .line 379
    invoke-virtual {p0, v3}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 380
    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v4

    iget v5, p0, Lzrc/widget/ZrcAbsListView;->mFirstTopOffset:I

    sub-int/2addr v4, v5

    .line 381
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    .line 382
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getHeight()I

    move-result v5

    iget v6, p0, Lzrc/widget/ZrcAbsListView;->mFirstTopOffset:I

    sub-int/2addr v5, v6

    iget v6, p0, Lzrc/widget/ZrcAbsListView;->mLastBottomOffset:I

    sub-int/2addr v5, v6

    mul-int/lit8 v5, v5, 0xa

    .line 383
    iget v6, p0, Lzrc/widget/ZrcAbsListView;->mItemCount:I

    if-lez v1, :cond_60

    mul-int v0, v0, v5

    mul-int v4, v4, v5

    .line 385
    div-int/2addr v4, v1

    sub-int/2addr v0, v4

    div-int/2addr v0, v6

    iget v1, p0, Lzrc/widget/ZrcAbsListView;->mFirstTopOffset:I

    mul-int/lit8 v3, v1, 0xa

    add-int/2addr v0, v3

    mul-int/lit8 v2, v2, 0xa

    add-int/2addr v0, v2

    mul-int/lit8 v1, v1, 0xa

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0

    .line 392
    :cond_48
    iget v2, p0, Lzrc/widget/ZrcAbsListView;->mItemCount:I

    if-nez v0, :cond_4d

    goto :goto_56

    :cond_4d
    add-int v3, v0, v1

    if-ne v3, v2, :cond_53

    move v3, v2

    goto :goto_56

    .line 398
    :cond_53
    div-int/lit8 v3, v1, 0x2

    add-int/2addr v3, v0

    :goto_56
    int-to-float v0, v0

    int-to-float v1, v1

    int-to-float v3, v3

    int-to-float v2, v2

    div-float/2addr v3, v2

    mul-float v1, v1, v3

    add-float/2addr v0, v1

    float-to-int v0, v0

    return v0

    :cond_60
    return v3
.end method

.method protected computeVerticalScrollRange()I
    .registers 3

    .line 410
    iget-boolean v0, p0, Lzrc/widget/ZrcAbsListView;->mSmoothScrollbarEnabled:Z

    if-eqz v0, :cond_10

    .line 411
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getHeight()I

    move-result v0

    mul-int/lit8 v0, v0, 0xa

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_12

    .line 413
    :cond_10
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mItemCount:I

    :goto_12
    return v0
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 19

    move-object/from16 v0, p0

    .line 548
    iget-object v1, v0, Lzrc/widget/ZrcAbsListView;->mZrcHeader:Lzrc/widget/Headable;

    .line 549
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result v7

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eqz v1, :cond_51

    .line 551
    iget v2, v0, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    if-nez v7, :cond_13

    .line 552
    iget v3, v0, Lzrc/widget/ZrcAbsListView;->mFirstTop:I

    goto :goto_1b

    :cond_13
    invoke-virtual {v0, v9}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 553
    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    :goto_1b
    move v10, v3

    .line 554
    iget-object v11, v0, Lzrc/widget/ZrcAbsListView;->mListPadding:Landroid/graphics/Rect;

    .line 555
    iget v3, v11, Landroid/graphics/Rect;->top:I

    if-nez v2, :cond_26

    if-lt v10, v3, :cond_26

    const/4 v2, 0x1

    goto :goto_27

    :cond_26
    const/4 v2, 0x0

    :goto_27
    if-eqz v2, :cond_51

    .line 558
    iget v4, v11, Landroid/graphics/Rect;->left:I

    iget v2, v0, Lzrc/widget/ZrcAbsListView;->mFirstTopOffset:I

    add-int v5, v3, v2

    .line 559
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->getWidth()I

    move-result v2

    iget v3, v11, Landroid/graphics/Rect;->right:I

    sub-int v6, v2, v3

    move-object/from16 v2, p1

    move v3, v4

    move v4, v5

    move v5, v6

    move v6, v10

    .line 558
    invoke-interface/range {v1 .. v6}, Lzrc/widget/Headable;->draw(Landroid/graphics/Canvas;IIII)Z

    move-result v1

    if-eqz v1, :cond_51

    .line 563
    iget v1, v11, Landroid/graphics/Rect;->left:I

    iget v2, v11, Landroid/graphics/Rect;->top:I

    .line 564
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->getWidth()I

    move-result v3

    iget v4, v11, Landroid/graphics/Rect;->right:I

    sub-int/2addr v3, v4

    .line 563
    invoke-virtual {v0, v1, v2, v3, v10}, Lzrc/widget/ZrcAbsListView;->postInvalidate(IIII)V

    .line 568
    :cond_51
    iget-object v11, v0, Lzrc/widget/ZrcAbsListView;->mZrcFooter:Lzrc/widget/Footable;

    if-lez v7, :cond_bf

    .line 569
    iget-boolean v1, v0, Lzrc/widget/ZrcAbsListView;->isRefreshing:Z

    if-nez v1, :cond_5d

    iget-boolean v1, v0, Lzrc/widget/ZrcAbsListView;->isLoadingMore:Z

    if-eqz v1, :cond_bf

    :cond_5d
    if-eqz v11, :cond_bf

    .line 570
    iget v1, v0, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    add-int/2addr v1, v7

    .line 572
    iget v2, v0, Lzrc/widget/ZrcAbsListView;->mItemCount:I

    if-ne v1, v2, :cond_bf

    add-int/lit8 v1, v7, -0x1

    .line 573
    invoke-virtual {v0, v1}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getBottom()I

    move-result v14

    .line 574
    iget-object v1, v0, Lzrc/widget/ZrcAbsListView;->mListPadding:Landroid/graphics/Rect;

    .line 575
    iget v2, v0, Lzrc/widget/ZrcAbsListView;->mItemCount:I

    if-ne v7, v2, :cond_84

    iget v2, v0, Lzrc/widget/ZrcAbsListView;->mFirstTop:I

    sub-int v2, v14, v2

    iget v3, v0, Lzrc/widget/ZrcAbsListView;->mFirstTopOffset:I

    sub-int/2addr v2, v3

    .line 576
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->getHeight()I

    move-result v3

    if-ge v2, v3, :cond_84

    goto :goto_85

    :cond_84
    const/4 v8, 0x0

    .line 577
    :goto_85
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->getHeight()I

    move-result v2

    iget v3, v1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v2, v3

    if-ge v14, v2, :cond_bf

    .line 579
    iget v13, v1, Landroid/graphics/Rect;->left:I

    .line 580
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->getWidth()I

    move-result v3

    iget v4, v1, Landroid/graphics/Rect;->right:I

    sub-int v15, v3, v4

    if-eqz v8, :cond_a0

    .line 581
    invoke-interface {v11}, Lzrc/widget/Footable;->getHeight()I

    move-result v3

    add-int/2addr v3, v14

    goto :goto_a4

    :cond_a0
    iget v3, v0, Lzrc/widget/ZrcAbsListView;->mLastBottomOffset:I

    sub-int v3, v2, v3

    :goto_a4
    move/from16 v16, v3

    move-object/from16 v12, p1

    .line 579
    invoke-interface/range {v11 .. v16}, Lzrc/widget/Footable;->draw(Landroid/graphics/Canvas;IIII)Z

    move-result v3

    if-eqz v3, :cond_bf

    .line 584
    iget v3, v1, Landroid/graphics/Rect;->left:I

    iget v4, v1, Landroid/graphics/Rect;->top:I

    .line 585
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->getWidth()I

    move-result v5

    iget v1, v1, Landroid/graphics/Rect;->right:I

    sub-int/2addr v5, v1

    iget v1, v0, Lzrc/widget/ZrcAbsListView;->mLastBottomOffset:I

    sub-int/2addr v2, v1

    .line 584
    invoke-virtual {v0, v3, v4, v5, v2}, Lzrc/widget/ZrcAbsListView;->postInvalidate(IIII)V

    .line 591
    :cond_bf
    iget-boolean v1, v0, Lzrc/widget/ZrcAbsListView;->mDrawSelectorOnTop:Z

    if-nez v1, :cond_c6

    .line 593
    invoke-direct/range {p0 .. p1}, Lzrc/widget/ZrcAbsListView;->drawSelector(Landroid/graphics/Canvas;)V

    .line 596
    :cond_c6
    invoke-super/range {p0 .. p1}, Lzrc/widget/ZrcAdapterView;->dispatchDraw(Landroid/graphics/Canvas;)V

    if-eqz v1, :cond_ce

    .line 598
    invoke-direct/range {p0 .. p1}, Lzrc/widget/ZrcAbsListView;->drawSelector(Landroid/graphics/Canvas;)V

    :cond_ce
    return-void
.end method

.method protected dispatchSetPressed(Z)V
    .registers 2

    return-void
.end method

.method protected drawableStateChanged()V
    .registers 1

    .line 691
    invoke-super {p0}, Lzrc/widget/ZrcAdapterView;->drawableStateChanged()V

    .line 692
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->updateSelectorState()V

    return-void
.end method

.method abstract fillGap(Z)V
.end method

.method findClosestMotionRow(I)I
    .registers 4

    .line 1663
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_8

    return v1

    .line 1667
    :cond_8
    invoke-virtual {p0, p1}, Lzrc/widget/ZrcAbsListView;->findMotionRow(I)I

    move-result p1

    if-eq p1, v1, :cond_f

    goto :goto_14

    .line 1668
    :cond_f
    iget p1, p0, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    add-int/2addr p1, v0

    add-int/lit8 p1, p1, -0x1

    :goto_14
    return p1
.end method

.method abstract findMotionRow(I)I
.end method

.method protected generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 5

    .line 1687
    new-instance v0, Lzrc/widget/ZrcAbsListView$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lzrc/widget/ZrcAbsListView$LayoutParams;-><init>(III)V

    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 43
    invoke-virtual {p0, p1}, Lzrc/widget/ZrcAbsListView;->generateLayoutParams(Landroid/util/AttributeSet;)Lzrc/widget/ZrcAbsListView$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method protected generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .registers 3

    .line 1694
    new-instance v0, Lzrc/widget/ZrcAbsListView$LayoutParams;

    invoke-direct {v0, p1}, Lzrc/widget/ZrcAbsListView$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public generateLayoutParams(Landroid/util/AttributeSet;)Lzrc/widget/ZrcAbsListView$LayoutParams;
    .registers 4

    .line 1699
    new-instance v0, Lzrc/widget/ZrcAbsListView$LayoutParams;

    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lzrc/widget/ZrcAbsListView$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object v0
.end method

.method protected getBottomPaddingOffset()I
    .registers 2

    .line 619
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getPaddingBottom()I

    move-result v0

    return v0
.end method

.method public getCacheColorHint()I
    .registers 2
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "drawing"
    .end annotation

    .line 1722
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mCacheColorHint:I

    return v0
.end method

.method public bridge synthetic getCount()I
    .registers 2

    .line 43
    invoke-super {p0}, Lzrc/widget/ZrcAdapterView;->getCount()I

    move-result v0

    return v0
.end method

.method public bridge synthetic getEmptyView()Landroid/view/View;
    .registers 2

    .line 43
    invoke-super {p0}, Lzrc/widget/ZrcAdapterView;->getEmptyView()Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getFirstVisiblePosition()I
    .registers 2

    .line 43
    invoke-super {p0}, Lzrc/widget/ZrcAdapterView;->getFirstVisiblePosition()I

    move-result v0

    return v0
.end method

.method public getFocusedRect(Landroid/graphics/Rect;)V
    .registers 2

    .line 297
    invoke-super {p0, p1}, Lzrc/widget/ZrcAdapterView;->getFocusedRect(Landroid/graphics/Rect;)V

    return-void
.end method

.method public getFootable()Lzrc/widget/Footable;
    .registers 2

    .line 1884
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mZrcFooter:Lzrc/widget/Footable;

    return-object v0
.end method

.method getFooterViewsCount()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getHeadable()Lzrc/widget/Headable;
    .registers 2

    .line 1876
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mZrcHeader:Lzrc/widget/Headable;

    return-object v0
.end method

.method getHeaderViewsCount()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public bridge synthetic getItemAtPosition(I)Ljava/lang/Object;
    .registers 2

    .line 43
    invoke-super {p0, p1}, Lzrc/widget/ZrcAdapterView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getItemIdAtPosition(I)J
    .registers 4

    .line 43
    invoke-super {p0, p1}, Lzrc/widget/ZrcAdapterView;->getItemIdAtPosition(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public bridge synthetic getLastVisiblePosition()I
    .registers 2

    .line 43
    invoke-super {p0}, Lzrc/widget/ZrcAdapterView;->getLastVisiblePosition()I

    move-result v0

    return v0
.end method

.method protected getLeftPaddingOffset()I
    .registers 2

    .line 604
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getPaddingLeft()I

    move-result v0

    return v0
.end method

.method public getListPaddingBottom()I
    .registers 2

    .line 479
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    return v0
.end method

.method public getListPaddingLeft()I
    .registers 2

    .line 483
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    return v0
.end method

.method public getListPaddingRight()I
    .registers 2

    .line 487
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    return v0
.end method

.method public getListPaddingTop()I
    .registers 2

    .line 475
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    return v0
.end method

.method public bridge synthetic getPositionForView(Landroid/view/View;)I
    .registers 2

    .line 43
    invoke-super {p0, p1}, Lzrc/widget/ZrcAdapterView;->getPositionForView(Landroid/view/View;)I

    move-result p1

    return p1
.end method

.method protected getRightPaddingOffset()I
    .registers 2

    .line 614
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getPaddingRight()I

    move-result v0

    return v0
.end method

.method public getSelector()Landroid/graphics/drawable/Drawable;
    .registers 2

    .line 661
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mSelector:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getSolidColor()I
    .registers 2

    .line 1717
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mCacheColorHint:I

    return v0
.end method

.method protected getTopPaddingOffset()I
    .registers 2

    .line 609
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getPaddingTop()I

    move-result v0

    return v0
.end method

.method public getTranscriptMode()I
    .registers 2

    .line 1708
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mTranscriptMode:I

    return v0
.end method

.method protected getVerticalScrollFactor()F
    .registers 3

    .line 1184
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mVerticalScrollFactor:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_17

    const/high16 v0, 0x42800000    # 64.0f

    .line 1185
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float v1, v1, v0

    iput v1, p0, Lzrc/widget/ZrcAbsListView;->mVerticalScrollFactor:F

    .line 1187
    :cond_17
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mVerticalScrollFactor:F

    return v0
.end method

.method protected handleDataChanged()V
    .registers 2

    .line 1679
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

    invoke-virtual {v0}, Lzrc/widget/ZrcAbsListView$RecycleBin;->clearTransientStateViews()V

    const/4 v0, -0x1

    .line 1682
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mSelectorPosition:I

    return-void
.end method

.method protected invalidateParentIfNeeded()V
    .registers 2

    .line 1154
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_11

    .line 1155
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    :cond_11
    return-void
.end method

.method public invalidateViews()V
    .registers 2

    const/4 v0, 0x1

    .line 1673
    iput-boolean v0, p0, Lzrc/widget/ZrcAbsListView;->mDataChanged:Z

    .line 1674
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->requestLayout()V

    .line 1675
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->invalidate()V

    return-void
.end method

.method invokeOnItemScrollListener()V
    .registers 5

    .line 276
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mOnScrollListener:Lzrc/widget/ZrcListView$OnScrollListener;

    if-eqz v0, :cond_f

    .line 277
    iget v1, p0, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result v2

    iget v3, p0, Lzrc/widget/ZrcAbsListView;->mItemCount:I

    invoke-interface {v0, p0, v1, v2, v3}, Lzrc/widget/ZrcListView$OnScrollListener;->onScroll(Lzrc/widget/ZrcAbsListView;III)V

    :cond_f
    const/4 v0, 0x0

    .line 280
    invoke-virtual {p0, v0, v0, v0, v0}, Lzrc/widget/ZrcAbsListView;->onScrollChanged(IIII)V

    return-void
.end method

.method public isScrollingCacheEnabled()Z
    .registers 2
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
    .end annotation

    .line 285
    iget-boolean v0, p0, Lzrc/widget/ZrcAbsListView;->mScrollingCacheEnabled:Z

    return v0
.end method

.method public isSmoothScrollbarEnabled()Z
    .registers 2
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
    .end annotation

    .line 263
    iget-boolean v0, p0, Lzrc/widget/ZrcAbsListView;->mSmoothScrollbarEnabled:Z

    return v0
.end method

.method public jumpDrawablesToCurrentState()V
    .registers 2

    .line 724
    invoke-super {p0}, Lzrc/widget/ZrcAdapterView;->jumpDrawablesToCurrentState()V

    const/16 v0, 0xb

    .line 725
    invoke-static {v0}, Lzrc/util/APIUtil;->isSupport(I)Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mSelector:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_12

    .line 726
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V

    :cond_12
    return-void
.end method

.method protected layoutChildren()V
    .registers 1

    return-void
.end method

.method obtainView(I[Z)Landroid/view/View;
    .registers 6

    const/4 v0, 0x0

    .line 492
    aput-boolean v0, p2, v0

    .line 494
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView;->mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

    invoke-virtual {v1, p1}, Lzrc/widget/ZrcAbsListView$RecycleBin;->getTransientStateView(I)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_11

    .line 496
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView;->mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

    invoke-virtual {v1, p1}, Lzrc/widget/ZrcAbsListView$RecycleBin;->getScrapView(I)Landroid/view/View;

    move-result-object v1

    :cond_11
    if-eqz v1, :cond_2c

    .line 500
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v2, p1, v1, p0}, Landroid/widget/ListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    if-eq v2, v1, :cond_28

    .line 502
    iget-object p2, p0, Lzrc/widget/ZrcAbsListView;->mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

    invoke-virtual {p2, v1, p1}, Lzrc/widget/ZrcAbsListView$RecycleBin;->addScrapView(Landroid/view/View;I)V

    .line 503
    iget p2, p0, Lzrc/widget/ZrcAbsListView;->mCacheColorHint:I

    if-eqz p2, :cond_3a

    .line 504
    invoke-virtual {v2, p2}, Landroid/view/View;->setDrawingCacheBackgroundColor(I)V

    goto :goto_3a

    :cond_28
    const/4 v1, 0x1

    .line 507
    aput-boolean v1, p2, v0

    goto :goto_3a

    .line 510
    :cond_2c
    iget-object p2, p0, Lzrc/widget/ZrcAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    const/4 v0, 0x0

    invoke-interface {p2, p1, v0, p0}, Landroid/widget/ListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 511
    iget p2, p0, Lzrc/widget/ZrcAbsListView;->mCacheColorHint:I

    if-eqz p2, :cond_3a

    .line 512
    invoke-virtual {v2, p2}, Landroid/view/View;->setDrawingCacheBackgroundColor(I)V

    .line 515
    :cond_3a
    :goto_3a
    iget-boolean p2, p0, Lzrc/widget/ZrcAbsListView;->mAdapterHasStableIds:Z

    if-eqz p2, :cond_65

    .line 516
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    if-nez p2, :cond_4b

    .line 519
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Lzrc/widget/ZrcAbsListView$LayoutParams;

    goto :goto_5a

    .line 520
    :cond_4b
    invoke-virtual {p0, p2}, Lzrc/widget/ZrcAbsListView;->checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z

    move-result v0

    if-nez v0, :cond_58

    .line 521
    invoke-virtual {p0, p2}, Lzrc/widget/ZrcAbsListView;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Lzrc/widget/ZrcAbsListView$LayoutParams;

    goto :goto_5a

    .line 523
    :cond_58
    check-cast p2, Lzrc/widget/ZrcAbsListView$LayoutParams;

    .line 525
    :goto_5a
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v0, p1}, Landroid/widget/ListAdapter;->getItemId(I)J

    move-result-wide v0

    iput-wide v0, p2, Lzrc/widget/ZrcAbsListView$LayoutParams;->itemId:J

    .line 526
    invoke-virtual {v2, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_65
    return-object v2
.end method

.method public offsetChildrenTopAndBottom(I)V
    .registers 5

    .line 1643
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_11

    .line 1645
    invoke-virtual {p0, v1}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1646
    invoke-virtual {v2, p1}, Landroid/view/View;->offsetTopAndBottom(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_11
    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 4

    .line 732
    invoke-super {p0}, Lzrc/widget/ZrcAdapterView;->onAttachedToWindow()V

    .line 733
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    const/4 v1, 0x1

    if-eqz v0, :cond_26

    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mDataSetObserver:Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;

    if-nez v0, :cond_26

    .line 734
    new-instance v0, Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;

    invoke-direct {v0, p0}, Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;-><init>(Lzrc/widget/ZrcAbsListView;)V

    iput-object v0, p0, Lzrc/widget/ZrcAbsListView;->mDataSetObserver:Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;

    .line 735
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v2, v0}, Landroid/widget/ListAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 736
    iput-boolean v1, p0, Lzrc/widget/ZrcAbsListView;->mDataChanged:Z

    .line 737
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mItemCount:I

    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mOldItemCount:I

    .line 738
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v0}, Landroid/widget/ListAdapter;->getCount()I

    move-result v0

    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mItemCount:I

    :cond_26
    const/4 v0, 0x0

    .line 740
    invoke-virtual {p0, v0}, Lzrc/widget/ZrcAbsListView;->setPressed(Z)V

    .line 741
    iput-boolean v1, p0, Lzrc/widget/ZrcAbsListView;->mIsAttached:Z

    return-void
.end method

.method protected onCreateDrawableState(I)[I
    .registers 5

    .line 697
    iget-boolean v0, p0, Lzrc/widget/ZrcAbsListView;->mIsChildViewEnabled:Z

    if-eqz v0, :cond_9

    .line 698
    invoke-super {p0, p1}, Lzrc/widget/ZrcAdapterView;->onCreateDrawableState(I)[I

    move-result-object p1

    return-object p1

    .line 700
    :cond_9
    sget-object v0, Lzrc/widget/ZrcAbsListView;->ENABLED_STATE_SET:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    add-int/lit8 p1, p1, 0x1

    .line 701
    invoke-super {p0, p1}, Lzrc/widget/ZrcAdapterView;->onCreateDrawableState(I)[I

    move-result-object p1

    .line 703
    array-length v1, p1

    add-int/lit8 v1, v1, -0x1

    :goto_17
    if-ltz v1, :cond_21

    .line 704
    aget v2, p1, v1

    if-ne v2, v0, :cond_1e

    goto :goto_22

    :cond_1e
    add-int/lit8 v1, v1, -0x1

    goto :goto_17

    :cond_21
    const/4 v1, -0x1

    :goto_22
    if-ltz v1, :cond_2d

    add-int/lit8 v0, v1, 0x1

    .line 710
    array-length v2, p1

    sub-int/2addr v2, v1

    add-int/lit8 v2, v2, -0x1

    invoke-static {p1, v0, p1, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_2d
    return-object p1
.end method

.method protected onDetachedFromWindow()V
    .registers 3

    .line 746
    invoke-super {p0}, Lzrc/widget/ZrcAdapterView;->onDetachedFromWindow()V

    .line 747
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

    invoke-virtual {v0}, Lzrc/widget/ZrcAbsListView$RecycleBin;->clear()V

    .line 748
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v0, :cond_16

    iget-object v1, p0, Lzrc/widget/ZrcAbsListView;->mDataSetObserver:Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;

    if-eqz v1, :cond_16

    .line 749
    invoke-interface {v0, v1}, Landroid/widget/ListAdapter;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V

    const/4 v0, 0x0

    .line 750
    iput-object v0, p0, Lzrc/widget/ZrcAbsListView;->mDataSetObserver:Lzrc/widget/ZrcAbsListView$AdapterDataSetObserver;

    .line 752
    :cond_16
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mClearScrollingCache:Ljava/lang/Runnable;

    if-eqz v0, :cond_1d

    .line 753
    invoke-virtual {p0, v0}, Lzrc/widget/ZrcAbsListView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 755
    :cond_1d
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mPerformClick:Lzrc/widget/ZrcAbsListView$PerformClick;

    if-eqz v0, :cond_24

    .line 756
    invoke-virtual {p0, v0}, Lzrc/widget/ZrcAbsListView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 758
    :cond_24
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mTouchModeReset:Ljava/lang/Runnable;

    if-eqz v0, :cond_30

    .line 759
    invoke-virtual {p0, v0}, Lzrc/widget/ZrcAbsListView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 760
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mTouchModeReset:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_30
    const/4 v0, 0x0

    .line 762
    iput-boolean v0, p0, Lzrc/widget/ZrcAbsListView;->mIsAttached:Z

    return-void
.end method

.method protected onFocusChanged(ZILandroid/graphics/Rect;)V
    .registers 4

    .line 316
    invoke-super {p0, p1, p2, p3}, Lzrc/widget/ZrcAdapterView;->onFocusChanged(ZILandroid/graphics/Rect;)V

    if-eqz p1, :cond_22

    .line 317
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->isInTouchMode()Z

    move-result p1

    if-nez p1, :cond_22

    .line 318
    iget-boolean p1, p0, Lzrc/widget/ZrcAbsListView;->mIsAttached:Z

    if-nez p1, :cond_22

    iget-object p1, p0, Lzrc/widget/ZrcAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz p1, :cond_22

    const/4 p1, 0x1

    .line 319
    iput-boolean p1, p0, Lzrc/widget/ZrcAbsListView;->mDataChanged:Z

    .line 320
    iget p1, p0, Lzrc/widget/ZrcAbsListView;->mItemCount:I

    iput p1, p0, Lzrc/widget/ZrcAbsListView;->mOldItemCount:I

    .line 321
    iget-object p1, p0, Lzrc/widget/ZrcAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {p1}, Landroid/widget/ListAdapter;->getCount()I

    move-result p1

    iput p1, p0, Lzrc/widget/ZrcAbsListView;->mItemCount:I

    :cond_22
    return-void
.end method

.method public onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .registers 4

    const/16 v0, 0xc

    .line 1162
    invoke-static {v0}, Lzrc/util/APIUtil;->isSupport(I)Z

    move-result v0

    if-eqz v0, :cond_38

    .line 1163
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v0

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_38

    .line 1164
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_19

    goto :goto_38

    .line 1166
    :cond_19
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_38

    const/16 v0, 0x9

    .line 1168
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-eqz v1, :cond_38

    .line 1170
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getVerticalScrollFactor()F

    move-result v1

    mul-float v0, v0, v1

    float-to-int v0, v0

    .line 1171
    invoke-virtual {p0, v0, v0}, Lzrc/widget/ZrcAbsListView;->trackMotionScroll(II)Z

    move-result v0

    if-nez v0, :cond_38

    const/4 p1, 0x1

    return p1

    .line 1180
    :cond_38
    :goto_38
    invoke-super {p0, p1}, Lzrc/widget/ZrcAdapterView;->onGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 10

    .line 1231
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 1232
    iget-boolean v1, p0, Lzrc/widget/ZrcAbsListView;->mIsAttached:Z

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x1

    if-eqz v0, :cond_5e

    const/4 v3, -0x1

    if-eq v0, v1, :cond_53

    const/4 v4, 0x2

    if-eq v0, v4, :cond_22

    const/4 v1, 0x3

    if-eq v0, v1, :cond_53

    const/4 v1, 0x6

    if-eq v0, v1, :cond_1d

    goto/16 :goto_96

    .line 1290
    :cond_1d
    invoke-direct {p0, p1}, Lzrc/widget/ZrcAbsListView;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V

    goto/16 :goto_96

    .line 1260
    :cond_22
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    const/4 v4, -0x2

    if-ne v0, v4, :cond_28

    return v2

    :cond_28
    if-eqz v0, :cond_2b

    goto :goto_96

    .line 1265
    :cond_2b
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mActivePointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    if-ne v0, v3, :cond_3a

    .line 1268
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mActivePointerId:I

    const/4 v0, 0x0

    .line 1270
    :cond_3a
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    float-to-int v3, v3

    .line 1271
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    float-to-int v0, v0

    .line 1272
    invoke-direct {p0}, Lzrc/widget/ZrcAbsListView;->initVelocityTrackerIfNotExists()V

    .line 1273
    iget-object v4, p0, Lzrc/widget/ZrcAbsListView;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v4, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 1274
    invoke-direct {p0, v3, v0}, Lzrc/widget/ZrcAbsListView;->startScrollIfNeeded(II)Z

    move-result p1

    if-eqz p1, :cond_96

    return v1

    .line 1283
    :cond_53
    iput v3, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    .line 1284
    iput v3, p0, Lzrc/widget/ZrcAbsListView;->mActivePointerId:I

    .line 1285
    invoke-direct {p0}, Lzrc/widget/ZrcAbsListView;->recycleVelocityTracker()V

    .line 1286
    invoke-virtual {p0, v2}, Lzrc/widget/ZrcAbsListView;->reportScrollStateChange(I)V

    goto :goto_96

    .line 1237
    :cond_5e
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    .line 1238
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    float-to-int v3, v3

    .line 1239
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    float-to-int v4, v4

    .line 1240
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v5

    iput v5, p0, Lzrc/widget/ZrcAbsListView;->mActivePointerId:I

    .line 1241
    invoke-virtual {p0, v4}, Lzrc/widget/ZrcAbsListView;->findMotionRow(I)I

    move-result v5

    const/4 v6, 0x5

    const/4 v7, 0x4

    if-eq v0, v7, :cond_83

    if-eq v0, v6, :cond_83

    if-ltz v5, :cond_83

    .line 1244
    iput v5, p0, Lzrc/widget/ZrcAbsListView;->mMotionPosition:I

    .line 1245
    iput v2, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    .line 1246
    invoke-direct {p0}, Lzrc/widget/ZrcAbsListView;->clearScrollingCache()V

    .line 1248
    :cond_83
    iput v3, p0, Lzrc/widget/ZrcAbsListView;->mMotionX:I

    .line 1249
    iput v4, p0, Lzrc/widget/ZrcAbsListView;->mMotionY:I

    .line 1250
    iput v4, p0, Lzrc/widget/ZrcAbsListView;->mLastY:I

    .line 1251
    invoke-direct {p0}, Lzrc/widget/ZrcAbsListView;->initOrResetVelocityTracker()V

    .line 1252
    iget-object v3, p0, Lzrc/widget/ZrcAbsListView;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v3, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    if-eq v0, v7, :cond_97

    if-ne v0, v6, :cond_96

    goto :goto_97

    :cond_96
    :goto_96
    return v2

    :cond_97
    :goto_97
    return v1
.end method

.method protected onLayout(ZIIII)V
    .registers 6

    const/4 p2, 0x1

    .line 432
    iput-boolean p2, p0, Lzrc/widget/ZrcAbsListView;->mInLayout:Z

    const/4 p2, 0x0

    if-eqz p1, :cond_1c

    .line 434
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result p1

    const/4 p3, 0x0

    :goto_b
    if-ge p3, p1, :cond_17

    .line 436
    invoke-virtual {p0, p3}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object p4

    invoke-virtual {p4}, Landroid/view/View;->forceLayout()V

    add-int/lit8 p3, p3, 0x1

    goto :goto_b

    .line 438
    :cond_17
    iget-object p1, p0, Lzrc/widget/ZrcAbsListView;->mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

    invoke-virtual {p1}, Lzrc/widget/ZrcAbsListView$RecycleBin;->markChildrenDirty()V

    .line 440
    :cond_1c
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->layoutChildren()V

    .line 441
    iput-boolean p2, p0, Lzrc/widget/ZrcAbsListView;->mInLayout:Z

    return-void
.end method

.method protected onMeasure(II)V
    .registers 3

    .line 420
    iget-object p1, p0, Lzrc/widget/ZrcAbsListView;->mSelector:Landroid/graphics/drawable/Drawable;

    if-nez p1, :cond_7

    .line 421
    invoke-direct {p0}, Lzrc/widget/ZrcAbsListView;->useDefaultSelector()V

    .line 423
    :cond_7
    iget-object p1, p0, Lzrc/widget/ZrcAbsListView;->mListPadding:Landroid/graphics/Rect;

    .line 424
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getPaddingLeft()I

    move-result p2

    iput p2, p1, Landroid/graphics/Rect;->left:I

    .line 425
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getPaddingTop()I

    move-result p2

    iput p2, p1, Landroid/graphics/Rect;->top:I

    .line 426
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getPaddingRight()I

    move-result p2

    iput p2, p1, Landroid/graphics/Rect;->right:I

    .line 427
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getPaddingBottom()I

    move-result p2

    iput p2, p1, Landroid/graphics/Rect;->bottom:I

    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
    .registers 3

    .line 1909
    check-cast p1, Lzrc/widget/ZrcAbsListView$SavedState;

    .line 1910
    invoke-virtual {p1}, Lzrc/widget/ZrcAbsListView$SavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Lzrc/widget/ZrcAdapterView;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 1911
    invoke-static {p1}, Lzrc/widget/ZrcAbsListView$SavedState;->access$1100(Lzrc/widget/ZrcAbsListView$SavedState;)I

    move-result p1

    iput p1, p0, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    .line 1912
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->requestLayout()V

    .line 1913
    iget-object p1, p0, Lzrc/widget/ZrcAbsListView;->mFlingRunnable:Lzrc/widget/ZrcAbsListView$FlingRunnable;

    if-eqz p1, :cond_19

    .line 1914
    invoke-virtual {p1}, Lzrc/widget/ZrcAbsListView$FlingRunnable;->scrollToAdjustViewsUpOrDown()Z

    :cond_19
    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
    .registers 3

    .line 1901
    invoke-super {p0}, Lzrc/widget/ZrcAdapterView;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 1902
    new-instance v1, Lzrc/widget/ZrcAbsListView$SavedState;

    invoke-direct {v1, v0}, Lzrc/widget/ZrcAbsListView$SavedState;-><init>(Landroid/os/Parcelable;)V

    .line 1903
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    invoke-static {v1, v0}, Lzrc/widget/ZrcAbsListView$SavedState;->access$1102(Lzrc/widget/ZrcAbsListView$SavedState;I)I

    return-object v1
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 624
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result p1

    if-lez p1, :cond_9

    const/4 p1, 0x1

    .line 625
    iput-boolean p1, p0, Lzrc/widget/ZrcAbsListView;->mDataChanged:Z

    :cond_9
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 7

    const/4 v0, 0x0

    .line 916
    :try_start_1
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->isEnabled()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_16

    .line 917
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->isClickable()Z

    move-result p1

    if-nez p1, :cond_14

    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->isLongClickable()Z

    move-result p1

    if-eqz p1, :cond_15

    :cond_14
    const/4 v0, 0x1

    :cond_15
    return v0

    .line 919
    :cond_16
    iget-boolean v1, p0, Lzrc/widget/ZrcAbsListView;->mIsAttached:Z

    if-nez v1, :cond_1b

    return v0

    .line 922
    :cond_1b
    invoke-direct {p0}, Lzrc/widget/ZrcAbsListView;->initVelocityTrackerIfNotExists()V

    .line 923
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v1, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 924
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-eqz v1, :cond_7b

    if-eq v1, v2, :cond_77

    const/4 v3, 0x2

    if-eq v1, v3, :cond_73

    const/4 v3, 0x3

    if-eq v1, v3, :cond_6f

    const/4 v3, 0x5

    if-eq v1, v3, :cond_4a

    const/4 v3, 0x6

    if-eq v1, v3, :cond_38

    goto :goto_7e

    .line 943
    :cond_38
    invoke-direct {p0, p1}, Lzrc/widget/ZrcAbsListView;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V

    .line 944
    iget p1, p0, Lzrc/widget/ZrcAbsListView;->mMotionX:I

    .line 945
    iget v1, p0, Lzrc/widget/ZrcAbsListView;->mMotionY:I

    .line 946
    invoke-virtual {p0, p1, v1}, Lzrc/widget/ZrcAbsListView;->pointToPosition(II)I

    move-result p1

    if-ltz p1, :cond_47

    .line 948
    iput p1, p0, Lzrc/widget/ZrcAbsListView;->mMotionPosition:I

    .line 950
    :cond_47
    iput v1, p0, Lzrc/widget/ZrcAbsListView;->mLastY:I

    goto :goto_7e

    .line 954
    :cond_4a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    .line 955
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    .line 956
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    float-to-int v4, v4

    .line 957
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    float-to-int p1, p1

    .line 958
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mMotionCorrection:I

    .line 959
    iput v3, p0, Lzrc/widget/ZrcAbsListView;->mActivePointerId:I

    .line 960
    iput v4, p0, Lzrc/widget/ZrcAbsListView;->mMotionX:I

    .line 961
    iput p1, p0, Lzrc/widget/ZrcAbsListView;->mMotionY:I

    .line 962
    invoke-virtual {p0, v4, p1}, Lzrc/widget/ZrcAbsListView;->pointToPosition(II)I

    move-result v1

    if-ltz v1, :cond_6c

    .line 964
    iput v1, p0, Lzrc/widget/ZrcAbsListView;->mMotionPosition:I

    .line 966
    :cond_6c
    iput p1, p0, Lzrc/widget/ZrcAbsListView;->mLastY:I

    goto :goto_7e

    .line 939
    :cond_6f
    invoke-direct {p0}, Lzrc/widget/ZrcAbsListView;->onTouchCancel()V

    goto :goto_7e

    .line 931
    :cond_73
    invoke-direct {p0, p1}, Lzrc/widget/ZrcAbsListView;->onTouchMove(Landroid/view/MotionEvent;)V

    goto :goto_7e

    .line 935
    :cond_77
    invoke-direct {p0, p1}, Lzrc/widget/ZrcAbsListView;->onTouchUp(Landroid/view/MotionEvent;)V

    goto :goto_7e

    .line 927
    :cond_7b
    invoke-direct {p0, p1}, Lzrc/widget/ZrcAbsListView;->onTouchDown(Landroid/view/MotionEvent;)V
    :try_end_7e
    .catchall {:try_start_1 .. :try_end_7e} :catchall_7f

    :goto_7e
    return v2

    :catchall_7f
    move-exception p1

    .line 972
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method

.method public onTouchModeChanged(Z)V
    .registers 2

    if-eqz p1, :cond_14

    .line 906
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getHeight()I

    move-result p1

    if-lez p1, :cond_11

    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result p1

    if-lez p1, :cond_11

    .line 907
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->layoutChildren()V

    .line 909
    :cond_11
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->updateSelectorState()V

    :cond_14
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .registers 6

    .line 768
    invoke-super {p0, p1}, Lzrc/widget/ZrcAdapterView;->onWindowFocusChanged(Z)V

    .line 769
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->isInTouchMode()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    const/4 v2, 0x0

    if-nez p1, :cond_10

    .line 771
    invoke-virtual {p0, v2}, Lzrc/widget/ZrcAbsListView;->setChildrenDrawingCacheEnabled(Z)V

    goto :goto_1f

    .line 773
    :cond_10
    iget p1, p0, Lzrc/widget/ZrcAbsListView;->mLastTouchMode:I

    if-eq v0, p1, :cond_1f

    const/4 v3, -0x1

    if-eq p1, v3, :cond_1f

    if-ne v0, v1, :cond_1a

    goto :goto_1f

    .line 777
    :cond_1a
    iput v2, p0, Lzrc/widget/ZrcAbsListView;->mLayoutMode:I

    .line 778
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->layoutChildren()V

    .line 782
    :cond_1f
    :goto_1f
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mLastTouchMode:I

    return-void
.end method

.method public performItemClick(Landroid/view/View;IJ)Z
    .registers 5

    .line 256
    invoke-super {p0, p1, p2, p3, p4}, Lzrc/widget/ZrcAdapterView;->performItemClick(Landroid/view/View;IJ)Z

    move-result p1

    or-int/lit8 p1, p1, 0x0

    return p1
.end method

.method performLongPress(Landroid/view/View;IJ)Z
    .registers 13

    .line 798
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mOnItemLongClickListener:Lzrc/widget/ZrcListView$OnItemLongClickListener;

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    .line 799
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView;->mOnItemLongClickListener:Lzrc/widget/ZrcListView$OnItemLongClickListener;

    move-object v3, p0

    check-cast v3, Lzrc/widget/ZrcListView;

    move-object v4, p1

    move v5, p2

    move-wide v6, p3

    invoke-interface/range {v2 .. v7}, Lzrc/widget/ZrcListView$OnItemLongClickListener;->onItemLongClick(Lzrc/widget/ZrcListView;Landroid/view/View;IJ)Z

    move-result p1

    goto :goto_13

    :cond_12
    const/4 p1, 0x0

    :goto_13
    if-eqz p1, :cond_18

    .line 803
    invoke-virtual {p0, v1}, Lzrc/widget/ZrcAbsListView;->performHapticFeedback(I)Z

    :cond_18
    return p1
.end method

.method public pointToPosition(II)I
    .registers 7

    .line 813
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mTouchFrame:Landroid/graphics/Rect;

    if-nez v0, :cond_b

    .line 815
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lzrc/widget/ZrcAbsListView;->mTouchFrame:Landroid/graphics/Rect;

    .line 818
    :cond_b
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_11
    if-ltz v1, :cond_2d

    .line 820
    invoke-virtual {p0, v1}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 821
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_2a

    .line 822
    invoke-virtual {v2, v0}, Landroid/view/View;->getHitRect(Landroid/graphics/Rect;)V

    .line 823
    invoke-virtual {v0, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 824
    iget p1, p0, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    add-int/2addr p1, v1

    return p1

    :cond_2a
    add-int/lit8 v1, v1, -0x1

    goto :goto_11

    :cond_2d
    const/4 p1, -0x1

    return p1
.end method

.method public pointToRowId(II)J
    .registers 3

    .line 832
    invoke-virtual {p0, p1, p2}, Lzrc/widget/ZrcAbsListView;->pointToPosition(II)I

    move-result p1

    if-ltz p1, :cond_d

    .line 834
    iget-object p2, p0, Lzrc/widget/ZrcAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {p2, p1}, Landroid/widget/ListAdapter;->getItemId(I)J

    move-result-wide p1

    return-wide p1

    :cond_d
    const-wide/high16 p1, -0x8000000000000000L

    return-wide p1
.end method

.method positionSelector(ILandroid/view/View;)V
    .registers 7

    const/4 v0, -0x1

    if-eq p1, v0, :cond_5

    .line 533
    iput p1, p0, Lzrc/widget/ZrcAbsListView;->mSelectorPosition:I

    .line 535
    :cond_5
    iget-object p1, p0, Lzrc/widget/ZrcAbsListView;->mSelectorRect:Landroid/graphics/Rect;

    .line 536
    invoke-virtual {p0, p1}, Lzrc/widget/ZrcAbsListView;->invalidate(Landroid/graphics/Rect;)V

    .line 537
    invoke-virtual {p2}, Landroid/view/View;->getLeft()I

    move-result v0

    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result v1

    invoke-virtual {p2}, Landroid/view/View;->getRight()I

    move-result v2

    .line 538
    invoke-virtual {p2}, Landroid/view/View;->getBottom()I

    move-result v3

    .line 537
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    .line 539
    invoke-virtual {p0, p1}, Lzrc/widget/ZrcAbsListView;->invalidate(Landroid/graphics/Rect;)V

    .line 540
    iget-boolean p1, p0, Lzrc/widget/ZrcAbsListView;->mIsChildViewEnabled:Z

    .line 541
    invoke-virtual {p2}, Landroid/view/View;->isEnabled()Z

    move-result p2

    if-eq p2, p1, :cond_2c

    xor-int/lit8 p1, p1, 0x1

    .line 542
    iput-boolean p1, p0, Lzrc/widget/ZrcAbsListView;->mIsChildViewEnabled:Z

    :cond_2c
    return-void
.end method

.method public reclaimViews(Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 1738
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result v0

    .line 1739
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView;->mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

    invoke-static {v1}, Lzrc/widget/ZrcAbsListView$RecycleBin;->access$600(Lzrc/widget/ZrcAbsListView$RecycleBin;)Lzrc/widget/ZrcAbsListView$RecyclerListener;

    move-result-object v1

    const/4 v2, 0x0

    :goto_b
    if-ge v2, v0, :cond_2e

    .line 1741
    invoke-virtual {p0, v2}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 1742
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Lzrc/widget/ZrcAbsListView$LayoutParams;

    if-eqz v4, :cond_2b

    .line 1743
    iget-object v5, p0, Lzrc/widget/ZrcAbsListView;->mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

    iget v4, v4, Lzrc/widget/ZrcAbsListView$LayoutParams;->viewType:I

    invoke-virtual {v5, v4}, Lzrc/widget/ZrcAbsListView$RecycleBin;->shouldRecycleViewType(I)Z

    move-result v4

    if-eqz v4, :cond_2b

    .line 1744
    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v1, :cond_2b

    .line 1746
    invoke-interface {v1, v3}, Lzrc/widget/ZrcAbsListView$RecyclerListener;->onMovedToScrapHeap(Landroid/view/View;)V

    :cond_2b
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 1750
    :cond_2e
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

    invoke-virtual {v0, p1}, Lzrc/widget/ZrcAbsListView$RecycleBin;->reclaimScrapViews(Ljava/util/List;)V

    .line 1751
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->removeAllViewsInLayout()V

    return-void
.end method

.method public refresh()V
    .registers 2

    .line 1772
    new-instance v0, Lzrc/widget/ZrcAbsListView$4;

    invoke-direct {v0, p0}, Lzrc/widget/ZrcAbsListView$4;-><init>(Lzrc/widget/ZrcAbsListView;)V

    invoke-virtual {p0, v0}, Lzrc/widget/ZrcAbsListView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public bridge synthetic removeAllViews()V
    .registers 1

    .line 43
    invoke-super {p0}, Lzrc/widget/ZrcAdapterView;->removeAllViews()V

    return-void
.end method

.method public bridge synthetic removeView(Landroid/view/View;)V
    .registers 2

    .line 43
    invoke-super {p0, p1}, Lzrc/widget/ZrcAdapterView;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public bridge synthetic removeViewAt(I)V
    .registers 2

    .line 43
    invoke-super {p0, p1}, Lzrc/widget/ZrcAdapterView;->removeViewAt(I)V

    return-void
.end method

.method reportScrollStateChange(I)V
    .registers 3

    .line 1327
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mLastScrollState:I

    if-eq p1, v0, :cond_d

    .line 1328
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mOnScrollListener:Lzrc/widget/ZrcListView$OnScrollListener;

    if-eqz v0, :cond_d

    .line 1329
    iput p1, p0, Lzrc/widget/ZrcAbsListView;->mLastScrollState:I

    .line 1330
    invoke-interface {v0, p0, p1}, Lzrc/widget/ZrcListView$OnScrollListener;->onScrollStateChanged(Lzrc/widget/ZrcAbsListView;I)V

    :cond_d
    return-void
.end method

.method public requestDisallowInterceptTouchEvent(Z)V
    .registers 2

    if-eqz p1, :cond_5

    .line 1224
    invoke-direct {p0}, Lzrc/widget/ZrcAbsListView;->recycleVelocityTracker()V

    .line 1226
    :cond_5
    invoke-super {p0, p1}, Lzrc/widget/ZrcAdapterView;->requestDisallowInterceptTouchEvent(Z)V

    return-void
.end method

.method public requestLayout()V
    .registers 2

    .line 328
    iget-boolean v0, p0, Lzrc/widget/ZrcAbsListView;->mBlockLayoutRequests:Z

    if-nez v0, :cond_b

    iget-boolean v0, p0, Lzrc/widget/ZrcAbsListView;->mInLayout:Z

    if-nez v0, :cond_b

    .line 329
    invoke-super {p0}, Lzrc/widget/ZrcAdapterView;->requestLayout()V

    :cond_b
    return-void
.end method

.method requestLayoutIfNecessary()V
    .registers 2

    .line 306
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result v0

    if-lez v0, :cond_f

    .line 307
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->resetList()V

    .line 308
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->requestLayout()V

    .line 309
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->invalidate()V

    :cond_f
    return-void
.end method

.method public reset()V
    .registers 4

    .line 1834
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mZrcHeader:Lzrc/widget/Headable;

    if-eqz v0, :cond_a

    const/4 v1, 0x0

    const-string v2, ""

    .line 1835
    invoke-interface {v0, v1, v2}, Lzrc/widget/Headable;->stateChange(ILjava/lang/String;)V

    :cond_a
    return-void
.end method

.method resetList()V
    .registers 4

    .line 334
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->removeAllViewsInLayout()V

    const/4 v0, 0x0

    .line 335
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    .line 336
    iget v1, p0, Lzrc/widget/ZrcAbsListView;->mFirstTopOffset:I

    iget-object v2, p0, Lzrc/widget/ZrcAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    add-int/2addr v1, v2

    iput v1, p0, Lzrc/widget/ZrcAbsListView;->mFirstTop:I

    .line 337
    iput-boolean v0, p0, Lzrc/widget/ZrcAbsListView;->mDataChanged:Z

    const/4 v0, 0x0

    .line 338
    iput-object v0, p0, Lzrc/widget/ZrcAbsListView;->mPositionScrollAfterLayout:Ljava/lang/Runnable;

    const/4 v0, -0x1

    .line 339
    iput v0, p0, Lzrc/widget/ZrcAbsListView;->mSelectorPosition:I

    .line 340
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mSelectorRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->setEmpty()V

    .line 341
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->invalidate()V

    return-void
.end method

.method public scrollListBy(I)V
    .registers 2

    neg-int p1, p1

    .line 1413
    invoke-virtual {p0, p1, p1}, Lzrc/widget/ZrcAbsListView;->trackMotionScroll(II)Z

    return-void
.end method

.method protected scrollToAdjustViewsUpOrDown()V
    .registers 2

    .line 1336
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mFlingRunnable:Lzrc/widget/ZrcAbsListView$FlingRunnable;

    if-eqz v0, :cond_7

    .line 1337
    invoke-virtual {v0}, Lzrc/widget/ZrcAbsListView$FlingRunnable;->scrollToAdjustViewsUpOrDown()Z

    :cond_7
    return-void
.end method

.method public bridge synthetic setAdapter(Landroid/widget/Adapter;)V
    .registers 2

    .line 43
    check-cast p1, Landroid/widget/ListAdapter;

    invoke-virtual {p0, p1}, Lzrc/widget/ZrcAbsListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method public setAdapter(Landroid/widget/ListAdapter;)V
    .registers 2

    if-eqz p1, :cond_a

    .line 247
    iget-object p1, p0, Lzrc/widget/ZrcAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {p1}, Landroid/widget/ListAdapter;->hasStableIds()Z

    move-result p1

    iput-boolean p1, p0, Lzrc/widget/ZrcAbsListView;->mAdapterHasStableIds:Z

    :cond_a
    return-void
.end method

.method public setCacheColorHint(I)V
    .registers 5

    .line 1726
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mCacheColorHint:I

    if-eq p1, v0, :cond_1c

    .line 1727
    iput p1, p0, Lzrc/widget/ZrcAbsListView;->mCacheColorHint:I

    .line 1728
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_b
    if-ge v1, v0, :cond_17

    .line 1730
    invoke-virtual {p0, v1}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/view/View;->setDrawingCacheBackgroundColor(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 1732
    :cond_17
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

    invoke-virtual {v0, p1}, Lzrc/widget/ZrcAbsListView$RecycleBin;->setCacheColorHint(I)V

    :cond_1c
    return-void
.end method

.method public setDrawSelectorOnTop(Z)V
    .registers 2

    .line 653
    iput-boolean p1, p0, Lzrc/widget/ZrcAbsListView;->mDrawSelectorOnTop:Z

    return-void
.end method

.method public bridge synthetic setEmptyView(Landroid/view/View;)V
    .registers 2

    .line 43
    invoke-super {p0, p1}, Lzrc/widget/ZrcAdapterView;->setEmptyView(Landroid/view/View;)V

    return-void
.end method

.method public setFirstTopOffset(I)V
    .registers 2

    .line 1892
    iput p1, p0, Lzrc/widget/ZrcAbsListView;->mFirstTopOffset:I

    return-void
.end method

.method public bridge synthetic setFocusable(Z)V
    .registers 2

    .line 43
    invoke-super {p0, p1}, Lzrc/widget/ZrcAdapterView;->setFocusable(Z)V

    return-void
.end method

.method public bridge synthetic setFocusableInTouchMode(Z)V
    .registers 2

    .line 43
    invoke-super {p0, p1}, Lzrc/widget/ZrcAdapterView;->setFocusableInTouchMode(Z)V

    return-void
.end method

.method public setFootable(Lzrc/widget/Footable;)V
    .registers 2

    .line 1888
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView;->mZrcFooter:Lzrc/widget/Footable;

    return-void
.end method

.method public setFriction(F)V
    .registers 3

    .line 1343
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mFlingRunnable:Lzrc/widget/ZrcAbsListView$FlingRunnable;

    if-nez v0, :cond_b

    .line 1344
    new-instance v0, Lzrc/widget/ZrcAbsListView$FlingRunnable;

    invoke-direct {v0, p0}, Lzrc/widget/ZrcAbsListView$FlingRunnable;-><init>(Lzrc/widget/ZrcAbsListView;)V

    iput-object v0, p0, Lzrc/widget/ZrcAbsListView;->mFlingRunnable:Lzrc/widget/ZrcAbsListView$FlingRunnable;

    .line 1346
    :cond_b
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mFlingRunnable:Lzrc/widget/ZrcAbsListView$FlingRunnable;

    invoke-static {v0}, Lzrc/widget/ZrcAbsListView$FlingRunnable;->access$100(Lzrc/widget/ZrcAbsListView$FlingRunnable;)Landroid/widget/Scroller;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/Scroller;->setFriction(F)V

    return-void
.end method

.method public setHeadable(Lzrc/widget/Headable;)V
    .registers 2

    .line 1880
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView;->mZrcHeader:Lzrc/widget/Headable;

    return-void
.end method

.method public setLastBottomOffset(I)V
    .registers 2

    .line 1896
    iput p1, p0, Lzrc/widget/ZrcAbsListView;->mLastBottomOffset:I

    return-void
.end method

.method public setLoadMoreSuccess()V
    .registers 2

    const/4 v0, 0x0

    .line 1760
    iput-boolean v0, p0, Lzrc/widget/ZrcAbsListView;->isLoadingMore:Z

    return-void
.end method

.method public bridge synthetic setOnClickListener(Landroid/view/View$OnClickListener;)V
    .registers 2

    .line 43
    invoke-super {p0, p1}, Lzrc/widget/ZrcAdapterView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public bridge synthetic setOnItemClickListener(Lzrc/widget/ZrcListView$OnItemClickListener;)V
    .registers 2

    .line 43
    invoke-super {p0, p1}, Lzrc/widget/ZrcAdapterView;->setOnItemClickListener(Lzrc/widget/ZrcListView$OnItemClickListener;)V

    return-void
.end method

.method public bridge synthetic setOnItemLongClickListener(Lzrc/widget/ZrcListView$OnItemLongClickListener;)V
    .registers 2

    .line 43
    invoke-super {p0, p1}, Lzrc/widget/ZrcAdapterView;->setOnItemLongClickListener(Lzrc/widget/ZrcListView$OnItemLongClickListener;)V

    return-void
.end method

.method public setOnLoadMoreStartListener(Lzrc/widget/ZrcListView$OnStartListener;)V
    .registers 2

    .line 1810
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView;->onLoadMoreStart:Lzrc/widget/ZrcListView$OnStartListener;

    return-void
.end method

.method public setOnRefreshStartListener(Lzrc/widget/ZrcListView$OnStartListener;)V
    .registers 2

    .line 1806
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView;->onRefreshStart:Lzrc/widget/ZrcListView$OnStartListener;

    return-void
.end method

.method public setOnScrollListener(Lzrc/widget/ZrcListView$OnScrollListener;)V
    .registers 2

    .line 271
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView;->mOnScrollListener:Lzrc/widget/ZrcListView$OnScrollListener;

    .line 272
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->invokeOnItemScrollListener()V

    return-void
.end method

.method public setOnScrollStateListener(Lzrc/widget/ZrcListView$OnScrollStateListener;)V
    .registers 2

    .line 1814
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView;->onScrollStateListener:Lzrc/widget/ZrcListView$OnScrollStateListener;

    return-void
.end method

.method protected setRecyclerListener(Lzrc/widget/ZrcAbsListView$RecyclerListener;)V
    .registers 3

    .line 1802
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

    invoke-static {v0, p1}, Lzrc/widget/ZrcAbsListView$RecycleBin;->access$602(Lzrc/widget/ZrcAbsListView$RecycleBin;Lzrc/widget/ZrcAbsListView$RecyclerListener;)Lzrc/widget/ZrcAbsListView$RecyclerListener;

    return-void
.end method

.method public setRefreshFail()V
    .registers 2

    const-string v0, "\u5237\u65b0\u5931\u8d25"

    .line 1826
    invoke-virtual {p0, v0}, Lzrc/widget/ZrcAbsListView;->setRefreshFail(Ljava/lang/String;)V

    return-void
.end method

.method public setRefreshFail(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x3

    .line 1830
    invoke-direct {p0, p1, v0}, Lzrc/widget/ZrcAbsListView;->setRefreshDone(Ljava/lang/String;I)V

    return-void
.end method

.method public setRefreshSuccess()V
    .registers 2

    const-string v0, "\u5237\u65b0\u6210\u529f"

    .line 1818
    invoke-virtual {p0, v0}, Lzrc/widget/ZrcAbsListView;->setRefreshSuccess(Ljava/lang/String;)V

    return-void
.end method

.method public setRefreshSuccess(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x2

    .line 1822
    invoke-direct {p0, p1, v0}, Lzrc/widget/ZrcAbsListView;->setRefreshDone(Ljava/lang/String;I)V

    return-void
.end method

.method public setScrollIndicators(Landroid/view/View;Landroid/view/View;)V
    .registers 3

    .line 675
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView;->mScrollUp:Landroid/view/View;

    .line 676
    iput-object p2, p0, Lzrc/widget/ZrcAbsListView;->mScrollDown:Landroid/view/View;

    return-void
.end method

.method public setScrollY(I)V
    .registers 3

    const/16 v0, 0xe

    .line 1193
    invoke-static {v0}, Lzrc/util/APIUtil;->isSupport(I)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1194
    invoke-super {p0, p1}, Lzrc/widget/ZrcAdapterView;->setScrollY(I)V

    goto :goto_13

    .line 1196
    :cond_c
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getScrollX()I

    move-result v0

    invoke-virtual {p0, v0, p1}, Lzrc/widget/ZrcAbsListView;->scrollTo(II)V

    :goto_13
    return-void
.end method

.method public setScrollingCacheEnabled(Z)V
    .registers 3

    .line 289
    iget-boolean v0, p0, Lzrc/widget/ZrcAbsListView;->mScrollingCacheEnabled:Z

    if-eqz v0, :cond_9

    if-nez p1, :cond_9

    .line 290
    invoke-direct {p0}, Lzrc/widget/ZrcAbsListView;->clearScrollingCache()V

    .line 292
    :cond_9
    iput-boolean p1, p0, Lzrc/widget/ZrcAbsListView;->mScrollingCacheEnabled:Z

    return-void
.end method

.method public setSelector(I)V
    .registers 3

    .line 657
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lzrc/widget/ZrcAbsListView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setSelector(Landroid/graphics/drawable/Drawable;)V
    .registers 4

    .line 665
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mSelector:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_d

    const/4 v1, 0x0

    .line 666
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 667
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mSelector:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0}, Lzrc/widget/ZrcAbsListView;->unscheduleDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 669
    :cond_d
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView;->mSelector:Landroid/graphics/drawable/Drawable;

    .line 670
    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 671
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->updateSelectorState()V

    return-void
.end method

.method public setSmoothScrollbarEnabled(Z)V
    .registers 2

    .line 267
    iput-boolean p1, p0, Lzrc/widget/ZrcAbsListView;->mSmoothScrollbarEnabled:Z

    return-void
.end method

.method public setTranscriptMode(I)V
    .registers 2

    .line 1712
    iput p1, p0, Lzrc/widget/ZrcAbsListView;->mTranscriptMode:I

    return-void
.end method

.method public setVelocityScale(F)V
    .registers 2

    .line 1350
    iput p1, p0, Lzrc/widget/ZrcAbsListView;->mVelocityScale:F

    return-void
.end method

.method shouldShowSelector()Z
    .registers 2

    .line 640
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->isInTouchMode()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 641
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->touchModeDrawsInPressedState()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->isPressed()Z

    move-result v0

    if-eqz v0, :cond_13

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

.method public smoothScrollBy(II)V
    .registers 4

    const/4 v0, 0x0

    .line 1354
    invoke-virtual {p0, p1, p2, v0}, Lzrc/widget/ZrcAbsListView;->smoothScrollBy(IIZ)V

    return-void
.end method

.method smoothScrollBy(IIZ)V
    .registers 10

    .line 1358
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mFlingRunnable:Lzrc/widget/ZrcAbsListView$FlingRunnable;

    if-nez v0, :cond_b

    .line 1359
    new-instance v0, Lzrc/widget/ZrcAbsListView$FlingRunnable;

    invoke-direct {v0, p0}, Lzrc/widget/ZrcAbsListView$FlingRunnable;-><init>(Lzrc/widget/ZrcAbsListView;)V

    iput-object v0, p0, Lzrc/widget/ZrcAbsListView;->mFlingRunnable:Lzrc/widget/ZrcAbsListView$FlingRunnable;

    .line 1361
    :cond_b
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    .line 1362
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result v1

    add-int v2, v0, v1

    .line 1364
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getPaddingTop()I

    move-result v3

    .line 1365
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getHeight()I

    move-result v4

    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getPaddingBottom()I

    move-result v5

    sub-int/2addr v4, v5

    if-eqz p1, :cond_54

    .line 1366
    iget v5, p0, Lzrc/widget/ZrcAbsListView;->mItemCount:I

    if-eqz v5, :cond_54

    if-eqz v1, :cond_54

    if-nez v0, :cond_37

    const/4 v0, 0x0

    .line 1369
    invoke-virtual {p0, v0}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    if-ne v0, v3, :cond_37

    if-ltz p1, :cond_54

    :cond_37
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mItemCount:I

    if-ne v2, v0, :cond_4a

    add-int/lit8 v1, v1, -0x1

    .line 1371
    invoke-virtual {p0, v1}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v0

    if-ne v0, v4, :cond_4a

    if-lez p1, :cond_4a

    goto :goto_54

    :cond_4a
    const/4 v0, 0x2

    .line 1374
    invoke-virtual {p0, v0}, Lzrc/widget/ZrcAbsListView;->reportScrollStateChange(I)V

    .line 1375
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mFlingRunnable:Lzrc/widget/ZrcAbsListView$FlingRunnable;

    invoke-virtual {v0, p1, p2, p3}, Lzrc/widget/ZrcAbsListView$FlingRunnable;->startScroll(IIZ)V

    goto :goto_59

    .line 1372
    :cond_54
    :goto_54
    iget-object p1, p0, Lzrc/widget/ZrcAbsListView;->mFlingRunnable:Lzrc/widget/ZrcAbsListView$FlingRunnable;

    invoke-virtual {p1}, Lzrc/widget/ZrcAbsListView$FlingRunnable;->endFling()V

    :goto_59
    return-void
.end method

.method public startLoadMore()V
    .registers 2

    const/4 v0, 0x0

    .line 1755
    iput-boolean v0, p0, Lzrc/widget/ZrcAbsListView;->isLoadingMore:Z

    const/4 v0, 0x1

    .line 1756
    iput-boolean v0, p0, Lzrc/widget/ZrcAbsListView;->isLoadMoreOn:Z

    return-void
.end method

.method public stopLoadMore()V
    .registers 2

    const/4 v0, 0x0

    .line 1764
    iput-boolean v0, p0, Lzrc/widget/ZrcAbsListView;->isLoadingMore:Z

    .line 1765
    iput-boolean v0, p0, Lzrc/widget/ZrcAbsListView;->isLoadMoreOn:Z

    .line 1766
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mFlingRunnable:Lzrc/widget/ZrcAbsListView$FlingRunnable;

    if-eqz v0, :cond_c

    .line 1767
    invoke-virtual {v0}, Lzrc/widget/ZrcAbsListView$FlingRunnable;->scrollToAdjustViewsUpOrDown()Z

    :cond_c
    return-void
.end method

.method touchModeDrawsInPressedState()Z
    .registers 4

    .line 630
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_a

    const/4 v2, 0x2

    if-eq v0, v2, :cond_a

    const/4 v0, 0x0

    return v0

    :cond_a
    return v1
.end method

.method trackMotionScroll(II)Z
    .registers 23

    move-object/from16 v0, p0

    move/from16 v1, p2

    .line 1437
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result v2

    .line 1438
    iget v3, v0, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    const/4 v4, 0x0

    if-nez v2, :cond_10

    .line 1439
    iget v5, v0, Lzrc/widget/ZrcAbsListView;->mFirstTop:I

    goto :goto_18

    :cond_10
    invoke-virtual {v0, v4}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 1440
    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    move-result v5

    :goto_18
    if-nez v2, :cond_1c

    move v6, v5

    goto :goto_26

    :cond_1c
    add-int/lit8 v6, v2, -0x1

    .line 1442
    invoke-virtual {v0, v6}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v6

    :goto_26
    add-int v7, v3, v2

    .line 1443
    iget v8, v0, Lzrc/widget/ZrcAbsListView;->mItemCount:I

    const/4 v9, 0x1

    sub-int/2addr v8, v9

    if-lt v7, v8, :cond_43

    .line 1444
    iget-boolean v8, v0, Lzrc/widget/ZrcAbsListView;->isRefreshing:Z

    if-nez v8, :cond_43

    iget-boolean v8, v0, Lzrc/widget/ZrcAbsListView;->isLoadingMore:Z

    if-nez v8, :cond_43

    iget-boolean v8, v0, Lzrc/widget/ZrcAbsListView;->isLoadMoreOn:Z

    if-eqz v8, :cond_43

    iget-object v8, v0, Lzrc/widget/ZrcAbsListView;->onLoadMoreStart:Lzrc/widget/ZrcListView$OnStartListener;

    if-eqz v8, :cond_43

    .line 1446
    iput-boolean v9, v0, Lzrc/widget/ZrcAbsListView;->isLoadingMore:Z

    .line 1447
    invoke-interface {v8}, Lzrc/widget/ZrcListView$OnStartListener;->onStart()V

    .line 1450
    :cond_43
    iget-boolean v8, v0, Lzrc/widget/ZrcAbsListView;->isRefreshing:Z

    if-nez v8, :cond_4b

    iget-boolean v8, v0, Lzrc/widget/ZrcAbsListView;->isLoadingMore:Z

    if-eqz v8, :cond_54

    .line 1451
    :cond_4b
    iget-object v8, v0, Lzrc/widget/ZrcAbsListView;->mZrcFooter:Lzrc/widget/Footable;

    if-eqz v8, :cond_54

    .line 1452
    invoke-interface {v8}, Lzrc/widget/Footable;->getHeight()I

    move-result v8

    add-int/2addr v6, v8

    .line 1455
    :cond_54
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->getPaddingBottom()I

    move-result v8

    .line 1456
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->getPaddingTop()I

    move-result v10

    .line 1457
    iget-object v11, v0, Lzrc/widget/ZrcAbsListView;->mListPadding:Landroid/graphics/Rect;

    rsub-int/lit8 v12, v5, 0x0

    .line 1461
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->getHeight()I

    move-result v13

    sub-int/2addr v13, v4

    sub-int v13, v6, v13

    .line 1463
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->getHeight()I

    move-result v14

    sub-int/2addr v14, v8

    sub-int/2addr v14, v10

    if-gez v1, :cond_76

    sub-int/2addr v14, v9

    neg-int v8, v14

    .line 1465
    invoke-static {v8, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_7b

    :cond_76
    sub-int/2addr v14, v9

    .line 1467
    invoke-static {v14, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 1469
    :goto_7b
    iget-object v8, v0, Lzrc/widget/ZrcAbsListView;->mZrcHeader:Lzrc/widget/Headable;

    .line 1470
    iget v10, v0, Lzrc/widget/ZrcAbsListView;->mItemCount:I

    if-ne v2, v10, :cond_8b

    sub-int v10, v6, v5

    .line 1471
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->getHeight()I

    move-result v14

    if-ge v10, v14, :cond_8b

    const/4 v10, 0x1

    goto :goto_8c

    :cond_8b
    const/4 v10, 0x0

    .line 1472
    :goto_8c
    iget v14, v11, Landroid/graphics/Rect;->top:I

    iget v15, v0, Lzrc/widget/ZrcAbsListView;->mFirstTopOffset:I

    add-int/2addr v14, v15

    iget-boolean v15, v0, Lzrc/widget/ZrcAbsListView;->showHeader:Z

    if-eqz v15, :cond_9a

    .line 1474
    invoke-interface {v8}, Lzrc/widget/Headable;->getHeight()I

    move-result v15

    goto :goto_9b

    :cond_9a
    const/4 v15, 0x0

    :goto_9b
    add-int/2addr v14, v15

    sub-int v14, v5, v14

    if-eqz v10, :cond_a5

    .line 1475
    iget v6, v11, Landroid/graphics/Rect;->top:I

    sub-int v6, v5, v6

    goto :goto_b0

    .line 1476
    :cond_a5
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->getHeight()I

    move-result v15

    sub-int/2addr v6, v15

    iget v15, v11, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v6, v15

    iget v15, v0, Lzrc/widget/ZrcAbsListView;->mLastBottomOffset:I

    add-int/2addr v6, v15

    :goto_b0
    if-nez v3, :cond_b6

    if-lez v14, :cond_b6

    const/4 v15, 0x1

    goto :goto_b7

    :cond_b6
    const/4 v15, 0x0

    .line 1479
    :goto_b7
    iget v4, v0, Lzrc/widget/ZrcAbsListView;->mItemCount:I

    if-ne v7, v4, :cond_bf

    if-gez v6, :cond_bf

    const/4 v4, 0x1

    goto :goto_c0

    :cond_bf
    const/4 v4, 0x0

    :goto_c0
    if-eqz v15, :cond_c6

    if-lez v1, :cond_c6

    const/4 v7, 0x1

    goto :goto_c7

    :cond_c6
    const/4 v7, 0x0

    :goto_c7
    if-eqz v4, :cond_ce

    if-gtz v1, :cond_ce

    const/16 v16, 0x1

    goto :goto_d0

    :cond_ce
    const/16 v16, 0x0

    :goto_d0
    const/4 v9, 0x4

    if-eqz v10, :cond_e0

    if-eqz v7, :cond_e0

    .line 1483
    iget v10, v0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    move/from16 v17, v13

    const/4 v13, 0x5

    if-ne v10, v13, :cond_e2

    .line 1484
    iput v9, v0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    const/4 v1, 0x1

    return v1

    :cond_e0
    move/from16 v17, v13

    :cond_e2
    const/4 v10, 0x0

    const/4 v13, 0x2

    if-nez v15, :cond_11a

    if-eqz v4, :cond_e9

    goto :goto_11a

    :cond_e9
    if-eqz v8, :cond_f5

    .line 1550
    invoke-interface {v8}, Lzrc/widget/Headable;->getState()I

    move-result v4

    if-ne v4, v9, :cond_f5

    const/4 v4, 0x0

    .line 1551
    invoke-interface {v8, v4, v10}, Lzrc/widget/Headable;->stateChange(ILjava/lang/String;)V

    :cond_f5
    const/4 v4, 0x5

    if-le v1, v4, :cond_107

    .line 1555
    iget-object v4, v0, Lzrc/widget/ZrcAbsListView;->onScrollStateListener:Lzrc/widget/ZrcListView$OnScrollStateListener;

    if-eqz v4, :cond_19a

    .line 1556
    iget v5, v0, Lzrc/widget/ZrcAbsListView;->mScrollState:I

    if-eq v5, v13, :cond_19a

    .line 1557
    iput v13, v0, Lzrc/widget/ZrcAbsListView;->mScrollState:I

    .line 1559
    invoke-interface {v4, v13}, Lzrc/widget/ZrcListView$OnScrollStateListener;->onChange(I)V

    goto/16 :goto_19a

    :cond_107
    const/4 v4, -0x5

    if-ge v1, v4, :cond_19a

    .line 1563
    iget-object v4, v0, Lzrc/widget/ZrcAbsListView;->onScrollStateListener:Lzrc/widget/ZrcListView$OnScrollStateListener;

    if-eqz v4, :cond_19a

    .line 1564
    iget v5, v0, Lzrc/widget/ZrcAbsListView;->mScrollState:I

    const/4 v7, 0x1

    if-eq v5, v7, :cond_19a

    .line 1565
    iput v7, v0, Lzrc/widget/ZrcAbsListView;->mScrollState:I

    .line 1567
    invoke-interface {v4, v7}, Lzrc/widget/ZrcListView$OnScrollStateListener;->onChange(I)V

    goto/16 :goto_19a

    .line 1488
    :cond_11a
    :goto_11a
    iget v4, v0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    const/4 v13, 0x3

    const v18, 0x3fd9999a    # 1.7f

    if-ne v4, v13, :cond_145

    int-to-float v1, v1

    div-float v1, v1, v18

    float-to-int v1, v1

    if-eqz v8, :cond_145

    if-eqz v15, :cond_145

    .line 1491
    invoke-interface {v8}, Lzrc/widget/Headable;->getState()I

    move-result v4

    .line 1492
    invoke-interface {v8}, Lzrc/widget/Headable;->getHeight()I

    move-result v13

    if-lt v14, v13, :cond_13d

    if-eq v4, v9, :cond_138

    if-nez v4, :cond_145

    :cond_138
    const/4 v13, 0x5

    .line 1495
    invoke-interface {v8, v13, v10}, Lzrc/widget/Headable;->stateChange(ILjava/lang/String;)V

    goto :goto_145

    :cond_13d
    const/4 v13, 0x5

    if-eq v4, v13, :cond_142

    if-nez v4, :cond_145

    .line 1500
    :cond_142
    invoke-interface {v8, v9, v10}, Lzrc/widget/Headable;->stateChange(ILjava/lang/String;)V

    .line 1505
    :cond_145
    :goto_145
    iget v4, v0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    if-ne v4, v9, :cond_16f

    if-eqz v7, :cond_15c

    int-to-float v1, v1

    div-float v1, v1, v18

    float-to-int v1, v1

    .line 1518
    iget v4, v11, Landroid/graphics/Rect;->top:I

    sub-int/2addr v5, v4

    .line 1519
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->getHeight()I

    move-result v4

    div-int/lit8 v4, v4, 0x6

    if-le v5, v4, :cond_18c

    const/4 v4, 0x1

    return v4

    :cond_15c
    const/4 v4, 0x1

    if-eqz v16, :cond_18c

    if-nez v15, :cond_18c

    int-to-float v1, v1

    div-float v1, v1, v18

    float-to-int v1, v1

    .line 1525
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->getHeight()I

    move-result v5

    neg-int v5, v5

    div-int/lit8 v5, v5, 0x6

    if-ge v6, v5, :cond_18c

    return v4

    :cond_16f
    const/4 v4, 0x1

    if-lez v1, :cond_17e

    .line 1531
    iget v7, v11, Landroid/graphics/Rect;->top:I

    sub-int/2addr v5, v7

    .line 1532
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->getHeight()I

    move-result v7

    const/4 v8, 0x2

    div-int/2addr v7, v8

    if-le v5, v7, :cond_18c

    return v4

    :cond_17e
    const/4 v8, 0x2

    if-gez v1, :cond_18c

    if-nez v15, :cond_18c

    .line 1537
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->getHeight()I

    move-result v5

    neg-int v5, v5

    div-int/2addr v5, v8

    if-ge v6, v5, :cond_18c

    return v4

    .line 1542
    :cond_18c
    iget-object v4, v0, Lzrc/widget/ZrcAbsListView;->onScrollStateListener:Lzrc/widget/ZrcListView$OnScrollStateListener;

    if-eqz v4, :cond_19a

    .line 1543
    iget v5, v0, Lzrc/widget/ZrcAbsListView;->mScrollState:I

    if-eqz v5, :cond_19a

    const/4 v5, 0x0

    .line 1544
    iput v5, v0, Lzrc/widget/ZrcAbsListView;->mScrollState:I

    .line 1545
    invoke-interface {v4, v5}, Lzrc/widget/ZrcListView$OnScrollStateListener;->onChange(I)V

    :cond_19a
    :goto_19a
    if-gez v1, :cond_19e

    const/4 v4, 0x1

    goto :goto_19f

    :cond_19e
    const/4 v4, 0x0

    .line 1573
    :goto_19f
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->getHeaderViewsCount()I

    move-result v5

    .line 1574
    iget v7, v0, Lzrc/widget/ZrcAbsListView;->mItemCount:I

    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->getFooterViewsCount()I

    move-result v8

    sub-int/2addr v7, v8

    if-eqz v4, :cond_1d5

    neg-int v8, v1

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_1af
    if-ge v9, v2, :cond_1d2

    .line 1580
    invoke-virtual {v0, v9}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v11

    .line 1581
    invoke-virtual {v11}, Landroid/view/View;->getBottom()I

    move-result v13

    const/4 v14, 0x0

    invoke-static {v14, v6}, Ljava/lang/Math;->min(II)I

    move-result v15

    add-int/2addr v15, v8

    if-lt v13, v15, :cond_1c2

    goto :goto_1d2

    :cond_1c2
    add-int/lit8 v10, v10, 0x1

    add-int v13, v3, v9

    if-lt v13, v5, :cond_1cf

    if-ge v13, v7, :cond_1cf

    .line 1588
    iget-object v14, v0, Lzrc/widget/ZrcAbsListView;->mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

    invoke-virtual {v14, v11, v13}, Lzrc/widget/ZrcAbsListView$RecycleBin;->addScrapView(Landroid/view/View;I)V

    :cond_1cf
    add-int/lit8 v9, v9, 0x1

    goto :goto_1af

    :cond_1d2
    :goto_1d2
    const/4 v2, 0x1

    const/4 v9, 0x0

    goto :goto_208

    .line 1593
    :cond_1d5
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->getHeight()I

    move-result v6

    sub-int/2addr v6, v1

    const/4 v8, 0x1

    sub-int/2addr v2, v8

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_1de
    if-ltz v2, :cond_206

    .line 1595
    invoke-virtual {v0, v2}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    .line 1596
    invoke-virtual {v10}, Landroid/view/View;->getTop()I

    move-result v11

    const/4 v13, 0x0

    invoke-static {v13, v14}, Ljava/lang/Math;->max(II)I

    move-result v15

    add-int/2addr v15, v6

    if-gt v11, v15, :cond_1f1

    goto :goto_206

    :cond_1f1
    add-int/lit8 v8, v8, 0x1

    add-int v9, v3, v2

    if-lt v9, v5, :cond_1fe

    if-ge v9, v7, :cond_1fe

    .line 1604
    iget-object v11, v0, Lzrc/widget/ZrcAbsListView;->mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

    invoke-virtual {v11, v10, v9}, Lzrc/widget/ZrcAbsListView$RecycleBin;->addScrapView(Landroid/view/View;I)V

    :cond_1fe
    add-int/lit8 v9, v2, -0x1

    move/from16 v19, v9

    move v9, v2

    move/from16 v2, v19

    goto :goto_1de

    :cond_206
    :goto_206
    move v10, v8

    const/4 v2, 0x1

    .line 1609
    :goto_208
    iput-boolean v2, v0, Lzrc/widget/ZrcAbsListView;->mBlockLayoutRequests:Z

    if-lez v10, :cond_214

    .line 1611
    invoke-virtual {v0, v9, v10}, Lzrc/widget/ZrcAbsListView;->detachViewsFromParent(II)V

    .line 1612
    iget-object v2, v0, Lzrc/widget/ZrcAbsListView;->mRecycler:Lzrc/widget/ZrcAbsListView$RecycleBin;

    invoke-virtual {v2}, Lzrc/widget/ZrcAbsListView$RecycleBin;->removeSkippedScrap()V

    .line 1614
    :cond_214
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->awakenScrollBars()Z

    move-result v2

    if-nez v2, :cond_21d

    .line 1615
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->invalidate()V

    .line 1617
    :cond_21d
    invoke-virtual {v0, v1}, Lzrc/widget/ZrcAbsListView;->offsetChildrenTopAndBottom(I)V

    if-eqz v4, :cond_227

    .line 1619
    iget v2, v0, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    add-int/2addr v2, v10

    iput v2, v0, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    .line 1621
    :cond_227
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-lt v12, v2, :cond_231

    move/from16 v6, v17

    if-ge v6, v2, :cond_234

    .line 1624
    :cond_231
    invoke-virtual {v0, v4}, Lzrc/widget/ZrcAbsListView;->fillGap(Z)V

    .line 1627
    :cond_234
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result v2

    if-nez v2, :cond_23e

    iget v2, v0, Lzrc/widget/ZrcAbsListView;->mFirstTop:I

    add-int/2addr v2, v1

    goto :goto_247

    :cond_23e
    const/4 v1, 0x0

    .line 1628
    invoke-virtual {v0, v1}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v2

    :goto_247
    iput v2, v0, Lzrc/widget/ZrcAbsListView;->mFirstTop:I

    .line 1629
    iget v1, v0, Lzrc/widget/ZrcAbsListView;->mSelectorPosition:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_261

    .line 1630
    iget v3, v0, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    sub-int/2addr v1, v3

    if-ltz v1, :cond_266

    .line 1631
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_266

    .line 1632
    invoke-virtual {v0, v1}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lzrc/widget/ZrcAbsListView;->positionSelector(ILandroid/view/View;)V

    goto :goto_266

    .line 1635
    :cond_261
    iget-object v1, v0, Lzrc/widget/ZrcAbsListView;->mSelectorRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->setEmpty()V

    :cond_266
    :goto_266
    const/4 v1, 0x0

    .line 1637
    iput-boolean v1, v0, Lzrc/widget/ZrcAbsListView;->mBlockLayoutRequests:Z

    .line 1638
    invoke-virtual/range {p0 .. p0}, Lzrc/widget/ZrcAbsListView;->invokeOnItemScrollListener()V

    return v1
.end method

.method updateScrollIndicators()V
    .registers 7

    .line 448
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mScrollUp:Landroid/view/View;

    const/4 v1, 0x4

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_31

    .line 450
    iget v0, p0, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    if-lez v0, :cond_d

    const/4 v0, 0x1

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    if-nez v0, :cond_27

    .line 452
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result v4

    if-lez v4, :cond_27

    .line 453
    invoke-virtual {p0, v3}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 454
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    iget-object v4, p0, Lzrc/widget/ZrcAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    if-ge v0, v4, :cond_26

    const/4 v0, 0x1

    goto :goto_27

    :cond_26
    const/4 v0, 0x0

    .line 457
    :cond_27
    :goto_27
    iget-object v4, p0, Lzrc/widget/ZrcAbsListView;->mScrollUp:Landroid/view/View;

    if-eqz v0, :cond_2d

    const/4 v0, 0x0

    goto :goto_2e

    :cond_2d
    const/4 v0, 0x4

    .line 458
    :goto_2e
    invoke-virtual {v4, v0}, Landroid/view/View;->setVisibility(I)V

    .line 460
    :cond_31
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mScrollDown:Landroid/view/View;

    if-eqz v0, :cond_66

    .line 462
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result v0

    .line 463
    iget v4, p0, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    add-int/2addr v4, v0

    iget v5, p0, Lzrc/widget/ZrcAbsListView;->mItemCount:I

    if-ge v4, v5, :cond_42

    const/4 v4, 0x1

    goto :goto_43

    :cond_42
    const/4 v4, 0x0

    :goto_43
    if-nez v4, :cond_5e

    if-lez v0, :cond_5e

    sub-int/2addr v0, v2

    .line 465
    invoke-virtual {p0, v0}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 466
    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v0

    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getBottom()I

    move-result v4

    iget-object v5, p0, Lzrc/widget/ZrcAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v4, v5

    if-le v0, v4, :cond_5c

    goto :goto_5d

    :cond_5c
    const/4 v2, 0x0

    :goto_5d
    move v4, v2

    .line 469
    :cond_5e
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mScrollDown:Landroid/view/View;

    if-eqz v4, :cond_63

    const/4 v1, 0x0

    :cond_63
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_66
    return-void
.end method

.method updateSelectorState()V
    .registers 3

    .line 680
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mSelector:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_1b

    .line 681
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->shouldShowSelector()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 682
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mSelector:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView;->getDrawableState()[I

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    goto :goto_1b

    .line 684
    :cond_14
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mSelector:Landroid/graphics/drawable/Drawable;

    sget-object v1, Lzrc/widget/ZrcAbsListView;->NOTHING:[I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    :cond_1b
    :goto_1b
    return-void
.end method

.method public verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    .registers 3

    .line 718
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView;->mSelector:Landroid/graphics/drawable/Drawable;

    if-eq v0, p1, :cond_d

    invoke-super {p0, p1}, Lzrc/widget/ZrcAdapterView;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result p1

    if-eqz p1, :cond_b

    goto :goto_d

    :cond_b
    const/4 p1, 0x0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 p1, 0x1

    :goto_e
    return p1
.end method
