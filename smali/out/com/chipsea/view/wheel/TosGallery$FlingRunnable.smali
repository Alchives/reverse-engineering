.class Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;
.super Ljava/lang/Object;
.source "TosGallery.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/wheel/TosGallery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FlingRunnable"
.end annotation


# instance fields
.field private mLastFlingX:I

.field private mLastFlingY:I

.field private mScroller:Landroid/widget/Scroller;

.field final synthetic this$0:Lcom/chipsea/view/wheel/TosGallery;


# direct methods
.method public constructor <init>(Lcom/chipsea/view/wheel/TosGallery;)V
    .registers 3

    .line 2457
    iput-object p1, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2458
    new-instance v0, Landroid/widget/Scroller;

    invoke-virtual {p1}, Lcom/chipsea/view/wheel/TosGallery;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    return-void
.end method

.method static synthetic access$100(Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;Z)V
    .registers 2

    .line 2445
    invoke-direct {p0, p1}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->endFling(Z)V

    return-void
.end method

.method static synthetic access$200(Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;)Landroid/widget/Scroller;
    .registers 1

    .line 2445
    iget-object p0, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    return-object p0
.end method

.method private endFling(Z)V
    .registers 4

    .line 2515
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chipsea/view/wheel/TosGallery;->access$402(Lcom/chipsea/view/wheel/TosGallery;Z)Z

    .line 2521
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Scroller;->forceFinished(Z)V

    if-eqz p1, :cond_13

    .line 2524
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-virtual {p1}, Lcom/chipsea/view/wheel/TosGallery;->scrollIntoSlots()V

    .line 2528
    :cond_13
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-virtual {p1}, Lcom/chipsea/view/wheel/TosGallery;->onEndFling()V

    return-void
.end method

.method private startCommon()V
    .registers 2

    .line 2463
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/wheel/TosGallery;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 2535
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-static {v0}, Lcom/chipsea/view/wheel/TosGallery;->access$300(Lcom/chipsea/view/wheel/TosGallery;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 2536
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->runVertical()V

    return-void

    .line 2540
    :cond_c
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    iget v0, v0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    const/4 v1, 0x1

    if-nez v0, :cond_17

    .line 2541
    invoke-direct {p0, v1}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->endFling(Z)V

    return-void

    .line 2545
    :cond_17
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/chipsea/view/wheel/TosGallery;->access$602(Lcom/chipsea/view/wheel/TosGallery;Z)Z

    .line 2547
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    .line 2548
    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v2

    .line 2549
    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrX()I

    move-result v0

    .line 2553
    iget v3, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->mLastFlingX:I

    sub-int/2addr v3, v0

    if-lez v3, :cond_4d

    .line 2558
    iget-object v4, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    iget v5, v4, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    invoke-static {v4, v5}, Lcom/chipsea/view/wheel/TosGallery;->access$702(Lcom/chipsea/view/wheel/TosGallery;I)I

    .line 2563
    iget-object v4, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-virtual {v4}, Lcom/chipsea/view/wheel/TosGallery;->getWidth()I

    move-result v4

    iget-object v5, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-virtual {v5}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingLeft()I

    move-result v5

    sub-int/2addr v4, v5

    iget-object v5, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    .line 2564
    invoke-virtual {v5}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingRight()I

    move-result v5

    sub-int/2addr v4, v5

    sub-int/2addr v4, v1

    .line 2563
    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    goto :goto_76

    .line 2567
    :cond_4d
    iget-object v4, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-virtual {v4}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v4

    sub-int/2addr v4, v1

    .line 2568
    iget-object v5, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    iget v6, v5, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    add-int/2addr v6, v4

    invoke-static {v5, v6}, Lcom/chipsea/view/wheel/TosGallery;->access$702(Lcom/chipsea/view/wheel/TosGallery;I)I

    .line 2571
    iget-object v4, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-virtual {v4}, Lcom/chipsea/view/wheel/TosGallery;->getWidth()I

    move-result v4

    iget-object v5, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-virtual {v5}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingRight()I

    move-result v5

    sub-int/2addr v4, v5

    iget-object v5, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    .line 2572
    invoke-virtual {v5}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingLeft()I

    move-result v5

    sub-int/2addr v4, v5

    sub-int/2addr v4, v1

    neg-int v4, v4

    .line 2571
    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 2575
    :goto_76
    iget-object v4, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-virtual {v4, v3}, Lcom/chipsea/view/wheel/TosGallery;->trackMotionScroll(I)V

    if-eqz v2, :cond_8d

    .line 2577
    iget-object v2, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-static {v2}, Lcom/chipsea/view/wheel/TosGallery;->access$600(Lcom/chipsea/view/wheel/TosGallery;)Z

    move-result v2

    if-nez v2, :cond_8d

    .line 2578
    iput v0, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->mLastFlingX:I

    .line 2579
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/wheel/TosGallery;->post(Ljava/lang/Runnable;)Z

    goto :goto_90

    .line 2581
    :cond_8d
    invoke-direct {p0, v1}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->endFling(Z)V

    :goto_90
    return-void
.end method

.method public runVertical()V
    .registers 8

    .line 2587
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    iget v0, v0, Lcom/chipsea/view/wheel/TosGallery;->mItemCount:I

    const/4 v1, 0x1

    if-nez v0, :cond_b

    .line 2588
    invoke-direct {p0, v1}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->endFling(Z)V

    return-void

    .line 2592
    :cond_b
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/chipsea/view/wheel/TosGallery;->access$602(Lcom/chipsea/view/wheel/TosGallery;Z)Z

    .line 2594
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    .line 2595
    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v2

    .line 2596
    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrY()I

    move-result v0

    .line 2600
    iget v3, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->mLastFlingY:I

    sub-int/2addr v3, v0

    if-lez v3, :cond_41

    .line 2605
    iget-object v4, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    iget v5, v4, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    invoke-static {v4, v5}, Lcom/chipsea/view/wheel/TosGallery;->access$702(Lcom/chipsea/view/wheel/TosGallery;I)I

    .line 2610
    iget-object v4, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-virtual {v4}, Lcom/chipsea/view/wheel/TosGallery;->getHeight()I

    move-result v4

    iget-object v5, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-virtual {v5}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingTop()I

    move-result v5

    sub-int/2addr v4, v5

    iget-object v5, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    .line 2611
    invoke-virtual {v5}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingBottom()I

    move-result v5

    sub-int/2addr v4, v5

    sub-int/2addr v4, v1

    .line 2610
    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    goto :goto_6a

    .line 2614
    :cond_41
    iget-object v4, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-virtual {v4}, Lcom/chipsea/view/wheel/TosGallery;->getChildCount()I

    move-result v4

    sub-int/2addr v4, v1

    .line 2615
    iget-object v5, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    iget v6, v5, Lcom/chipsea/view/wheel/TosGallery;->mFirstPosition:I

    add-int/2addr v6, v4

    invoke-static {v5, v6}, Lcom/chipsea/view/wheel/TosGallery;->access$702(Lcom/chipsea/view/wheel/TosGallery;I)I

    .line 2618
    iget-object v4, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-virtual {v4}, Lcom/chipsea/view/wheel/TosGallery;->getHeight()I

    move-result v4

    iget-object v5, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-virtual {v5}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingBottom()I

    move-result v5

    sub-int/2addr v4, v5

    iget-object v5, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    .line 2619
    invoke-virtual {v5}, Lcom/chipsea/view/wheel/TosGallery;->getPaddingTop()I

    move-result v5

    sub-int/2addr v4, v5

    sub-int/2addr v4, v1

    neg-int v4, v4

    .line 2618
    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 2622
    :goto_6a
    iget-object v4, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-virtual {v4, v3}, Lcom/chipsea/view/wheel/TosGallery;->trackMotionScrollVertical(I)V

    if-eqz v2, :cond_81

    .line 2624
    iget-object v2, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-static {v2}, Lcom/chipsea/view/wheel/TosGallery;->access$600(Lcom/chipsea/view/wheel/TosGallery;)Z

    move-result v2

    if-nez v2, :cond_81

    .line 2625
    iput v0, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->mLastFlingY:I

    .line 2626
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/wheel/TosGallery;->post(Ljava/lang/Runnable;)Z

    goto :goto_84

    .line 2628
    :cond_81
    invoke-direct {p0, v1}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->endFling(Z)V

    :goto_84
    return-void
.end method

.method public startUsingDistance(I)V
    .registers 11

    if-nez p1, :cond_3

    return-void

    .line 2492
    :cond_3
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-static {v0}, Lcom/chipsea/view/wheel/TosGallery;->access$300(Lcom/chipsea/view/wheel/TosGallery;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2c

    .line 2493
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->startCommon()V

    .line 2494
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-static {v0, v2}, Lcom/chipsea/view/wheel/TosGallery;->access$402(Lcom/chipsea/view/wheel/TosGallery;Z)Z

    .line 2495
    iput v1, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->mLastFlingY:I

    .line 2496
    iget-object v3, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    neg-int v7, p1

    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-static {p1}, Lcom/chipsea/view/wheel/TosGallery;->access$500(Lcom/chipsea/view/wheel/TosGallery;)I

    move-result v8

    invoke-virtual/range {v3 .. v8}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 2497
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-virtual {p1, p0}, Lcom/chipsea/view/wheel/TosGallery;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 2501
    :cond_2c
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->startCommon()V

    .line 2502
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-static {v0, v2}, Lcom/chipsea/view/wheel/TosGallery;->access$402(Lcom/chipsea/view/wheel/TosGallery;Z)Z

    .line 2503
    iput v1, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->mLastFlingX:I

    .line 2504
    iget-object v3, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    const/4 v4, 0x0

    const/4 v5, 0x0

    neg-int v6, p1

    const/4 v7, 0x0

    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-static {p1}, Lcom/chipsea/view/wheel/TosGallery;->access$500(Lcom/chipsea/view/wheel/TosGallery;)I

    move-result v8

    invoke-virtual/range {v3 .. v8}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 2505
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-virtual {p1, p0}, Lcom/chipsea/view/wheel/TosGallery;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public startUsingVelocity(I)V
    .registers 14

    if-nez p1, :cond_3

    return-void

    .line 2470
    :cond_3
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->startCommon()V

    .line 2472
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-static {v0}, Lcom/chipsea/view/wheel/TosGallery;->access$300(Lcom/chipsea/view/wheel/TosGallery;)Z

    move-result v0

    const v1, 0x7fffffff

    const/4 v2, 0x0

    if-eqz v0, :cond_31

    if-gez p1, :cond_18

    const v5, 0x7fffffff

    goto :goto_19

    :cond_18
    const/4 v5, 0x0

    .line 2474
    :goto_19
    iput v5, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->mLastFlingY:I

    .line 2475
    iget-object v3, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const v9, 0x7fffffff

    const/4 v10, 0x0

    const v11, 0x7fffffff

    move v7, p1

    invoke-virtual/range {v3 .. v11}, Landroid/widget/Scroller;->fling(IIIIIIII)V

    .line 2477
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-virtual {p1, p0}, Lcom/chipsea/view/wheel/TosGallery;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_31
    if-gez p1, :cond_34

    goto :goto_35

    :cond_34
    const/4 v1, 0x0

    .line 2482
    :goto_35
    iput v1, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->mLastFlingX:I

    .line 2483
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const v6, 0x7fffffff

    const/4 v7, 0x0

    const v8, 0x7fffffff

    move v3, p1

    invoke-virtual/range {v0 .. v8}, Landroid/widget/Scroller;->fling(IIIIIIII)V

    .line 2485
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-virtual {p1, p0}, Lcom/chipsea/view/wheel/TosGallery;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public stop(Z)V
    .registers 3

    .line 2509
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/wheel/TosGallery;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 2510
    invoke-direct {p0, p1}, Lcom/chipsea/view/wheel/TosGallery$FlingRunnable;->endFling(Z)V

    return-void
.end method
