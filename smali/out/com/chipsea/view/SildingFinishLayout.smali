.class public Lcom/chipsea/view/SildingFinishLayout;
.super Landroid/widget/RelativeLayout;
.source "SildingFinishLayout.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/view/SildingFinishLayout$OnSildingFinishListener;
    }
.end annotation


# instance fields
.field private downX:I

.field private downY:I

.field private isFinish:Z

.field private isSilding:Z

.field private mParentView:Landroid/view/ViewGroup;

.field private mScroller:Landroid/widget/Scroller;

.field private mTouchSlop:I

.field private onSildingFinishListener:Lcom/chipsea/view/SildingFinishLayout$OnSildingFinishListener;

.field private tempX:I

.field private touchView:Landroid/view/View;

.field private viewWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    .line 66
    invoke-direct {p0, p1, p2, v0}, Lcom/chipsea/view/SildingFinishLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 70
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 72
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p2

    iput p2, p0, Lcom/chipsea/view/SildingFinishLayout;->mTouchSlop:I

    .line 73
    new-instance p2, Landroid/widget/Scroller;

    invoke-direct {p2, p1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/chipsea/view/SildingFinishLayout;->mScroller:Landroid/widget/Scroller;

    return-void
.end method

.method private isTouchOnAbsListView()Z
    .registers 2

    .line 151
    iget-object v0, p0, Lcom/chipsea/view/SildingFinishLayout;->touchView:Landroid/view/View;

    instance-of v0, v0, Landroid/widget/AbsListView;

    return v0
.end method

.method private isTouchOnScrollView()Z
    .registers 2

    .line 160
    iget-object v0, p0, Lcom/chipsea/view/SildingFinishLayout;->touchView:Landroid/view/View;

    instance-of v0, v0, Landroid/widget/ScrollView;

    return v0
.end method

.method private isTouchOnViewPager()Z
    .registers 2

    .line 142
    iget-object v0, p0, Lcom/chipsea/view/SildingFinishLayout;->touchView:Landroid/view/View;

    instance-of v0, v0, Landroidx/viewpager/widget/ViewPager;

    return v0
.end method

.method private scrollOrigin()V
    .registers 8

    .line 130
    iget-object v0, p0, Lcom/chipsea/view/SildingFinishLayout;->mParentView:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getScrollX()I

    move-result v0

    .line 131
    iget-object v1, p0, Lcom/chipsea/view/SildingFinishLayout;->mScroller:Landroid/widget/Scroller;

    iget-object v2, p0, Lcom/chipsea/view/SildingFinishLayout;->mParentView:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getScrollX()I

    move-result v2

    neg-int v4, v0

    .line 132
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v6

    const/4 v3, 0x0

    const/4 v5, 0x0

    .line 131
    invoke-virtual/range {v1 .. v6}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 133
    invoke-virtual {p0}, Lcom/chipsea/view/SildingFinishLayout;->postInvalidate()V

    return-void
.end method

.method private scrollRight()V
    .registers 8

    .line 119
    iget v0, p0, Lcom/chipsea/view/SildingFinishLayout;->viewWidth:I

    iget-object v1, p0, Lcom/chipsea/view/SildingFinishLayout;->mParentView:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getScrollX()I

    move-result v1

    add-int/2addr v0, v1

    .line 121
    iget-object v1, p0, Lcom/chipsea/view/SildingFinishLayout;->mScroller:Landroid/widget/Scroller;

    iget-object v2, p0, Lcom/chipsea/view/SildingFinishLayout;->mParentView:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getScrollX()I

    move-result v2

    neg-int v3, v0

    add-int/lit8 v4, v3, 0x1

    .line 122
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v6

    const/4 v3, 0x0

    const/4 v5, 0x0

    .line 121
    invoke-virtual/range {v1 .. v6}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 123
    invoke-virtual {p0}, Lcom/chipsea/view/SildingFinishLayout;->postInvalidate()V

    return-void
.end method


# virtual methods
.method public clearTouchView(Landroid/view/View;)V
    .registers 2

    .line 111
    invoke-virtual {p1}, Landroid/view/View;->clearFocus()V

    return-void
.end method

.method public computeScroll()V
    .registers 4

    .line 226
    iget-object v0, p0, Lcom/chipsea/view/SildingFinishLayout;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 227
    iget-object v0, p0, Lcom/chipsea/view/SildingFinishLayout;->mParentView:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/chipsea/view/SildingFinishLayout;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->getCurrX()I

    move-result v1

    iget-object v2, p0, Lcom/chipsea/view/SildingFinishLayout;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v2}, Landroid/widget/Scroller;->getCurrY()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->scrollTo(II)V

    .line 228
    invoke-virtual {p0}, Lcom/chipsea/view/SildingFinishLayout;->postInvalidate()V

    .line 229
    iget-object v0, p0, Lcom/chipsea/view/SildingFinishLayout;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 230
    iget-object v0, p0, Lcom/chipsea/view/SildingFinishLayout;->onSildingFinishListener:Lcom/chipsea/view/SildingFinishLayout$OnSildingFinishListener;

    if-eqz v0, :cond_2f

    iget-boolean v1, p0, Lcom/chipsea/view/SildingFinishLayout;->isFinish:Z

    if-eqz v1, :cond_2f

    .line 231
    invoke-interface {v0}, Lcom/chipsea/view/SildingFinishLayout$OnSildingFinishListener;->onSildingFinish()V

    :cond_2f
    return-void
.end method

.method public getTouchView()Landroid/view/View;
    .registers 2

    .line 107
    iget-object v0, p0, Lcom/chipsea/view/SildingFinishLayout;->touchView:Landroid/view/View;

    return-object v0
.end method

.method protected onLayout(ZIIII)V
    .registers 6

    .line 78
    invoke-super/range {p0 .. p5}, Landroid/widget/RelativeLayout;->onLayout(ZIIII)V

    if-eqz p1, :cond_13

    .line 81
    invoke-virtual {p0}, Lcom/chipsea/view/SildingFinishLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iput-object p1, p0, Lcom/chipsea/view/SildingFinishLayout;->mParentView:Landroid/view/ViewGroup;

    .line 82
    invoke-virtual {p0}, Lcom/chipsea/view/SildingFinishLayout;->getWidth()I

    move-result p1

    iput p1, p0, Lcom/chipsea/view/SildingFinishLayout;->viewWidth:I

    :cond_13
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 9

    .line 165
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_92

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eq v0, v1, :cond_78

    if-eq v0, v2, :cond_f

    goto/16 :goto_a2

    .line 171
    :cond_f
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    .line 172
    iget v2, p0, Lcom/chipsea/view/SildingFinishLayout;->tempX:I

    sub-int/2addr v2, v0

    .line 173
    iput v0, p0, Lcom/chipsea/view/SildingFinishLayout;->tempX:I

    .line 174
    iget v4, p0, Lcom/chipsea/view/SildingFinishLayout;->downX:I

    sub-int v4, v0, v4

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    iget v5, p0, Lcom/chipsea/view/SildingFinishLayout;->mTouchSlop:I

    if-le v4, v5, :cond_52

    .line 175
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v4

    float-to-int v4, v4

    iget v5, p0, Lcom/chipsea/view/SildingFinishLayout;->downY:I

    sub-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    iget v5, p0, Lcom/chipsea/view/SildingFinishLayout;->mTouchSlop:I

    if-ge v4, v5, :cond_52

    .line 176
    iput-boolean v1, p0, Lcom/chipsea/view/SildingFinishLayout;->isSilding:Z

    .line 179
    invoke-direct {p0}, Lcom/chipsea/view/SildingFinishLayout;->isTouchOnAbsListView()Z

    move-result v4

    if-eqz v4, :cond_52

    .line 180
    invoke-static {p2}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v4

    .line 183
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v5

    shl-int/lit8 v5, v5, 0x8

    or-int/lit8 v5, v5, 0x3

    .line 182
    invoke-virtual {v4, v5}, Landroid/view/MotionEvent;->setAction(I)V

    .line 184
    invoke-virtual {p1, v4}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 185
    invoke-virtual {v4}, Landroid/view/MotionEvent;->recycle()V

    .line 190
    :cond_52
    iget v4, p0, Lcom/chipsea/view/SildingFinishLayout;->downX:I

    sub-int/2addr v0, v4

    if-ltz v0, :cond_73

    iget-boolean v0, p0, Lcom/chipsea/view/SildingFinishLayout;->isSilding:Z

    if-eqz v0, :cond_73

    .line 191
    iget-object v0, p0, Lcom/chipsea/view/SildingFinishLayout;->mParentView:Landroid/view/ViewGroup;

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->scrollBy(II)V

    .line 194
    invoke-direct {p0}, Lcom/chipsea/view/SildingFinishLayout;->isTouchOnScrollView()Z

    move-result v0

    if-nez v0, :cond_72

    invoke-direct {p0}, Lcom/chipsea/view/SildingFinishLayout;->isTouchOnAbsListView()Z

    move-result v0

    if-nez v0, :cond_72

    .line 195
    invoke-direct {p0}, Lcom/chipsea/view/SildingFinishLayout;->isTouchOnViewPager()Z

    move-result v0

    if-eqz v0, :cond_a2

    :cond_72
    return v1

    .line 199
    :cond_73
    invoke-virtual {p1, p2}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 203
    :cond_78
    iput-boolean v3, p0, Lcom/chipsea/view/SildingFinishLayout;->isSilding:Z

    .line 204
    iget-object v0, p0, Lcom/chipsea/view/SildingFinishLayout;->mParentView:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getScrollX()I

    move-result v0

    iget v4, p0, Lcom/chipsea/view/SildingFinishLayout;->viewWidth:I

    neg-int v4, v4

    div-int/2addr v4, v2

    if-gt v0, v4, :cond_8c

    .line 205
    iput-boolean v1, p0, Lcom/chipsea/view/SildingFinishLayout;->isFinish:Z

    .line 206
    invoke-direct {p0}, Lcom/chipsea/view/SildingFinishLayout;->scrollRight()V

    goto :goto_a2

    .line 208
    :cond_8c
    invoke-direct {p0}, Lcom/chipsea/view/SildingFinishLayout;->scrollOrigin()V

    .line 209
    iput-boolean v3, p0, Lcom/chipsea/view/SildingFinishLayout;->isFinish:Z

    goto :goto_a2

    .line 167
    :cond_92
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/chipsea/view/SildingFinishLayout;->tempX:I

    iput v0, p0, Lcom/chipsea/view/SildingFinishLayout;->downX:I

    .line 168
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/chipsea/view/SildingFinishLayout;->downY:I

    .line 215
    :cond_a2
    :goto_a2
    invoke-direct {p0}, Lcom/chipsea/view/SildingFinishLayout;->isTouchOnScrollView()Z

    move-result v0

    if-nez v0, :cond_b6

    invoke-direct {p0}, Lcom/chipsea/view/SildingFinishLayout;->isTouchOnAbsListView()Z

    move-result v0

    if-nez v0, :cond_b6

    .line 216
    invoke-direct {p0}, Lcom/chipsea/view/SildingFinishLayout;->isTouchOnViewPager()Z

    move-result v0

    if-eqz v0, :cond_b5

    goto :goto_b6

    :cond_b5
    return v1

    .line 217
    :cond_b6
    :goto_b6
    invoke-virtual {p1, p2}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setOnSildingFinishListener(Lcom/chipsea/view/SildingFinishLayout$OnSildingFinishListener;)V
    .registers 2

    .line 93
    iput-object p1, p0, Lcom/chipsea/view/SildingFinishLayout;->onSildingFinishListener:Lcom/chipsea/view/SildingFinishLayout$OnSildingFinishListener;

    return-void
.end method

.method public setTouchView(Landroid/view/View;)V
    .registers 2

    .line 102
    iput-object p1, p0, Lcom/chipsea/view/SildingFinishLayout;->touchView:Landroid/view/View;

    .line 103
    invoke-virtual {p1, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method
