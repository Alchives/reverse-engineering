.class Lzrc/widget/ZrcAbsListView$FlingRunnable;
.super Ljava/lang/Object;
.source "ZrcAbsListView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lzrc/widget/ZrcAbsListView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FlingRunnable"
.end annotation


# instance fields
.field private mLastFlingY:I

.field private final mScroller:Landroid/widget/Scroller;

.field final synthetic this$0:Lzrc/widget/ZrcAbsListView;


# direct methods
.method constructor <init>(Lzrc/widget/ZrcAbsListView;)V
    .registers 5

    .line 2096
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2097
    new-instance v0, Landroid/widget/Scroller;

    invoke-virtual {p1}, Lzrc/widget/ZrcAbsListView;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lzrc/widget/ZrcAbsListView$FlingRunnable$1;

    invoke-direct {v2, p0, p1}, Lzrc/widget/ZrcAbsListView$FlingRunnable$1;-><init>(Lzrc/widget/ZrcAbsListView$FlingRunnable;Lzrc/widget/ZrcAbsListView;)V

    invoke-direct {v0, v1, v2}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object v0, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    return-void
.end method

.method static synthetic access$100(Lzrc/widget/ZrcAbsListView$FlingRunnable;)Landroid/widget/Scroller;
    .registers 1

    .line 2092
    iget-object p0, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    return-object p0
.end method


# virtual methods
.method endFling()V
    .registers 4

    .line 2130
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v0, v0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    .line 2131
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    const/4 v2, -0x1

    iput v2, v1, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    .line 2132
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-virtual {v1, p0}, Lzrc/widget/ZrcAbsListView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 2133
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lzrc/widget/ZrcAbsListView;->reportScrollStateChange(I)V

    .line 2134
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v1}, Lzrc/widget/ZrcAbsListView;->access$1800(Lzrc/widget/ZrcAbsListView;)V

    .line 2135
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->abortAnimation()V

    .line 2137
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v1}, Lzrc/widget/ZrcAbsListView;->access$000(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/Headable;

    move-result-object v1

    if-eqz v1, :cond_38

    const/4 v1, 0x5

    if-ne v0, v1, :cond_38

    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    .line 2138
    invoke-static {v0}, Lzrc/widget/ZrcAbsListView;->access$000(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/Headable;

    move-result-object v0

    invoke-interface {v0}, Lzrc/widget/Headable;->getState()I

    move-result v0

    if-ne v0, v1, :cond_38

    .line 2139
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView$FlingRunnable;->scrollToAdjustViewsUpOrDown()Z

    :cond_38
    return-void
.end method

.method public run()V
    .registers 11

    .line 2205
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v0, v0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    const/4 v1, 0x3

    const/4 v2, 0x4

    if-eq v0, v1, :cond_11

    if-eq v0, v2, :cond_1a

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1a

    .line 2207
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView$FlingRunnable;->endFling()V

    return-void

    .line 2210
    :cond_11
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-eqz v0, :cond_1a

    return-void

    .line 2215
    :cond_1a
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-boolean v0, v0, Lzrc/widget/ZrcAbsListView;->mDataChanged:Z

    if-eqz v0, :cond_25

    .line 2216
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-virtual {v0}, Lzrc/widget/ZrcAbsListView;->layoutChildren()V

    .line 2218
    :cond_25
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    .line 2219
    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v1

    .line 2220
    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrY()I

    move-result v0

    .line 2221
    iget-object v3, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-virtual {v3}, Lzrc/widget/ZrcAbsListView;->getPaddingBottom()I

    move-result v3

    .line 2222
    iget-object v4, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-virtual {v4}, Lzrc/widget/ZrcAbsListView;->getPaddingTop()I

    move-result v4

    .line 2223
    iget v5, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->mLastFlingY:I

    sub-int/2addr v5, v0

    const/4 v6, 0x1

    if-lez v5, :cond_55

    .line 2225
    iget-object v7, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v8, v7, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    iput v8, v7, Lzrc/widget/ZrcAbsListView;->mMotionPosition:I

    .line 2226
    iget-object v7, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-virtual {v7}, Lzrc/widget/ZrcAbsListView;->getHeight()I

    move-result v7

    sub-int/2addr v7, v3

    sub-int/2addr v7, v4

    sub-int/2addr v7, v6

    invoke-static {v7, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    goto :goto_71

    .line 2229
    :cond_55
    iget-object v7, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-virtual {v7}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result v7

    sub-int/2addr v7, v6

    .line 2230
    iget-object v8, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v9, v8, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    add-int/2addr v9, v7

    iput v9, v8, Lzrc/widget/ZrcAbsListView;->mMotionPosition:I

    .line 2231
    iget-object v7, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-virtual {v7}, Lzrc/widget/ZrcAbsListView;->getHeight()I

    move-result v7

    sub-int/2addr v7, v3

    sub-int/2addr v7, v4

    sub-int/2addr v7, v6

    neg-int v3, v7

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 2234
    :goto_71
    iget-object v4, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-virtual {v4, v3, v3}, Lzrc/widget/ZrcAbsListView;->trackMotionScroll(II)Z

    move-result v4

    if-eqz v4, :cond_7c

    if-eqz v3, :cond_7c

    goto :goto_7d

    :cond_7c
    const/4 v6, 0x0

    .line 2236
    :goto_7d
    iget-object v3, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v3, v3, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    if-eqz v6, :cond_8c

    .line 2238
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView$FlingRunnable;->endFling()V

    if-ne v3, v2, :cond_a0

    .line 2240
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView$FlingRunnable;->scrollToAdjustViewsUpOrDown()Z

    goto :goto_a0

    :cond_8c
    if-eqz v1, :cond_98

    if-nez v6, :cond_98

    .line 2245
    iput v0, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->mLastFlingY:I

    .line 2246
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v0, p0}, Landroidx/core/view/ViewCompat;->postOnAnimation(Landroid/view/View;Ljava/lang/Runnable;)V

    goto :goto_a0

    .line 2248
    :cond_98
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView$FlingRunnable;->endFling()V

    if-ne v3, v2, :cond_a0

    .line 2250
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView$FlingRunnable;->scrollToAdjustViewsUpOrDown()Z

    :cond_a0
    :goto_a0
    return-void
.end method

.method scrollToAdjustViewsUpOrDown()Z
    .registers 13

    .line 2144
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v0, v0, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    .line 2145
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-virtual {v1}, Lzrc/widget/ZrcAbsListView;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    .line 2146
    iget-object v3, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    if-nez v1, :cond_12

    iget v3, v3, Lzrc/widget/ZrcAbsListView;->mFirstTop:I

    goto :goto_1a

    :cond_12
    invoke-virtual {v3, v2}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 2147
    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    :goto_1a
    if-nez v1, :cond_1e

    move v4, v3

    goto :goto_2a

    .line 2148
    :cond_1e
    iget-object v4, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    add-int/lit8 v5, v1, -0x1

    invoke-virtual {v4, v5}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 2149
    invoke-virtual {v4}, Landroid/view/View;->getBottom()I

    move-result v4

    :goto_2a
    add-int v5, v0, v1

    .line 2150
    iget-object v6, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v6, v6, Lzrc/widget/ZrcAbsListView;->mItemCount:I

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    if-lt v5, v6, :cond_62

    .line 2151
    iget-object v6, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v6}, Lzrc/widget/ZrcAbsListView;->access$900(Lzrc/widget/ZrcAbsListView;)Z

    move-result v6

    if-nez v6, :cond_62

    iget-object v6, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v6}, Lzrc/widget/ZrcAbsListView;->access$1900(Lzrc/widget/ZrcAbsListView;)Z

    move-result v6

    if-nez v6, :cond_62

    iget-object v6, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v6}, Lzrc/widget/ZrcAbsListView;->access$2000(Lzrc/widget/ZrcAbsListView;)Z

    move-result v6

    if-eqz v6, :cond_62

    iget-object v6, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    .line 2152
    invoke-static {v6}, Lzrc/widget/ZrcAbsListView;->access$2100(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/ZrcListView$OnStartListener;

    move-result-object v6

    if-eqz v6, :cond_62

    .line 2153
    iget-object v6, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v6, v7}, Lzrc/widget/ZrcAbsListView;->access$1902(Lzrc/widget/ZrcAbsListView;Z)Z

    .line 2154
    iget-object v6, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v6}, Lzrc/widget/ZrcAbsListView;->access$2100(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/ZrcListView$OnStartListener;

    move-result-object v6

    invoke-interface {v6}, Lzrc/widget/ZrcListView$OnStartListener;->onStart()V

    .line 2157
    :cond_62
    iget-object v6, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v6}, Lzrc/widget/ZrcAbsListView;->access$900(Lzrc/widget/ZrcAbsListView;)Z

    move-result v6

    if-nez v6, :cond_72

    iget-object v6, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v6}, Lzrc/widget/ZrcAbsListView;->access$1900(Lzrc/widget/ZrcAbsListView;)Z

    move-result v6

    if-eqz v6, :cond_7d

    .line 2158
    :cond_72
    iget-object v6, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v6}, Lzrc/widget/ZrcAbsListView;->access$2200(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/Footable;

    move-result-object v6

    invoke-interface {v6}, Lzrc/widget/Footable;->getHeight()I

    move-result v6

    add-int/2addr v4, v6

    .line 2160
    :cond_7d
    iget-object v6, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-object v6, v6, Lzrc/widget/ZrcAbsListView;->mListPadding:Landroid/graphics/Rect;

    .line 2161
    iget-object v8, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v8}, Lzrc/widget/ZrcAbsListView;->access$000(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/Headable;

    move-result-object v8

    if-eqz v8, :cond_91

    .line 2163
    invoke-interface {v8}, Lzrc/widget/Headable;->getState()I

    move-result v9

    if-ne v9, v7, :cond_91

    const/4 v9, 0x1

    goto :goto_92

    :cond_91
    const/4 v9, 0x0

    .line 2164
    :goto_92
    iget v10, v6, Landroid/graphics/Rect;->top:I

    iget-object v11, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v11, v11, Lzrc/widget/ZrcAbsListView;->mFirstTopOffset:I

    add-int/2addr v10, v11

    iget-object v11, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-boolean v11, v11, Lzrc/widget/ZrcAbsListView;->showHeader:Z

    if-eqz v11, :cond_a4

    .line 2166
    invoke-interface {v8}, Lzrc/widget/Headable;->getHeight()I

    move-result v11

    goto :goto_a5

    :cond_a4
    const/4 v11, 0x0

    :goto_a5
    add-int/2addr v10, v11

    sub-int v10, v3, v10

    if-nez v0, :cond_ae

    if-lez v10, :cond_ae

    const/4 v0, 0x1

    goto :goto_af

    :cond_ae
    const/4 v0, 0x0

    .line 2168
    :goto_af
    iget-object v10, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v10, v10, Lzrc/widget/ZrcAbsListView;->mItemCount:I

    if-ne v1, v10, :cond_c1

    sub-int v1, v4, v3

    iget-object v10, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    .line 2169
    invoke-virtual {v10}, Lzrc/widget/ZrcAbsListView;->getHeight()I

    move-result v10

    if-ge v1, v10, :cond_c1

    const/4 v1, 0x1

    goto :goto_c2

    :cond_c1
    const/4 v1, 0x0

    :goto_c2
    if-eqz v1, :cond_ce

    .line 2170
    iget v1, v6, Landroid/graphics/Rect;->top:I

    sub-int v1, v3, v1

    iget-object v4, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v4, v4, Lzrc/widget/ZrcAbsListView;->mFirstTopOffset:I

    sub-int/2addr v1, v4

    goto :goto_dd

    :cond_ce
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    .line 2171
    invoke-virtual {v1}, Lzrc/widget/ZrcAbsListView;->getHeight()I

    move-result v1

    sub-int/2addr v4, v1

    iget v1, v6, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v4, v1

    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v1, v1, Lzrc/widget/ZrcAbsListView;->mLastBottomOffset:I

    add-int/2addr v1, v4

    .line 2173
    :goto_dd
    iget-object v4, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v4, v4, Lzrc/widget/ZrcAbsListView;->mItemCount:I

    if-ne v5, v4, :cond_e7

    if-gez v1, :cond_e7

    const/4 v4, 0x1

    goto :goto_e8

    :cond_e7
    const/4 v4, 0x0

    :goto_e8
    const/4 v5, 0x5

    if-eqz v0, :cond_141

    .line 2176
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v0, v0, Lzrc/widget/ZrcAbsListView;->mFirstTopOffset:I

    iget v1, v6, Landroid/graphics/Rect;->top:I

    add-int/2addr v0, v1

    sub-int/2addr v0, v3

    if-eqz v8, :cond_120

    .line 2177
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v1}, Lzrc/widget/ZrcAbsListView;->access$700(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/ZrcListView$OnStartListener;

    move-result-object v1

    if-eqz v1, :cond_120

    .line 2178
    invoke-interface {v8}, Lzrc/widget/Headable;->getState()I

    move-result v1

    if-ne v1, v5, :cond_120

    if-nez v9, :cond_11b

    .line 2180
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v1, v7}, Lzrc/widget/ZrcAbsListView;->access$902(Lzrc/widget/ZrcAbsListView;Z)Z

    .line 2181
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    iput-boolean v7, v1, Lzrc/widget/ZrcAbsListView;->showHeader:Z

    const/4 v1, 0x0

    .line 2182
    invoke-interface {v8, v7, v1}, Lzrc/widget/Headable;->stateChange(ILjava/lang/String;)V

    .line 2183
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v1}, Lzrc/widget/ZrcAbsListView;->access$700(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/ZrcListView$OnStartListener;

    move-result-object v1

    invoke-interface {v1}, Lzrc/widget/ZrcListView$OnStartListener;->onStart()V

    .line 2185
    :cond_11b
    invoke-interface {v8}, Lzrc/widget/Headable;->getHeight()I

    move-result v1

    goto :goto_12a

    .line 2186
    :cond_120
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-boolean v1, v1, Lzrc/widget/ZrcAbsListView;->showHeader:Z

    if-eqz v1, :cond_12b

    .line 2187
    invoke-interface {v8}, Lzrc/widget/Headable;->getHeight()I

    move-result v1

    :goto_12a
    add-int/2addr v0, v1

    :cond_12b
    neg-int v1, v0

    int-to-float v0, v0

    .line 2189
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v2, v2, Lzrc/widget/ZrcAbsListView;->mDensity:F

    div-float/2addr v0, v2

    .line 2190
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-int v0, v0

    add-int/lit8 v0, v0, 0x32

    .line 2189
    invoke-virtual {p0, v1, v0, v7}, Lzrc/widget/ZrcAbsListView$FlingRunnable;->startScroll(IIZ)V

    .line 2191
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    iput v5, v0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    goto :goto_157

    :cond_141
    if-eqz v4, :cond_158

    int-to-float v0, v1

    .line 2194
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v2, v2, Lzrc/widget/ZrcAbsListView;->mDensity:F

    div-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-int v0, v0

    add-int/lit8 v0, v0, 0x32

    invoke-virtual {p0, v1, v0, v7}, Lzrc/widget/ZrcAbsListView$FlingRunnable;->startScroll(IIZ)V

    .line 2196
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    iput v5, v0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    :goto_157
    return v7

    :cond_158
    return v2
.end method

.method start(I)V
    .registers 12

    .line 2107
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_d

    .line 2108
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    :cond_d
    if-gez p1, :cond_16

    const v0, 0x7fffffff

    const v3, 0x7fffffff

    goto :goto_18

    :cond_16
    const/4 v0, 0x0

    const/4 v3, 0x0

    .line 2111
    :goto_18
    iput v3, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->mLastFlingY:I

    .line 2112
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const v7, 0x7fffffff

    const/4 v8, 0x0

    const v9, 0x7fffffff

    move v5, p1

    invoke-virtual/range {v1 .. v9}, Landroid/widget/Scroller;->fling(IIIIIIII)V

    .line 2114
    iget-object p1, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    const/4 v0, 0x4

    iput v0, p1, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    .line 2115
    iget-object p1, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {p1, p0}, Landroidx/core/view/ViewCompat;->postOnAnimation(Landroid/view/View;Ljava/lang/Runnable;)V

    return-void
.end method

.method startScroll(IIZ)V
    .registers 10

    .line 2119
    iget-object p3, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {p3}, Landroid/widget/Scroller;->isFinished()Z

    move-result p3

    if-nez p3, :cond_d

    .line 2120
    iget-object p3, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {p3}, Landroid/widget/Scroller;->abortAnimation()V

    :cond_d
    if-gez p1, :cond_16

    const p3, 0x7fffffff

    const v2, 0x7fffffff

    goto :goto_18

    :cond_16
    const/4 p3, 0x0

    const/4 v2, 0x0

    .line 2123
    :goto_18
    iput v2, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->mLastFlingY:I

    .line 2124
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    const/4 v1, 0x0

    const/4 v3, 0x0

    move v4, p1

    move v5, p2

    invoke-virtual/range {v0 .. v5}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 2125
    iget-object p1, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    const/4 p2, 0x4

    iput p2, p1, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    .line 2126
    iget-object p1, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {p1, p0}, Landroidx/core/view/ViewCompat;->postOnAnimation(Landroid/view/View;Ljava/lang/Runnable;)V

    return-void
.end method
