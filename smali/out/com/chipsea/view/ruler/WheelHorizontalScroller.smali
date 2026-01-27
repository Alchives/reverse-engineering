.class public Lcom/chipsea/view/ruler/WheelHorizontalScroller;
.super Ljava/lang/Object;
.source "WheelHorizontalScroller.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;
    }
.end annotation


# static fields
.field public static final MIN_DELTA_FOR_SCROLLING:I = 0x1

.field public static final SCROLLING_DURATION:I = 0x190


# instance fields
.field private final MESSAGE_JUSTIFY:I

.field private final MESSAGE_SCROLL:I

.field private animationHandler:Landroid/os/Handler;

.field private context:Landroid/content/Context;

.field private gestureDetector:Landroid/view/GestureDetector;

.field private gestureListener:Landroid/view/GestureDetector$SimpleOnGestureListener;

.field private isScrollingPerformed:Z

.field private lastScrollX:I

.field private lastTouchedX:F

.field private listener:Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;

.field private scroller:Landroid/widget/Scroller;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;)V
    .registers 6

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 123
    new-instance v0, Lcom/chipsea/view/ruler/WheelHorizontalScroller$1;

    invoke-direct {v0, p0}, Lcom/chipsea/view/ruler/WheelHorizontalScroller$1;-><init>(Lcom/chipsea/view/ruler/WheelHorizontalScroller;)V

    iput-object v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->gestureListener:Landroid/view/GestureDetector$SimpleOnGestureListener;

    const/4 v0, 0x0

    .line 179
    iput v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->MESSAGE_SCROLL:I

    const/4 v1, 0x1

    .line 180
    iput v1, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->MESSAGE_JUSTIFY:I

    .line 202
    new-instance v1, Landroid/os/Handler;

    new-instance v2, Lcom/chipsea/view/ruler/WheelHorizontalScroller$2;

    invoke-direct {v2, p0}, Lcom/chipsea/view/ruler/WheelHorizontalScroller$2;-><init>(Lcom/chipsea/view/ruler/WheelHorizontalScroller;)V

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v1, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->animationHandler:Landroid/os/Handler;

    .line 78
    new-instance v1, Landroid/view/GestureDetector;

    iget-object v2, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->gestureListener:Landroid/view/GestureDetector$SimpleOnGestureListener;

    invoke-direct {v1, p1, v2}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v1, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->gestureDetector:Landroid/view/GestureDetector;

    .line 79
    invoke-virtual {v1, v0}, Landroid/view/GestureDetector;->setIsLongpressEnabled(Z)V

    .line 80
    new-instance v0, Landroid/widget/Scroller;

    invoke-direct {v0, p1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->scroller:Landroid/widget/Scroller;

    const v1, 0x3d4ccccd    # 0.05f

    .line 81
    invoke-virtual {v0, v1}, Landroid/widget/Scroller;->setFriction(F)V

    .line 83
    iput-object p2, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->listener:Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;

    .line 84
    iput-object p1, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/view/ruler/WheelHorizontalScroller;)I
    .registers 1

    .line 16
    iget p0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->lastScrollX:I

    return p0
.end method

.method static synthetic access$002(Lcom/chipsea/view/ruler/WheelHorizontalScroller;I)I
    .registers 2

    .line 16
    iput p1, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->lastScrollX:I

    return p1
.end method

.method static synthetic access$100(Lcom/chipsea/view/ruler/WheelHorizontalScroller;)Landroid/widget/Scroller;
    .registers 1

    .line 16
    iget-object p0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->scroller:Landroid/widget/Scroller;

    return-object p0
.end method

.method static synthetic access$200(Lcom/chipsea/view/ruler/WheelHorizontalScroller;I)V
    .registers 2

    .line 16
    invoke-direct {p0, p1}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->setNextMessage(I)V

    return-void
.end method

.method static synthetic access$300(Lcom/chipsea/view/ruler/WheelHorizontalScroller;)Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;
    .registers 1

    .line 16
    iget-object p0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->listener:Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;

    return-object p0
.end method

.method static synthetic access$400(Lcom/chipsea/view/ruler/WheelHorizontalScroller;)Landroid/os/Handler;
    .registers 1

    .line 16
    iget-object p0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->animationHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$500(Lcom/chipsea/view/ruler/WheelHorizontalScroller;)V
    .registers 1

    .line 16
    invoke-direct {p0}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->justify()V

    return-void
.end method

.method private clearMessages()V
    .registers 3

    .line 197
    iget-object v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->animationHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 198
    iget-object v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->animationHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method private justify()V
    .registers 2

    .line 234
    iget-object v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->listener:Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;

    invoke-interface {v0}, Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;->onJustify()V

    const/4 v0, 0x1

    .line 235
    invoke-direct {p0, v0}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->setNextMessage(I)V

    return-void
.end method

.method private setNextMessage(I)V
    .registers 3

    .line 189
    invoke-direct {p0}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->clearMessages()V

    .line 190
    iget-object v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->animationHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method private startScrolling()V
    .registers 2

    .line 242
    iget-boolean v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->isScrollingPerformed:Z

    if-nez v0, :cond_c

    const/4 v0, 0x1

    .line 243
    iput-boolean v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->isScrollingPerformed:Z

    .line 244
    iget-object v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->listener:Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;

    invoke-interface {v0}, Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;->onStarted()V

    :cond_c
    return-void
.end method


# virtual methods
.method finishScrolling()V
    .registers 2

    .line 252
    iget-boolean v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->isScrollingPerformed:Z

    if-eqz v0, :cond_c

    .line 253
    iget-object v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->listener:Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;

    invoke-interface {v0}, Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;->onFinished()V

    const/4 v0, 0x0

    .line 254
    iput-boolean v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->isScrollingPerformed:Z

    :cond_c
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 152
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_24

    const/4 v2, 0x2

    if-eq v0, v2, :cond_b

    goto :goto_32

    .line 161
    :cond_b
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->lastTouchedX:F

    sub-float/2addr v0, v2

    float-to-int v0, v0

    if-eqz v0, :cond_32

    .line 163
    invoke-direct {p0}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->startScrolling()V

    .line 164
    iget-object v2, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->listener:Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;

    invoke-interface {v2, v0}, Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;->onScroll(I)V

    .line 165
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->lastTouchedX:F

    goto :goto_32

    .line 154
    :cond_24
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->lastTouchedX:F

    .line 155
    iget-object v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0, v1}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 156
    invoke-direct {p0}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->clearMessages()V

    .line 170
    :cond_32
    :goto_32
    iget-object v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->gestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_43

    .line 171
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_43

    .line 172
    invoke-direct {p0}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->justify()V

    :cond_43
    return v1
.end method

.method public scroll(II)V
    .registers 10

    .line 107
    iget-object v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->scroller:Landroid/widget/Scroller;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Scroller;->forceFinished(Z)V

    const/4 v0, 0x0

    .line 108
    iput v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->lastScrollX:I

    .line 109
    iget-object v1, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->scroller:Landroid/widget/Scroller;

    if-eqz p2, :cond_f

    move v6, p2

    goto :goto_13

    :cond_f
    const/16 p2, 0x190

    const/16 v6, 0x190

    :goto_13
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move v4, p1

    invoke-virtual/range {v1 .. v6}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 111
    invoke-direct {p0, v0}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->setNextMessage(I)V

    .line 112
    invoke-direct {p0}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->startScrolling()V

    return-void
.end method

.method public setInterpolator(Landroid/view/animation/Interpolator;)V
    .registers 4

    .line 94
    iget-object v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->scroller:Landroid/widget/Scroller;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 95
    new-instance v0, Landroid/widget/Scroller;

    iget-object v1, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->context:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->scroller:Landroid/widget/Scroller;

    return-void
.end method

.method public stopScrolling()V
    .registers 3

    .line 119
    iget-object v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->scroller:Landroid/widget/Scroller;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Scroller;->forceFinished(Z)V

    return-void
.end method
