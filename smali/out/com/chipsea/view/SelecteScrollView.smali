.class public Lcom/chipsea/view/SelecteScrollView;
.super Landroid/view/View;
.source "SelecteScrollView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/view/SelecteScrollView$OnScrollingListener;
    }
.end annotation


# static fields
.field private static final BUTTOM:I = 0x2

.field private static final CENTER:I = 0x0

.field private static final TOP:I = 0x1


# instance fields
.field private final SHADOWS_COLORS:[I

.field private isDisallowIntercept:Z

.field private isScrollingPerformed:Z

.field private mCurrIndex:I

.field private mDownFocusX:F

.field private mDownFocusY:F

.field private mGravity:I

.field private mLeftShadow:Landroid/graphics/drawable/GradientDrawable;

.field private mMaxCount:I

.field private mRightShadow:Landroid/graphics/drawable/GradientDrawable;

.field private mShadowHeight:I

.field private mTextColor:I

.field private mTextSize:I

.field private mTextWidth:I

.field private onWheelListener:Lcom/chipsea/view/SelecteScrollView$OnScrollingListener;

.field private ratio:I

.field private scroller:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

.field scrollingListener:Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;

.field private scrollingOffset:I

.field private textList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private textPaint:Landroid/text/TextPaint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 77
    invoke-direct {p0, p1, v0}, Lcom/chipsea/view/SelecteScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 78
    invoke-direct {p0}, Lcom/chipsea/view/SelecteScrollView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    .line 82
    invoke-direct {p0, p1, p2, v0}, Lcom/chipsea/view/SelecteScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 83
    invoke-direct {p0}, Lcom/chipsea/view/SelecteScrollView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 8

    .line 87
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p3, 0x14

    .line 31
    iput p3, p0, Lcom/chipsea/view/SelecteScrollView;->mTextSize:I

    const/high16 v0, -0x1000000

    .line 33
    iput v0, p0, Lcom/chipsea/view/SelecteScrollView;->mTextColor:I

    const/4 v1, 0x0

    .line 35
    iput v1, p0, Lcom/chipsea/view/SelecteScrollView;->mCurrIndex:I

    const/4 v2, 0x1

    .line 41
    iput v2, p0, Lcom/chipsea/view/SelecteScrollView;->ratio:I

    .line 48
    new-instance v3, Landroid/text/TextPaint;

    invoke-direct {v3, v2}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v3, p0, Lcom/chipsea/view/SelecteScrollView;->textPaint:Landroid/text/TextPaint;

    const/4 v2, 0x0

    .line 63
    iput-object v2, p0, Lcom/chipsea/view/SelecteScrollView;->mLeftShadow:Landroid/graphics/drawable/GradientDrawable;

    .line 68
    iput-object v2, p0, Lcom/chipsea/view/SelecteScrollView;->mRightShadow:Landroid/graphics/drawable/GradientDrawable;

    const/4 v2, 0x7

    new-array v2, v2, [I

    .line 73
    fill-array-data v2, :array_b2

    iput-object v2, p0, Lcom/chipsea/view/SelecteScrollView;->SHADOWS_COLORS:[I

    .line 154
    new-instance v2, Lcom/chipsea/view/SelecteScrollView$1;

    invoke-direct {v2, p0}, Lcom/chipsea/view/SelecteScrollView$1;-><init>(Lcom/chipsea/view/SelecteScrollView;)V

    iput-object v2, p0, Lcom/chipsea/view/SelecteScrollView;->scrollingListener:Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;

    .line 88
    new-instance v2, Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    iget-object v3, p0, Lcom/chipsea/view/SelecteScrollView;->scrollingListener:Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;

    invoke-direct {v2, p1, v3}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;-><init>(Landroid/content/Context;Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;)V

    iput-object v2, p0, Lcom/chipsea/view/SelecteScrollView;->scroller:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    .line 89
    invoke-direct {p0}, Lcom/chipsea/view/SelecteScrollView;->init()V

    .line 91
    sget-object v2, Lcom/leaone/btcontrol/view_library/R$styleable;->MidScrollView:[I

    invoke-virtual {p1, p2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 93
    sget v2, Lcom/leaone/btcontrol/view_library/R$styleable;->MidScrollView_mGravity:I

    invoke-virtual {p2, v2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    iput v2, p0, Lcom/chipsea/view/SelecteScrollView;->mGravity:I

    .line 94
    sget v2, Lcom/leaone/btcontrol/view_library/R$styleable;->MidScrollView_mShadowsHeight:I

    const/4 v3, -0x1

    invoke-virtual {p2, v2, v3}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v2

    iput v2, p0, Lcom/chipsea/view/SelecteScrollView;->mShadowHeight:I

    .line 97
    sget v2, Lcom/leaone/btcontrol/view_library/R$styleable;->MidScrollView_mtextcolor:I

    invoke-virtual {p2, v2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/chipsea/view/SelecteScrollView;->mTextColor:I

    .line 99
    sget v0, Lcom/leaone/btcontrol/view_library/R$styleable;->MidScrollView_mtextSize:I

    invoke-virtual {p2, v0, p3}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p3

    iput p3, p0, Lcom/chipsea/view/SelecteScrollView;->mTextSize:I

    .line 101
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView;->textPaint:Landroid/text/TextPaint;

    int-to-float p3, p3

    invoke-static {p1, p3}, Lcom/chipsea/view/SelecteScrollView;->dip2px(Landroid/content/Context;F)I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {v0, p3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 102
    iget-object p3, p0, Lcom/chipsea/view/SelecteScrollView;->textPaint:Landroid/text/TextPaint;

    iget v0, p0, Lcom/chipsea/view/SelecteScrollView;->mTextColor:I

    invoke-virtual {p3, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 103
    iget-object p3, p0, Lcom/chipsea/view/SelecteScrollView;->textPaint:Landroid/text/TextPaint;

    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p3, v0}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 104
    iget-object p3, p0, Lcom/chipsea/view/SelecteScrollView;->textPaint:Landroid/text/TextPaint;

    invoke-static {p1}, Lcom/chipsea/view/text/CustomTextView;->getExTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 105
    sget p3, Lcom/leaone/btcontrol/view_library/R$styleable;->MidScrollView_mShadowsColor:I

    invoke-virtual {p2, p3, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p3

    .line 107
    :goto_87
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView;->SHADOWS_COLORS:[I

    array-length v2, v0

    if-ge v1, v2, :cond_94

    .line 108
    aget v2, v0, v1

    and-int/2addr v2, p3

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_87

    .line 110
    :cond_94
    sget p3, Lcom/leaone/btcontrol/view_library/R$styleable;->MidScrollView_mtextRatio:I

    const/4 v0, 0x4

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p3

    iput p3, p0, Lcom/chipsea/view/SelecteScrollView;->ratio:I

    .line 111
    invoke-static {p1}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result p1

    if-eqz p1, :cond_aa

    .line 112
    iput v0, p0, Lcom/chipsea/view/SelecteScrollView;->ratio:I

    goto :goto_ad

    :cond_aa
    const/4 p1, 0x3

    .line 114
    iput p1, p0, Lcom/chipsea/view/SelecteScrollView;->ratio:I

    .line 116
    :goto_ad
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    nop

    :array_b2
    .array-data 4
        -0x1
        -0x1f000001
        -0x5f000001
        -0x7f000001
        0x50ffffff
        0x10ffffff
        0xffffff
    .end array-data
.end method

.method static synthetic access$000(Lcom/chipsea/view/SelecteScrollView;)Z
    .registers 1

    .line 28
    iget-boolean p0, p0, Lcom/chipsea/view/SelecteScrollView;->isScrollingPerformed:Z

    return p0
.end method

.method static synthetic access$002(Lcom/chipsea/view/SelecteScrollView;Z)Z
    .registers 2

    .line 28
    iput-boolean p1, p0, Lcom/chipsea/view/SelecteScrollView;->isScrollingPerformed:Z

    return p1
.end method

.method static synthetic access$100(Lcom/chipsea/view/SelecteScrollView;)V
    .registers 1

    .line 28
    invoke-direct {p0}, Lcom/chipsea/view/SelecteScrollView;->notifyScrollingListenersAboutStart()V

    return-void
.end method

.method static synthetic access$200(Lcom/chipsea/view/SelecteScrollView;I)V
    .registers 2

    .line 28
    invoke-direct {p0, p1}, Lcom/chipsea/view/SelecteScrollView;->doScroll(I)V

    return-void
.end method

.method static synthetic access$300(Lcom/chipsea/view/SelecteScrollView;)Z
    .registers 1

    .line 28
    invoke-direct {p0}, Lcom/chipsea/view/SelecteScrollView;->thatExceed()Z

    move-result p0

    return p0
.end method

.method static synthetic access$400(Lcom/chipsea/view/SelecteScrollView;)I
    .registers 1

    .line 28
    iget p0, p0, Lcom/chipsea/view/SelecteScrollView;->mCurrIndex:I

    return p0
.end method

.method static synthetic access$500(Lcom/chipsea/view/SelecteScrollView;I)V
    .registers 2

    .line 28
    invoke-direct {p0, p1}, Lcom/chipsea/view/SelecteScrollView;->notifyScrollingListenersAboutEnd(I)V

    return-void
.end method

.method static synthetic access$600(Lcom/chipsea/view/SelecteScrollView;)I
    .registers 1

    .line 28
    iget p0, p0, Lcom/chipsea/view/SelecteScrollView;->scrollingOffset:I

    return p0
.end method

.method static synthetic access$602(Lcom/chipsea/view/SelecteScrollView;I)I
    .registers 2

    .line 28
    iput p1, p0, Lcom/chipsea/view/SelecteScrollView;->scrollingOffset:I

    return p1
.end method

.method static synthetic access$700(Lcom/chipsea/view/SelecteScrollView;)I
    .registers 1

    .line 28
    iget p0, p0, Lcom/chipsea/view/SelecteScrollView;->mTextWidth:I

    return p0
.end method

.method static synthetic access$800(Lcom/chipsea/view/SelecteScrollView;)Lcom/chipsea/view/ruler/WheelHorizontalScroller;
    .registers 1

    .line 28
    iget-object p0, p0, Lcom/chipsea/view/SelecteScrollView;->scroller:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    return-object p0
.end method

.method public static dip2px(Landroid/content/Context;F)I
    .registers 2

    .line 120
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private doScroll(I)V
    .registers 5

    .line 236
    iget v0, p0, Lcom/chipsea/view/SelecteScrollView;->scrollingOffset:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/chipsea/view/SelecteScrollView;->scrollingOffset:I

    .line 237
    iget p1, p0, Lcom/chipsea/view/SelecteScrollView;->mTextWidth:I

    div-int v1, v0, p1

    if-eqz v1, :cond_27

    .line 240
    iget v2, p0, Lcom/chipsea/view/SelecteScrollView;->mCurrIndex:I

    sub-int/2addr v2, v1

    iput v2, p0, Lcom/chipsea/view/SelecteScrollView;->mCurrIndex:I

    mul-int v1, v1, p1

    sub-int/2addr v0, v1

    .line 241
    iput v0, p0, Lcom/chipsea/view/SelecteScrollView;->scrollingOffset:I

    .line 242
    iget-object p1, p0, Lcom/chipsea/view/SelecteScrollView;->onWheelListener:Lcom/chipsea/view/SelecteScrollView$OnScrollingListener;

    if-eqz p1, :cond_27

    const/4 v0, 0x0

    .line 244
    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v1, p0, Lcom/chipsea/view/SelecteScrollView;->mMaxCount:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 243
    invoke-interface {p1, p0, v0}, Lcom/chipsea/view/SelecteScrollView$OnScrollingListener;->onChanged(Lcom/chipsea/view/SelecteScrollView;I)V

    .line 247
    :cond_27
    invoke-virtual {p0}, Lcom/chipsea/view/SelecteScrollView;->invalidate()V

    return-void
.end method

.method private drawText(Landroid/graphics/Canvas;II)V
    .registers 15

    .line 279
    iget v0, p0, Lcom/chipsea/view/SelecteScrollView;->scrollingOffset:I

    .line 280
    iget v1, p0, Lcom/chipsea/view/SelecteScrollView;->mCurrIndex:I

    .line 284
    iget-object v2, p0, Lcom/chipsea/view/SelecteScrollView;->textPaint:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v2

    .line 285
    iget v3, p0, Lcom/chipsea/view/SelecteScrollView;->mGravity:I

    const/4 v4, 0x1

    const/high16 v5, 0x40000000    # 2.0f

    if-ne v3, v4, :cond_18

    .line 286
    iget p3, v2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    goto :goto_34

    :cond_18
    const/4 v4, 0x2

    if-ne v3, v4, :cond_1d

    int-to-float p3, p3

    goto :goto_34

    :cond_1d
    if-nez v3, :cond_29

    .line 290
    div-int/2addr p3, v4

    int-to-float p3, p3

    iget v2, v2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    div-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    goto :goto_32

    .line 292
    :cond_29
    div-int/2addr p3, v4

    int-to-float p3, p3

    iget v2, v2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    div-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    :goto_32
    add-float/2addr p3, v2

    sub-float/2addr p3, v5

    :goto_34
    const/4 v2, 0x0

    .line 294
    :goto_35
    iget v3, p0, Lcom/chipsea/view/SelecteScrollView;->mMaxCount:I

    if-gt v2, v3, :cond_8d

    int-to-float v4, p2

    div-float v6, v4, v5

    .line 296
    iget v7, p0, Lcom/chipsea/view/SelecteScrollView;->mTextWidth:I

    mul-int v7, v7, v2

    int-to-float v7, v7

    add-float/2addr v7, v6

    int-to-float v8, v0

    add-float/2addr v7, v8

    add-int v9, v1, v2

    const-string v10, ""

    cmpg-float v4, v7, v4

    if-gtz v4, :cond_61

    if-ltz v9, :cond_61

    if-gt v9, v3, :cond_61

    .line 299
    iget-object v3, p0, Lcom/chipsea/view/SelecteScrollView;->textList:Ljava/util/ArrayList;

    if-nez v3, :cond_56

    move-object v3, v10

    goto :goto_5c

    :cond_56
    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    :goto_5c
    iget-object v4, p0, Lcom/chipsea/view/SelecteScrollView;->textPaint:Landroid/text/TextPaint;

    invoke-virtual {p1, v3, v7, p3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 303
    :cond_61
    iget v3, p0, Lcom/chipsea/view/SelecteScrollView;->mTextWidth:I

    mul-int v3, v3, v2

    int-to-float v3, v3

    sub-float/2addr v6, v3

    add-float/2addr v6, v8

    sub-int v3, v1, v2

    .line 305
    invoke-virtual {p0}, Lcom/chipsea/view/SelecteScrollView;->getPaddingLeft()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v4, v6, v4

    if-lez v4, :cond_8a

    if-ltz v3, :cond_8a

    iget v4, p0, Lcom/chipsea/view/SelecteScrollView;->mMaxCount:I

    if-gt v3, v4, :cond_8a

    .line 307
    iget-object v4, p0, Lcom/chipsea/view/SelecteScrollView;->textList:Ljava/util/ArrayList;

    if-nez v4, :cond_7e

    goto :goto_85

    :cond_7e
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Ljava/lang/String;

    :goto_85
    iget-object v3, p0, Lcom/chipsea/view/SelecteScrollView;->textPaint:Landroid/text/TextPaint;

    invoke-virtual {p1, v10, v6, p3, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_8a
    add-int/lit8 v2, v2, 0x1

    goto :goto_35

    :cond_8d
    return-void
.end method

.method private init()V
    .registers 4

    .line 125
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    iget-object v2, p0, Lcom/chipsea/view/SelecteScrollView;->SHADOWS_COLORS:[I

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    iput-object v0, p0, Lcom/chipsea/view/SelecteScrollView;->mLeftShadow:Landroid/graphics/drawable/GradientDrawable;

    .line 127
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->RIGHT_LEFT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    iget-object v2, p0, Lcom/chipsea/view/SelecteScrollView;->SHADOWS_COLORS:[I

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    iput-object v0, p0, Lcom/chipsea/view/SelecteScrollView;->mRightShadow:Landroid/graphics/drawable/GradientDrawable;

    return-void
.end method

.method private notifyScrollingListenersAboutEnd(I)V
    .registers 3

    .line 383
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView;->onWheelListener:Lcom/chipsea/view/SelecteScrollView$OnScrollingListener;

    if-eqz v0, :cond_7

    .line 384
    invoke-interface {v0, p0, p1}, Lcom/chipsea/view/SelecteScrollView$OnScrollingListener;->onScrollingFinished(Lcom/chipsea/view/SelecteScrollView;I)V

    :cond_7
    return-void
.end method

.method private notifyScrollingListenersAboutStart()V
    .registers 2

    .line 377
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView;->onWheelListener:Lcom/chipsea/view/SelecteScrollView$OnScrollingListener;

    if-eqz v0, :cond_7

    .line 378
    invoke-interface {v0, p0}, Lcom/chipsea/view/SelecteScrollView$OnScrollingListener;->onScrollingStarted(Lcom/chipsea/view/SelecteScrollView;)V

    :cond_7
    return-void
.end method

.method private thatExceed()Z
    .registers 4

    .line 203
    iget v0, p0, Lcom/chipsea/view/SelecteScrollView;->mCurrIndex:I

    const/4 v1, 0x0

    if-gez v0, :cond_a

    .line 204
    iget v2, p0, Lcom/chipsea/view/SelecteScrollView;->mTextWidth:I

    :goto_7
    mul-int v0, v0, v2

    goto :goto_13

    .line 205
    :cond_a
    iget v2, p0, Lcom/chipsea/view/SelecteScrollView;->mMaxCount:I

    if-le v0, v2, :cond_12

    sub-int/2addr v0, v2

    .line 206
    iget v2, p0, Lcom/chipsea/view/SelecteScrollView;->mTextWidth:I

    goto :goto_7

    :cond_12
    const/4 v0, 0x0

    :goto_13
    if-eqz v0, :cond_21

    .line 209
    iput v1, p0, Lcom/chipsea/view/SelecteScrollView;->scrollingOffset:I

    .line 210
    iget-object v1, p0, Lcom/chipsea/view/SelecteScrollView;->scroller:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    neg-int v0, v0

    const/16 v2, 0x64

    invoke-virtual {v1, v0, v2}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->scroll(II)V

    const/4 v0, 0x1

    return v0

    :cond_21
    return v1
.end method


# virtual methods
.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 7

    .line 133
    invoke-super {p0, p1}, Landroid/view/View;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 134
    iget v0, p0, Lcom/chipsea/view/SelecteScrollView;->mShadowHeight:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_e

    .line 135
    invoke-virtual {p0}, Lcom/chipsea/view/SelecteScrollView;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/chipsea/view/SelecteScrollView;->mShadowHeight:I

    .line 137
    :cond_e
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView;->mLeftShadow:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Lcom/chipsea/view/SelecteScrollView;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    const/4 v2, 0x0

    const/16 v3, 0x64

    invoke-virtual {v0, v2, v2, v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    .line 138
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView;->mLeftShadow:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 139
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView;->mRightShadow:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Lcom/chipsea/view/SelecteScrollView;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/chipsea/view/SelecteScrollView;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    sub-int/2addr v1, v4

    invoke-virtual {p0}, Lcom/chipsea/view/SelecteScrollView;->getWidth()I

    move-result v4

    invoke-virtual {v0, v1, v2, v4, v3}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    .line 140
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView;->mRightShadow:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public getCurrentIndex()I
    .registers 3

    .line 232
    iget v0, p0, Lcom/chipsea/view/SelecteScrollView;->mCurrIndex:I

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v1, p0, Lcom/chipsea/view/SelecteScrollView;->mMaxCount:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method

.method protected notifyScrollingListeners(I)V
    .registers 3

    .line 373
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView;->onWheelListener:Lcom/chipsea/view/SelecteScrollView$OnScrollingListener;

    invoke-interface {v0, p0, p1}, Lcom/chipsea/view/SelecteScrollView$OnScrollingListener;->onChanged(Lcom/chipsea/view/SelecteScrollView;I)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 5

    .line 252
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 253
    invoke-virtual {p0}, Lcom/chipsea/view/SelecteScrollView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/chipsea/view/SelecteScrollView;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/chipsea/view/SelecteScrollView;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    .line 255
    invoke-virtual {p0}, Lcom/chipsea/view/SelecteScrollView;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/chipsea/view/SelecteScrollView;->getPaddingTop()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/chipsea/view/SelecteScrollView;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    .line 256
    invoke-direct {p0, p1, v0, v1}, Lcom/chipsea/view/SelecteScrollView;->drawText(Landroid/graphics/Canvas;II)V

    return-void
.end method

.method protected onMeasure(II)V
    .registers 4

    .line 145
    invoke-virtual {p0}, Lcom/chipsea/view/SelecteScrollView;->getSuggestedMinimumWidth()I

    move-result v0

    invoke-static {v0, p1}, Lcom/chipsea/view/SelecteScrollView;->getDefaultSize(II)I

    move-result p1

    .line 147
    invoke-virtual {p0}, Lcom/chipsea/view/SelecteScrollView;->getSuggestedMinimumHeight()I

    move-result v0

    invoke-static {v0, p2}, Lcom/chipsea/view/SelecteScrollView;->getDefaultSize(II)I

    move-result p2

    .line 149
    iget v0, p0, Lcom/chipsea/view/SelecteScrollView;->ratio:I

    div-int v0, p1, v0

    iput v0, p0, Lcom/chipsea/view/SelecteScrollView;->mTextWidth:I

    .line 150
    invoke-virtual {p0, p1, p2}, Lcom/chipsea/view/SelecteScrollView;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 320
    invoke-virtual {p0}, Lcom/chipsea/view/SelecteScrollView;->isEnabled()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_8

    return v1

    .line 323
    :cond_8
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_56

    if-eq v0, v1, :cond_45

    const/4 v2, 0x2

    if-eq v0, v2, :cond_17

    const/4 v1, 0x3

    if-eq v0, v1, :cond_45

    goto :goto_62

    .line 329
    :cond_17
    iget-boolean v0, p0, Lcom/chipsea/view/SelecteScrollView;->isDisallowIntercept:Z

    if-nez v0, :cond_62

    .line 330
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v2, p0, Lcom/chipsea/view/SelecteScrollView;->mDownFocusY:F

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 331
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget v3, p0, Lcom/chipsea/view/SelecteScrollView;->mDownFocusX:F

    sub-float/2addr v2, v3

    .line 330
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v0, v0, v2

    if-gez v0, :cond_62

    .line 332
    iput-boolean v1, p0, Lcom/chipsea/view/SelecteScrollView;->isDisallowIntercept:Z

    .line 333
    invoke-virtual {p0}, Lcom/chipsea/view/SelecteScrollView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_62

    .line 334
    invoke-virtual {p0}, Lcom/chipsea/view/SelecteScrollView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_62

    .line 340
    :cond_45
    invoke-virtual {p0}, Lcom/chipsea/view/SelecteScrollView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_53

    .line 341
    invoke-virtual {p0}, Lcom/chipsea/view/SelecteScrollView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 343
    :cond_53
    iput-boolean v1, p0, Lcom/chipsea/view/SelecteScrollView;->isDisallowIntercept:Z

    goto :goto_62

    .line 325
    :cond_56
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/chipsea/view/SelecteScrollView;->mDownFocusX:F

    .line 326
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/chipsea/view/SelecteScrollView;->mDownFocusY:F

    .line 346
    :cond_62
    :goto_62
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView;->scroller:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    invoke-virtual {v0, p1}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public removeScrollingListener()V
    .registers 2

    const/4 v0, 0x0

    .line 364
    iput-object v0, p0, Lcom/chipsea/view/SelecteScrollView;->onWheelListener:Lcom/chipsea/view/SelecteScrollView$OnScrollingListener;

    return-void
.end method

.method public scrollTo(I)V
    .registers 3

    .line 217
    iput p1, p0, Lcom/chipsea/view/SelecteScrollView;->mCurrIndex:I

    if-gez p1, :cond_8

    const/4 p1, 0x0

    .line 219
    iput p1, p0, Lcom/chipsea/view/SelecteScrollView;->mCurrIndex:I

    goto :goto_e

    .line 220
    :cond_8
    iget v0, p0, Lcom/chipsea/view/SelecteScrollView;->mMaxCount:I

    if-le p1, v0, :cond_e

    .line 221
    iput v0, p0, Lcom/chipsea/view/SelecteScrollView;->mCurrIndex:I

    .line 223
    :cond_e
    :goto_e
    invoke-virtual {p0}, Lcom/chipsea/view/SelecteScrollView;->invalidate()V

    return-void
.end method

.method public setOnScrollingListener(Lcom/chipsea/view/SelecteScrollView$OnScrollingListener;)V
    .registers 2

    .line 357
    iput-object p1, p0, Lcom/chipsea/view/SelecteScrollView;->onWheelListener:Lcom/chipsea/view/SelecteScrollView$OnScrollingListener;

    return-void
.end method

.method public setTexts(Ljava/util/ArrayList;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 265
    iput-object p1, p0, Lcom/chipsea/view/SelecteScrollView;->textList:Ljava/util/ArrayList;

    if-nez p1, :cond_8

    const/4 p1, 0x0

    .line 267
    iput p1, p0, Lcom/chipsea/view/SelecteScrollView;->mMaxCount:I

    goto :goto_10

    .line 269
    :cond_8
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/chipsea/view/SelecteScrollView;->mMaxCount:I

    :goto_10
    return-void
.end method
