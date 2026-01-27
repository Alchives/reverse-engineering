.class Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$3;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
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

    .line 253
    iput-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$3;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .registers 3

    .line 303
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$3;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-virtual {p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->isClosed()Z

    move-result p1

    if-eqz p1, :cond_f

    .line 304
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$3;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->setPressed(Z)V

    return v0

    :cond_f
    const/4 p1, 0x0

    return p1
.end method

.method public onDoubleTapEvent(Landroid/view/MotionEvent;)Z
    .registers 3

    .line 311
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$3;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-virtual {p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->isClosed()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_10

    .line 312
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$3;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-virtual {p1, v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->setPressed(Z)V

    const/4 p1, 0x1

    return p1

    :cond_10
    return v0
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .registers 5

    .line 265
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_13

    .line 266
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$3;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$200(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V

    const/4 p1, 0x1

    return p1

    :cond_13
    const/4 p1, 0x0

    return p1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .registers 5

    .line 294
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$3;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-virtual {p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->isClosed()Z

    move-result p1

    if-eqz p1, :cond_1e

    .line 295
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$3;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->setPressed(Z)V

    .line 296
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$3;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$300(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Ljava/lang/Runnable;

    move-result-object v0

    const-wide/16 v1, 0x12c

    invoke-virtual {p1, v0, v1, v2}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 297
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$3;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-virtual {p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->performLongClick()Z

    :cond_1e
    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .registers 5

    .line 256
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_13

    .line 257
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$3;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$200(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V

    const/4 p1, 0x1

    return p1

    :cond_13
    const/4 p1, 0x0

    return p1
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .registers 3

    .line 275
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$3;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->setPressed(Z)V

    .line 276
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$3;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-virtual {p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->isClosed()Z

    move-result p1

    if-eqz p1, :cond_15

    .line 277
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$3;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-virtual {p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->performClick()Z

    move-result p1

    return p1

    :cond_15
    return v0
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .registers 3

    .line 285
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$3;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-virtual {p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->isClosed()Z

    move-result p1

    if-eqz p1, :cond_f

    .line 286
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$3;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->setPressed(Z)V

    return v0

    :cond_f
    const/4 p1, 0x0

    return p1
.end method
