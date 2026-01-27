.class Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;
.super Landroidx/customview/widget/ViewDragHelper$Callback;
.source "BGASwipeItemLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;


# direct methods
.method constructor <init>(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V
    .registers 2

    .line 530
    iput-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-direct {p0}, Landroidx/customview/widget/ViewDragHelper$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public clampViewPositionHorizontal(Landroid/view/View;II)I
    .registers 6

    .line 565
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$900(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    move-result-object p1

    sget-object p3, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;->Left:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    if-ne p1, p3, :cond_36

    .line 569
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-virtual {p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getPaddingLeft()I

    move-result p1

    iget-object p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p3}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$600(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Landroid/view/ViewGroup$MarginLayoutParams;

    move-result-object p3

    iget p3, p3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr p1, p3

    iget-object p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p3}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$700(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)I

    move-result p3

    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$800(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)I

    move-result v0

    add-int/2addr p3, v0

    sub-int/2addr p1, p3

    .line 571
    iget-object p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-virtual {p3}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getPaddingLeft()I

    move-result p3

    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$600(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Landroid/view/ViewGroup$MarginLayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    goto :goto_61

    .line 576
    :cond_36
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-virtual {p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getPaddingLeft()I

    move-result p1

    iget-object p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p3}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$600(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Landroid/view/ViewGroup$MarginLayoutParams;

    move-result-object p3

    iget p3, p3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr p1, p3

    .line 578
    iget-object p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-virtual {p3}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getPaddingLeft()I

    move-result p3

    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$600(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Landroid/view/ViewGroup$MarginLayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr p3, v0

    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$700(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)I

    move-result v0

    iget-object v1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {v1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$800(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)I

    move-result v1

    add-int/2addr v0, v1

    :goto_61
    add-int/2addr p3, v0

    .line 581
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p1, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method

.method public clampViewPositionVertical(Landroid/view/View;II)I
    .registers 4

    .line 545
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-virtual {p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getPaddingTop()I

    move-result p1

    iget-object p2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p2}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$600(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Landroid/view/ViewGroup$MarginLayoutParams;

    move-result-object p2

    iget p2, p2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    add-int/2addr p1, p2

    return p1
.end method

.method public getViewHorizontalDragRange(Landroid/view/View;)I
    .registers 3

    .line 550
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$700(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)I

    move-result p1

    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$800(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)I

    move-result v0

    add-int/2addr p1, v0

    return p1
.end method

.method public getViewVerticalDragRange(Landroid/view/View;)I
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public onViewPositionChanged(Landroid/view/View;IIII)V
    .registers 6

    .line 586
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p1, p2}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$1002(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;I)I

    .line 589
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$1000(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)I

    move-result p1

    iget-object p2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-virtual {p2}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getPaddingLeft()I

    move-result p2

    iget-object p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p3}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$600(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Landroid/view/ViewGroup$MarginLayoutParams;

    move-result-object p3

    iget p3, p3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr p2, p3

    sub-int/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    .line 590
    iget-object p2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p2}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$700(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)I

    move-result p2

    const/high16 p3, 0x3f800000    # 1.0f

    if-le p1, p2, :cond_2f

    .line 591
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p1, p3}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$1102(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;F)F

    goto :goto_3d

    .line 593
    :cond_2f
    iget-object p2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    int-to-float p1, p1

    mul-float p1, p1, p3

    invoke-static {p2}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$700(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)I

    move-result p3

    int-to-float p3, p3

    div-float/2addr p1, p3

    invoke-static {p2, p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$1102(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;F)F

    :goto_3d
    const p1, 0x3dcccccd    # 0.1f

    const p2, 0x3f666666    # 0.9f

    .line 597
    iget-object p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p3}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$1100(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)F

    move-result p3

    mul-float p3, p3, p2

    add-float/2addr p3, p1

    .line 598
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$1200(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, p3}, Landroidx/core/view/ViewCompat;->setAlpha(Landroid/view/View;F)V

    .line 600
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$1300(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V

    .line 603
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-virtual {p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->invalidate()V

    .line 605
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-virtual {p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->requestLayout()V

    return-void
.end method

.method public onViewReleased(Landroid/view/View;FF)V
    .registers 9

    .line 611
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-virtual {p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getPaddingLeft()I

    move-result p1

    iget-object p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p3}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$600(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Landroid/view/ViewGroup$MarginLayoutParams;

    move-result-object p3

    iget p3, p3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr p1, p3

    .line 612
    iget-object p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p3}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$900(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    move-result-object p3

    sget-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;->Left:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    const v1, 0x3f333333    # 0.7f

    const v2, 0x3e99999a    # 0.3f

    const/high16 v3, -0x3c380000    # -400.0f

    const/high16 v4, 0x43c80000    # 400.0f

    if-ne p3, v0, :cond_5f

    cmpg-float p3, p2, v3

    if-ltz p3, :cond_57

    .line 615
    iget-object p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p3}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$1400(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    move-result-object p3

    sget-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Closed:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    if-ne p3, v0, :cond_3f

    cmpg-float p3, p2, v4

    if-gez p3, :cond_3f

    iget-object p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p3}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$1100(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)F

    move-result p3

    cmpl-float p3, p3, v2

    if-gez p3, :cond_57

    :cond_3f
    iget-object p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p3}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$1400(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    move-result-object p3

    sget-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Opened:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    if-ne p3, v0, :cond_9a

    cmpg-float p2, p2, v4

    if-gez p2, :cond_9a

    iget-object p2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p2}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$1100(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)F

    move-result p2

    cmpl-float p2, p2, v1

    if-ltz p2, :cond_9a

    .line 617
    :cond_57
    iget-object p2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p2}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$700(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)I

    move-result p2

    sub-int/2addr p1, p2

    goto :goto_9a

    :cond_5f
    cmpl-float p3, p2, v4

    if-gtz p3, :cond_93

    .line 623
    iget-object p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p3}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$1400(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    move-result-object p3

    sget-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Closed:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    if-ne p3, v0, :cond_7b

    cmpl-float p3, p2, v3

    if-lez p3, :cond_7b

    iget-object p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p3}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$1100(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)F

    move-result p3

    cmpl-float p3, p3, v2

    if-gez p3, :cond_93

    :cond_7b
    iget-object p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p3}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$1400(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    move-result-object p3

    sget-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Opened:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    if-ne p3, v0, :cond_9a

    cmpl-float p2, p2, v3

    if-lez p2, :cond_9a

    iget-object p2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p2}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$1100(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)F

    move-result p2

    cmpl-float p2, p2, v1

    if-ltz p2, :cond_9a

    .line 624
    :cond_93
    iget-object p2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p2}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$700(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)I

    move-result p2

    add-int/2addr p1, p2

    .line 627
    :cond_9a
    :goto_9a
    iget-object p2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p2}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$1500(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Landroidx/customview/widget/ViewDragHelper;

    move-result-object p2

    iget-object p3, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-virtual {p3}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->getPaddingTop()I

    move-result p3

    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$600(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Landroid/view/ViewGroup$MarginLayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    add-int/2addr p3, v0

    invoke-virtual {p2, p1, p3}, Landroidx/customview/widget/ViewDragHelper;->settleCapturedViewAt(II)Z

    .line 630
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p1}, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    return-void
.end method

.method public tryCaptureView(Landroid/view/View;I)Z
    .registers 3

    .line 534
    iget-object p2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p2}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$400(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Z

    move-result p2

    if-eqz p2, :cond_12

    iget-object p2, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$5;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p2}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$500(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Landroid/view/View;

    move-result-object p2

    if-ne p1, p2, :cond_12

    const/4 p1, 0x1

    goto :goto_13

    :cond_12
    const/4 p1, 0x0

    :goto_13
    return p1
.end method
