.class public Lcom/chipsea/view/ruler/RulerWheel;
.super Landroid/view/View;
.source "RulerWheel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/view/ruler/RulerWheel$OnWheelScrollListener;
    }
.end annotation


# static fields
.field public static final MOD_TYPE_HALF:I = 0x2

.field public static final MOD_TYPE_SCALE:I = 0x5


# instance fields
.field private final SHADOWS_COLORS:[I

.field private context:Landroid/content/Context;

.field private isDisallowIntercept:Z

.field private isScaleValue:Z

.field private isScrollingPerformed:Z

.field private linePaint:Landroid/graphics/Paint;

.field private mCurrValue:I

.field private mDownFocusX:F

.field private mDownFocusY:F

.field private mLeftShadow:Landroid/graphics/drawable/GradientDrawable;

.field private mLineColorMax:I

.field private mLineColorMid:I

.field private mLineColorMin:I

.field private mLineDivder:I

.field private mLineHeighMax:I

.field private mLineHeighMid:I

.field private mLineHeighMin:I

.field private mMaxValue:I

.field private mModType:I

.field private mRightShadow:Landroid/graphics/drawable/GradientDrawable;

.field private mTextColor:I

.field private mTextSize:I

.field private mTpDesiredWidth:F

.field private markPaint:Landroid/graphics/Paint;

.field private midBitmap:Landroid/graphics/Bitmap;

.field private onWheelListener:Lcom/chipsea/view/ruler/RulerWheel$OnWheelScrollListener;

.field private scroller:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

.field scrollingListener:Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;

.field private scrollingOffset:I

.field private textPaint:Landroid/text/TextPaint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 88
    invoke-direct {p0, p1, v0}, Lcom/chipsea/view/ruler/RulerWheel;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 89
    iput-object p1, p0, Lcom/chipsea/view/ruler/RulerWheel;->context:Landroid/content/Context;

    .line 90
    invoke-direct {p0}, Lcom/chipsea/view/ruler/RulerWheel;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    .line 94
    invoke-direct {p0, p1, p2, v0}, Lcom/chipsea/view/ruler/RulerWheel;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 95
    iput-object p1, p0, Lcom/chipsea/view/ruler/RulerWheel;->context:Landroid/content/Context;

    .line 96
    invoke-direct {p0}, Lcom/chipsea/view/ruler/RulerWheel;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 6

    .line 100
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p3, 0x24

    .line 30
    iput p3, p0, Lcom/chipsea/view/ruler/RulerWheel;->mTextSize:I

    const/high16 p3, -0x1000000

    .line 32
    iput p3, p0, Lcom/chipsea/view/ruler/RulerWheel;->mTextColor:I

    const/4 v0, 0x5

    .line 47
    iput v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->mModType:I

    .line 61
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->linePaint:Landroid/graphics/Paint;

    .line 63
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->markPaint:Landroid/graphics/Paint;

    .line 65
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->textPaint:Landroid/text/TextPaint;

    const/4 v0, 0x0

    .line 72
    iput-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->mLeftShadow:Landroid/graphics/drawable/GradientDrawable;

    .line 77
    iput-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->mRightShadow:Landroid/graphics/drawable/GradientDrawable;

    const/4 v0, 0x6

    new-array v0, v0, [I

    .line 84
    fill-array-data v0, :array_f2

    iput-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->SHADOWS_COLORS:[I

    .line 204
    new-instance v0, Lcom/chipsea/view/ruler/RulerWheel$1;

    invoke-direct {v0, p0}, Lcom/chipsea/view/ruler/RulerWheel$1;-><init>(Lcom/chipsea/view/ruler/RulerWheel;)V

    iput-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->scrollingListener:Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;

    .line 101
    new-instance v0, Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    iget-object v1, p0, Lcom/chipsea/view/ruler/RulerWheel;->scrollingListener:Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;

    invoke-direct {v0, p1, v1}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;-><init>(Landroid/content/Context;Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;)V

    iput-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->scroller:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    .line 102
    iput-object p1, p0, Lcom/chipsea/view/ruler/RulerWheel;->context:Landroid/content/Context;

    .line 103
    invoke-direct {p0}, Lcom/chipsea/view/ruler/RulerWheel;->init()V

    .line 105
    sget-object v0, Lcom/leaone/btcontrol/view_library/R$styleable;->RulerWheel:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 109
    sget p2, Lcom/leaone/btcontrol/view_library/R$styleable;->RulerWheel_maskBg:I

    sget v0, Lcom/leaone/btcontrol/view_library/R$mipmap;->ruler_line:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    .line 111
    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0, p2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/chipsea/view/ruler/RulerWheel;->midBitmap:Landroid/graphics/Bitmap;

    .line 114
    sget p2, Lcom/leaone/btcontrol/view_library/R$styleable;->RulerWheel_scaleWidth:I

    const/4 v0, 0x4

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    .line 116
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->linePaint:Landroid/graphics/Paint;

    int-to-float p2, p2

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 119
    sget p2, Lcom/leaone/btcontrol/view_library/R$styleable;->RulerWheel_lineColorMax:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/chipsea/view/ruler/RulerWheel;->mLineColorMax:I

    .line 121
    sget p2, Lcom/leaone/btcontrol/view_library/R$styleable;->RulerWheel_lineColorMid:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/chipsea/view/ruler/RulerWheel;->mLineColorMid:I

    .line 123
    sget p2, Lcom/leaone/btcontrol/view_library/R$styleable;->RulerWheel_lineColorMin:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/chipsea/view/ruler/RulerWheel;->mLineColorMin:I

    .line 125
    sget p2, Lcom/leaone/btcontrol/view_library/R$styleable;->RulerWheel_rulerTextColor:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/chipsea/view/ruler/RulerWheel;->mTextColor:I

    .line 127
    sget p2, Lcom/leaone/btcontrol/view_library/R$styleable;->RulerWheel_rulerTextSize:I

    const/16 p3, 0x1e

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p2

    iput p2, p0, Lcom/chipsea/view/ruler/RulerWheel;->mTextSize:I

    .line 129
    sget p2, Lcom/leaone/btcontrol/view_library/R$styleable;->RulerWheel_defValue:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p2

    iput p2, p0, Lcom/chipsea/view/ruler/RulerWheel;->mCurrValue:I

    .line 130
    sget p2, Lcom/leaone/btcontrol/view_library/R$styleable;->RulerWheel_maxValue:I

    const/16 v0, 0x64

    .line 131
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p2

    iput p2, p0, Lcom/chipsea/view/ruler/RulerWheel;->mMaxValue:I

    .line 133
    sget p2, Lcom/leaone/btcontrol/view_library/R$styleable;->RulerWheel_mode:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p2

    invoke-direct {p0, p2}, Lcom/chipsea/view/ruler/RulerWheel;->obtainMode(I)I

    move-result p2

    iput p2, p0, Lcom/chipsea/view/ruler/RulerWheel;->mModType:I

    .line 136
    sget p2, Lcom/leaone/btcontrol/view_library/R$styleable;->RulerWheel_lineDivider:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    invoke-direct {p0, p2}, Lcom/chipsea/view/ruler/RulerWheel;->obtainLineDivder(I)I

    move-result p2

    iput p2, p0, Lcom/chipsea/view/ruler/RulerWheel;->mLineDivder:I

    .line 139
    sget p2, Lcom/leaone/btcontrol/view_library/R$styleable;->RulerWheel_showScaleValue:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/chipsea/view/ruler/RulerWheel;->isScaleValue:Z

    .line 141
    iget-object p2, p0, Lcom/chipsea/view/ruler/RulerWheel;->textPaint:Landroid/text/TextPaint;

    iget p3, p0, Lcom/chipsea/view/ruler/RulerWheel;->mTextSize:I

    int-to-float p3, p3

    invoke-virtual {p0, p3}, Lcom/chipsea/view/ruler/RulerWheel;->dip2px(F)I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 142
    iget-object p2, p0, Lcom/chipsea/view/ruler/RulerWheel;->textPaint:Landroid/text/TextPaint;

    iget p3, p0, Lcom/chipsea/view/ruler/RulerWheel;->mTextColor:I

    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setColor(I)V

    .line 143
    iget-object p2, p0, Lcom/chipsea/view/ruler/RulerWheel;->textPaint:Landroid/text/TextPaint;

    sget-object p3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 144
    iget-object p2, p0, Lcom/chipsea/view/ruler/RulerWheel;->textPaint:Landroid/text/TextPaint;

    const-string p3, "0"

    invoke-static {p3, p2}, Landroid/text/Layout;->getDesiredWidth(Ljava/lang/CharSequence;Landroid/text/TextPaint;)F

    move-result p2

    iput p2, p0, Lcom/chipsea/view/ruler/RulerWheel;->mTpDesiredWidth:F

    .line 145
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    nop

    :array_f2
    .array-data 4
        -0xed6401
        0x70129bff
        0x30129bff
        0x20129bff
        0x10129bff
        0x129bff    # 1.709E-39f
    .end array-data
.end method

.method static synthetic access$000(Lcom/chipsea/view/ruler/RulerWheel;)Z
    .registers 1

    .line 24
    iget-boolean p0, p0, Lcom/chipsea/view/ruler/RulerWheel;->isScrollingPerformed:Z

    return p0
.end method

.method static synthetic access$002(Lcom/chipsea/view/ruler/RulerWheel;Z)Z
    .registers 2

    .line 24
    iput-boolean p1, p0, Lcom/chipsea/view/ruler/RulerWheel;->isScrollingPerformed:Z

    return p1
.end method

.method static synthetic access$100(Lcom/chipsea/view/ruler/RulerWheel;)V
    .registers 1

    .line 24
    invoke-direct {p0}, Lcom/chipsea/view/ruler/RulerWheel;->notifyScrollingListenersAboutStart()V

    return-void
.end method

.method static synthetic access$200(Lcom/chipsea/view/ruler/RulerWheel;I)V
    .registers 2

    .line 24
    invoke-direct {p0, p1}, Lcom/chipsea/view/ruler/RulerWheel;->doScroll(I)V

    return-void
.end method

.method static synthetic access$300(Lcom/chipsea/view/ruler/RulerWheel;)Z
    .registers 1

    .line 24
    invoke-direct {p0}, Lcom/chipsea/view/ruler/RulerWheel;->thatExceed()Z

    move-result p0

    return p0
.end method

.method static synthetic access$400(Lcom/chipsea/view/ruler/RulerWheel;)V
    .registers 1

    .line 24
    invoke-direct {p0}, Lcom/chipsea/view/ruler/RulerWheel;->notifyScrollingListenersAboutEnd()V

    return-void
.end method

.method static synthetic access$500(Lcom/chipsea/view/ruler/RulerWheel;)I
    .registers 1

    .line 24
    iget p0, p0, Lcom/chipsea/view/ruler/RulerWheel;->scrollingOffset:I

    return p0
.end method

.method static synthetic access$502(Lcom/chipsea/view/ruler/RulerWheel;I)I
    .registers 2

    .line 24
    iput p1, p0, Lcom/chipsea/view/ruler/RulerWheel;->scrollingOffset:I

    return p1
.end method

.method static synthetic access$600(Lcom/chipsea/view/ruler/RulerWheel;)I
    .registers 1

    .line 24
    iget p0, p0, Lcom/chipsea/view/ruler/RulerWheel;->mLineDivder:I

    return p0
.end method

.method static synthetic access$700(Lcom/chipsea/view/ruler/RulerWheel;)Lcom/chipsea/view/ruler/WheelHorizontalScroller;
    .registers 1

    .line 24
    iget-object p0, p0, Lcom/chipsea/view/ruler/RulerWheel;->scroller:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    return-object p0
.end method

.method private doScroll(I)V
    .registers 7

    .line 322
    iget v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->scrollingOffset:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->scrollingOffset:I

    .line 323
    iget p1, p0, Lcom/chipsea/view/ruler/RulerWheel;->mLineDivder:I

    div-int/2addr v0, p1

    if-eqz v0, :cond_36

    .line 326
    iget p1, p0, Lcom/chipsea/view/ruler/RulerWheel;->mCurrValue:I

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget v2, p0, Lcom/chipsea/view/ruler/RulerWheel;->mMaxValue:I

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 327
    iget v2, p0, Lcom/chipsea/view/ruler/RulerWheel;->mCurrValue:I

    sub-int/2addr v2, v0

    iput v2, p0, Lcom/chipsea/view/ruler/RulerWheel;->mCurrValue:I

    .line 328
    iget v3, p0, Lcom/chipsea/view/ruler/RulerWheel;->scrollingOffset:I

    iget v4, p0, Lcom/chipsea/view/ruler/RulerWheel;->mLineDivder:I

    mul-int v0, v0, v4

    sub-int/2addr v3, v0

    iput v3, p0, Lcom/chipsea/view/ruler/RulerWheel;->scrollingOffset:I

    .line 329
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->onWheelListener:Lcom/chipsea/view/ruler/RulerWheel$OnWheelScrollListener;

    if-eqz v0, :cond_36

    .line 331
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v2, p0, Lcom/chipsea/view/ruler/RulerWheel;->mMaxValue:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 330
    invoke-interface {v0, p0, p1, v1}, Lcom/chipsea/view/ruler/RulerWheel$OnWheelScrollListener;->onChanged(Lcom/chipsea/view/ruler/RulerWheel;II)V

    .line 334
    :cond_36
    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->invalidate()V

    return-void
.end method

.method private drawMiddleLine(Landroid/graphics/Canvas;II)V
    .registers 6

    .line 463
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->midBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    sub-int/2addr p2, v1

    div-int/lit8 p2, p2, 0x2

    int-to-float p2, p2

    iget-object v1, p0, Lcom/chipsea/view/ruler/RulerWheel;->midBitmap:Landroid/graphics/Bitmap;

    .line 464
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    sub-int/2addr p3, v1

    div-int/lit8 p3, p3, 0x2

    int-to-float p3, p3

    iget-object v1, p0, Lcom/chipsea/view/ruler/RulerWheel;->markPaint:Landroid/graphics/Paint;

    .line 463
    invoke-virtual {p1, v0, p2, p3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawScaleLine(Landroid/graphics/Canvas;III)V
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move/from16 v8, p3

    move/from16 v1, p2

    move/from16 v9, p4

    int-to-float v10, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float v11, v10, v1

    .line 345
    iget v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->mLineDivder:I

    int-to-float v1, v1

    div-float v1, v11, v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    const/4 v12, 0x2

    add-int/lit8 v13, v1, 0x2

    .line 346
    iget v14, v0, Lcom/chipsea/view/ruler/RulerWheel;->scrollingOffset:I

    .line 347
    iget v15, v0, Lcom/chipsea/view/ruler/RulerWheel;->mCurrValue:I

    const/4 v1, 0x0

    const/4 v6, 0x0

    :goto_23
    if-ge v6, v13, :cond_1e6

    .line 352
    iget v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->mLineDivder:I

    mul-int v1, v1, v6

    int-to-float v1, v1

    add-float/2addr v1, v11

    int-to-float v5, v14

    add-float v4, v1, v5

    add-int v3, v15, v6

    const/high16 v16, 0x41200000    # 10.0f

    cmpg-float v17, v4, v10

    if-gtz v17, :cond_10e

    if-ltz v3, :cond_10e

    .line 354
    iget v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->mMaxValue:I

    if-gt v3, v1, :cond_10e

    .line 355
    iget v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->mModType:I

    rem-int v17, v3, v1

    if-nez v17, :cond_e5

    if-ne v1, v12, :cond_8c

    .line 359
    iget-object v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->linePaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/chipsea/view/ruler/RulerWheel;->mLineColorMax:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v2, v9

    .line 360
    iget v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->mLineHeighMax:I

    add-int/2addr v1, v9

    int-to-float v1, v1

    iget-object v12, v0, Lcom/chipsea/view/ruler/RulerWheel;->linePaint:Landroid/graphics/Paint;

    move/from16 v18, v1

    move/from16 p2, v10

    const/4 v10, 0x5

    move-object/from16 v1, p1

    move/from16 v17, v2

    move v2, v4

    move v10, v3

    move/from16 v3, v17

    move/from16 v17, v4

    move/from16 v19, v5

    move/from16 v5, v18

    move/from16 v18, v6

    move-object v6, v12

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 362
    iget-boolean v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->isScaleValue:Z

    if-eqz v1, :cond_114

    .line 363
    div-int/lit8 v3, v10, 0x2

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    int-to-float v2, v8

    iget v4, v0, Lcom/chipsea/view/ruler/RulerWheel;->mTpDesiredWidth:F

    sub-float v4, v2, v4

    iget-object v5, v0, Lcom/chipsea/view/ruler/RulerWheel;->textPaint:Landroid/text/TextPaint;

    move/from16 v12, v17

    invoke-virtual {v7, v1, v12, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 366
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iget-object v3, v0, Lcom/chipsea/view/ruler/RulerWheel;->textPaint:Landroid/text/TextPaint;

    invoke-virtual {v7, v1, v12, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_114

    :cond_8c
    move v12, v4

    move/from16 v19, v5

    move/from16 v18, v6

    move/from16 p2, v10

    const/4 v2, 0x5

    move v10, v3

    if-ne v1, v2, :cond_114

    .line 371
    rem-int/lit8 v3, v10, 0x5

    if-nez v3, :cond_cd

    .line 372
    iget-object v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->linePaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/chipsea/view/ruler/RulerWheel;->mLineColorMax:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v3, v9

    .line 373
    iget v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->mLineHeighMax:I

    add-int/2addr v1, v9

    int-to-float v5, v1

    iget-object v6, v0, Lcom/chipsea/view/ruler/RulerWheel;->linePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v12

    move v4, v12

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 375
    iget-boolean v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->isScaleValue:Z

    if-eqz v1, :cond_114

    int-to-float v1, v10

    div-float v1, v1, v16

    .line 376
    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    int-to-float v2, v8

    iget v3, v0, Lcom/chipsea/view/ruler/RulerWheel;->mTpDesiredWidth:F

    sub-float/2addr v2, v3

    const/high16 v10, 0x40c00000    # 6.0f

    .line 377
    invoke-virtual {v0, v10}, Lcom/chipsea/view/ruler/RulerWheel;->dip2px(F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    iget-object v3, v0, Lcom/chipsea/view/ruler/RulerWheel;->textPaint:Landroid/text/TextPaint;

    .line 376
    invoke-virtual {v7, v1, v12, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_116

    :cond_cd
    const/high16 v10, 0x40c00000    # 6.0f

    .line 385
    iget-object v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->linePaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/chipsea/view/ruler/RulerWheel;->mLineColorMid:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v3, v9

    .line 386
    iget v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->mLineHeighMid:I

    add-int/2addr v1, v9

    int-to-float v5, v1

    iget-object v6, v0, Lcom/chipsea/view/ruler/RulerWheel;->linePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v12

    move v4, v12

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_116

    :cond_e5
    move v12, v4

    move/from16 v19, v5

    move/from16 v18, v6

    move/from16 p2, v10

    const/high16 v10, 0x40c00000    # 6.0f

    .line 391
    iget-object v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->linePaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/chipsea/view/ruler/RulerWheel;->mLineColorMin:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 396
    iget v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->mLineHeighMax:I

    iget v2, v0, Lcom/chipsea/view/ruler/RulerWheel;->mLineHeighMin:I

    sub-int v3, v1, v2

    const/4 v4, 0x2

    div-int/2addr v3, v4

    add-int/2addr v3, v9

    int-to-float v3, v3

    sub-int/2addr v1, v2

    div-int/2addr v1, v4

    add-int/2addr v1, v9

    add-int/2addr v1, v2

    int-to-float v5, v1

    iget-object v6, v0, Lcom/chipsea/view/ruler/RulerWheel;->linePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v12

    move v4, v12

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_116

    :cond_10e
    move/from16 v19, v5

    move/from16 v18, v6

    move/from16 p2, v10

    :cond_114
    :goto_114
    const/high16 v10, 0x40c00000    # 6.0f

    .line 404
    :goto_116
    iget v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->mLineDivder:I

    mul-int v6, v18, v1

    int-to-float v1, v6

    sub-float v1, v11, v1

    add-float v12, v1, v19

    sub-int v6, v15, v18

    .line 406
    invoke-virtual/range {p0 .. p0}, Lcom/chipsea/view/ruler/RulerWheel;->getPaddingLeft()I

    move-result v1

    int-to-float v1, v1

    cmpl-float v1, v12, v1

    if-lez v1, :cond_1da

    if-ltz v6, :cond_1da

    iget v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->mMaxValue:I

    if-gt v6, v1, :cond_1da

    .line 408
    iget v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->mModType:I

    rem-int v2, v6, v1

    if-nez v2, :cond_1b8

    const/4 v2, 0x2

    if-ne v1, v2, :cond_168

    .line 410
    iget-object v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->linePaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/chipsea/view/ruler/RulerWheel;->mLineColorMax:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v3, v9

    .line 411
    iget v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->mLineHeighMax:I

    add-int/2addr v1, v9

    int-to-float v5, v1

    iget-object v10, v0, Lcom/chipsea/view/ruler/RulerWheel;->linePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v12

    move v4, v12

    move/from16 v17, v11

    move v11, v6

    move-object v6, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 413
    iget-boolean v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->isScaleValue:Z

    if-eqz v1, :cond_1dc

    .line 414
    div-int/lit8 v6, v11, 0x2

    int-to-float v1, v6

    .line 415
    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    int-to-float v2, v8

    iget v3, v0, Lcom/chipsea/view/ruler/RulerWheel;->mTpDesiredWidth:F

    sub-float/2addr v2, v3

    iget-object v3, v0, Lcom/chipsea/view/ruler/RulerWheel;->textPaint:Landroid/text/TextPaint;

    .line 414
    invoke-virtual {v7, v1, v12, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_1dc

    :cond_168
    move/from16 v17, v11

    const/4 v2, 0x5

    move v11, v6

    if-ne v1, v2, :cond_1dc

    .line 421
    rem-int/lit8 v6, v11, 0x5

    if-nez v6, :cond_1a2

    .line 422
    iget-object v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->linePaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/chipsea/view/ruler/RulerWheel;->mLineColorMax:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v3, v9

    .line 423
    iget v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->mLineHeighMax:I

    add-int/2addr v1, v9

    int-to-float v5, v1

    iget-object v6, v0, Lcom/chipsea/view/ruler/RulerWheel;->linePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v12

    move v4, v12

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 425
    iget-boolean v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->isScaleValue:Z

    if-eqz v1, :cond_1dc

    int-to-float v1, v11

    div-float v1, v1, v16

    .line 426
    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    int-to-float v2, v8

    iget v3, v0, Lcom/chipsea/view/ruler/RulerWheel;->mTpDesiredWidth:F

    sub-float/2addr v2, v3

    .line 427
    invoke-virtual {v0, v10}, Lcom/chipsea/view/ruler/RulerWheel;->dip2px(F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    iget-object v3, v0, Lcom/chipsea/view/ruler/RulerWheel;->textPaint:Landroid/text/TextPaint;

    .line 426
    invoke-virtual {v7, v1, v12, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_1dc

    .line 435
    :cond_1a2
    iget-object v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->linePaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/chipsea/view/ruler/RulerWheel;->mLineColorMid:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v3, v9

    .line 436
    iget v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->mLineHeighMid:I

    add-int/2addr v1, v9

    int-to-float v5, v1

    iget-object v6, v0, Lcom/chipsea/view/ruler/RulerWheel;->linePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v12

    move v4, v12

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_1dc

    :cond_1b8
    move/from16 v17, v11

    .line 441
    iget-object v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->linePaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/chipsea/view/ruler/RulerWheel;->mLineColorMin:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 445
    iget v1, v0, Lcom/chipsea/view/ruler/RulerWheel;->mLineHeighMax:I

    iget v2, v0, Lcom/chipsea/view/ruler/RulerWheel;->mLineHeighMin:I

    sub-int v3, v1, v2

    const/4 v10, 0x2

    div-int/2addr v3, v10

    add-int/2addr v3, v9

    int-to-float v3, v3

    sub-int/2addr v1, v2

    div-int/2addr v1, v10

    add-int/2addr v1, v9

    add-int/2addr v1, v2

    int-to-float v5, v1

    iget-object v6, v0, Lcom/chipsea/view/ruler/RulerWheel;->linePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v12

    move v4, v12

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_1dd

    :cond_1da
    move/from16 v17, v11

    :cond_1dc
    :goto_1dc
    const/4 v10, 0x2

    :goto_1dd
    add-int/lit8 v6, v18, 0x1

    move/from16 v10, p2

    move/from16 v11, v17

    const/4 v12, 0x2

    goto/16 :goto_23

    :cond_1e6
    return-void
.end method

.method private init()V
    .registers 4

    .line 154
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    iget-object v2, p0, Lcom/chipsea/view/ruler/RulerWheel;->SHADOWS_COLORS:[I

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    iput-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->mLeftShadow:Landroid/graphics/drawable/GradientDrawable;

    .line 156
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->RIGHT_LEFT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    iget-object v2, p0, Lcom/chipsea/view/ruler/RulerWheel;->SHADOWS_COLORS:[I

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    iput-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->mRightShadow:Landroid/graphics/drawable/GradientDrawable;

    return-void
.end method

.method private notifyScrollingListenersAboutEnd()V
    .registers 2

    .line 537
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->onWheelListener:Lcom/chipsea/view/ruler/RulerWheel$OnWheelScrollListener;

    if-eqz v0, :cond_7

    .line 538
    invoke-interface {v0, p0}, Lcom/chipsea/view/ruler/RulerWheel$OnWheelScrollListener;->onScrollingFinished(Lcom/chipsea/view/ruler/RulerWheel;)V

    :cond_7
    return-void
.end method

.method private notifyScrollingListenersAboutStart()V
    .registers 2

    .line 531
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->onWheelListener:Lcom/chipsea/view/ruler/RulerWheel$OnWheelScrollListener;

    if-eqz v0, :cond_7

    .line 532
    invoke-interface {v0, p0}, Lcom/chipsea/view/ruler/RulerWheel$OnWheelScrollListener;->onScrollingStarted(Lcom/chipsea/view/ruler/RulerWheel;)V

    :cond_7
    return-void
.end method

.method private obtainLineDivder(I)I
    .registers 3

    if-nez p1, :cond_12

    .line 192
    iget p1, p0, Lcom/chipsea/view/ruler/RulerWheel;->mModType:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_c

    const/16 p1, 0x50

    .line 193
    iput p1, p0, Lcom/chipsea/view/ruler/RulerWheel;->mLineDivder:I

    goto :goto_10

    :cond_c
    const/16 p1, 0x14

    .line 195
    iput p1, p0, Lcom/chipsea/view/ruler/RulerWheel;->mLineDivder:I

    .line 197
    :goto_10
    iget p1, p0, Lcom/chipsea/view/ruler/RulerWheel;->mLineDivder:I

    :cond_12
    return p1
.end method

.method private obtainMode(I)I
    .registers 3

    const/4 v0, 0x1

    if-ne p1, v0, :cond_5

    const/4 p1, 0x2

    return p1

    :cond_5
    const/4 p1, 0x5

    return p1
.end method

.method private thatExceed()Z
    .registers 4

    .line 253
    iget v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->mCurrValue:I

    const/4 v1, 0x0

    if-gez v0, :cond_a

    .line 254
    iget v2, p0, Lcom/chipsea/view/ruler/RulerWheel;->mLineDivder:I

    :goto_7
    mul-int v0, v0, v2

    goto :goto_13

    .line 255
    :cond_a
    iget v2, p0, Lcom/chipsea/view/ruler/RulerWheel;->mMaxValue:I

    if-le v0, v2, :cond_12

    sub-int/2addr v0, v2

    .line 256
    iget v2, p0, Lcom/chipsea/view/ruler/RulerWheel;->mLineDivder:I

    goto :goto_7

    :cond_12
    const/4 v0, 0x0

    :goto_13
    if-eqz v0, :cond_21

    .line 259
    iput v1, p0, Lcom/chipsea/view/ruler/RulerWheel;->scrollingOffset:I

    .line 260
    iget-object v1, p0, Lcom/chipsea/view/ruler/RulerWheel;->scroller:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    neg-int v0, v0

    const/16 v2, 0x64

    invoke-virtual {v1, v0, v2}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->scroll(II)V

    const/4 v0, 0x1

    return v0

    :cond_21
    return v1
.end method


# virtual methods
.method public dip2px(F)I
    .registers 3

    .line 149
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 7

    .line 162
    invoke-super {p0, p1}, Landroid/view/View;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 163
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->mLeftShadow:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x3

    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    .line 164
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->mLeftShadow:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 166
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->mRightShadow:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x3

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->getWidth()I

    move-result v2

    .line 167
    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->getHeight()I

    move-result v4

    .line 166
    invoke-virtual {v0, v1, v3, v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    .line 168
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->mRightShadow:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public getValue()I
    .registers 3

    .line 284
    iget v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->mCurrValue:I

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v1, p0, Lcom/chipsea/view/ruler/RulerWheel;->mMaxValue:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method

.method protected notifyScrollingListeners(II)V
    .registers 4

    .line 527
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->onWheelListener:Lcom/chipsea/view/ruler/RulerWheel$OnWheelScrollListener;

    invoke-interface {v0, p0, p1, p2}, Lcom/chipsea/view/ruler/RulerWheel$OnWheelScrollListener;->onChanged(Lcom/chipsea/view/ruler/RulerWheel;II)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 6

    .line 309
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 310
    iget v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->mLineHeighMin:I

    if-nez v0, :cond_8

    return-void

    .line 313
    :cond_8
    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    .line 315
    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->getPaddingTop()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    .line 316
    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->getPaddingTop()I

    move-result v2

    iget v3, p0, Lcom/chipsea/view/ruler/RulerWheel;->mLineHeighMax:I

    sub-int v3, v1, v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    .line 317
    invoke-direct {p0, p1, v0, v1, v2}, Lcom/chipsea/view/ruler/RulerWheel;->drawScaleLine(Landroid/graphics/Canvas;III)V

    return-void
.end method

.method protected onMeasure(II)V
    .registers 4

    .line 289
    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->getSuggestedMinimumWidth()I

    move-result p2

    invoke-static {p2, p1}, Lcom/chipsea/view/ruler/RulerWheel;->getDefaultSize(II)I

    move-result p1

    .line 291
    iget-object p2, p0, Lcom/chipsea/view/ruler/RulerWheel;->midBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->getPaddingTop()I

    move-result v0

    add-int/2addr p2, v0

    .line 292
    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->getPaddingBottom()I

    move-result v0

    add-int/2addr p2, v0

    const/high16 v0, 0x41a00000    # 20.0f

    invoke-virtual {p0, v0}, Lcom/chipsea/view/ruler/RulerWheel;->dip2px(F)I

    move-result v0

    add-int/2addr p2, v0

    .line 293
    invoke-virtual {p0, p1, p2}, Lcom/chipsea/view/ruler/RulerWheel;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 298
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    if-eqz p1, :cond_1c

    if-nez p2, :cond_8

    goto :goto_1c

    .line 301
    :cond_8
    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->getPaddingTop()I

    move-result p1

    sub-int/2addr p2, p1

    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->getPaddingBottom()I

    move-result p1

    sub-int/2addr p2, p1

    .line 302
    div-int/lit8 p1, p2, 0x2

    iput p1, p0, Lcom/chipsea/view/ruler/RulerWheel;->mLineHeighMax:I

    .line 303
    iput p1, p0, Lcom/chipsea/view/ruler/RulerWheel;->mLineHeighMid:I

    .line 304
    div-int/lit8 p2, p2, 0x3

    iput p2, p0, Lcom/chipsea/view/ruler/RulerWheel;->mLineHeighMin:I

    :cond_1c
    :goto_1c
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 473
    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->isEnabled()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_8

    return v1

    .line 476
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

    .line 482
    :cond_17
    iget-boolean v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->isDisallowIntercept:Z

    if-nez v0, :cond_62

    .line 483
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v2, p0, Lcom/chipsea/view/ruler/RulerWheel;->mDownFocusY:F

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 484
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget v3, p0, Lcom/chipsea/view/ruler/RulerWheel;->mDownFocusX:F

    sub-float/2addr v2, v3

    .line 483
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v0, v0, v2

    if-gez v0, :cond_62

    .line 485
    iput-boolean v1, p0, Lcom/chipsea/view/ruler/RulerWheel;->isDisallowIntercept:Z

    .line 486
    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_62

    .line 487
    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_62

    .line 493
    :cond_45
    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_53

    .line 494
    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 496
    :cond_53
    iput-boolean v1, p0, Lcom/chipsea/view/ruler/RulerWheel;->isDisallowIntercept:Z

    goto :goto_62

    .line 478
    :cond_56
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->mDownFocusX:F

    .line 479
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->mDownFocusY:F

    .line 499
    :cond_62
    :goto_62
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->scroller:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    invoke-virtual {v0, p1}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public removeScrollingListener()V
    .registers 2

    const/4 v0, 0x0

    .line 517
    iput-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel;->onWheelListener:Lcom/chipsea/view/ruler/RulerWheel$OnWheelScrollListener;

    return-void
.end method

.method public setScrollingListener(Lcom/chipsea/view/ruler/RulerWheel$OnWheelScrollListener;)V
    .registers 2

    .line 510
    iput-object p1, p0, Lcom/chipsea/view/ruler/RulerWheel;->onWheelListener:Lcom/chipsea/view/ruler/RulerWheel$OnWheelScrollListener;

    return-void
.end method

.method public setValue(II)V
    .registers 3

    if-gez p1, :cond_3

    const/4 p1, 0x0

    :cond_3
    if-gez p2, :cond_7

    const/16 p2, 0x64

    .line 273
    :cond_7
    iput p1, p0, Lcom/chipsea/view/ruler/RulerWheel;->mCurrValue:I

    .line 274
    iput p2, p0, Lcom/chipsea/view/ruler/RulerWheel;->mMaxValue:I

    .line 275
    invoke-virtual {p0}, Lcom/chipsea/view/ruler/RulerWheel;->invalidate()V

    return-void
.end method
