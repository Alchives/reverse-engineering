.class public Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;
.super Landroid/view/View;
.source "WeightTrendView.java"


# instance fields
.field private b:Ljava/math/BigDecimal;

.field private bgcolor:I

.field private bitmap:Landroid/graphics/Bitmap;

.field private bitmap1:Landroid/graphics/Bitmap;

.field private c:Ljava/math/BigDecimal;

.field private haseValue:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private height:I

.field private index:I

.field private interval:I

.field private isScroll:Z

.field private linePaint:Landroid/graphics/Paint;

.field private linecolor:I

.field private mPaintShader:Landroid/graphics/Paint;

.field private mPathShader:Landroid/graphics/Path;

.field private max:I

.field private maxValue:I

.field private maxXInit:F

.field private minXInit:F

.field private mix:I

.field private mixValue:I

.field private selectIndex:I

.field private shadeColors:[I

.field private standard1:I

.field private standard2:I

.field private textColor:I

.field private tf:Landroid/graphics/Typeface;

.field private value:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private velocityTracker:Landroid/view/VelocityTracker;

.field private width:I

.field private xInit:F

.field private xOri:I

.field private xValue:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private xValueRect:Landroid/graphics/Rect;

.field private xishu:F

.field private xyPaint:Landroid/graphics/Paint;

.field private xyTextPaint:Landroid/graphics/Paint;

.field private xylinecolor:I

.field private xylinewidth:I

.field private xytextcolor:I

.field private xytextsize:I

.field private yOri:I

.field private yValue:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 121
    invoke-direct {p0, p1, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    .line 125
    invoke-direct {p0, p1, p2, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 7

    .line 129
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const v0, -0x1d1d1e

    .line 50
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xylinecolor:I

    const/4 v0, 0x1

    .line 52
    invoke-direct {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->dpToPx(I)I

    move-result v1

    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xylinewidth:I

    const v1, -0x818182

    .line 54
    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xytextcolor:I

    const/16 v1, 0xc

    .line 56
    invoke-direct {p0, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->spToPx(I)I

    move-result v1

    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xytextsize:I

    const v1, -0xfd4449

    .line 58
    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linecolor:I

    const/4 v1, -0x1

    .line 62
    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->bgcolor:I

    const v1, -0x4b4b4c

    .line 63
    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->textColor:I

    const/4 v1, 0x0

    .line 65
    iput-boolean v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->isScroll:Z

    .line 85
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xValue:Ljava/util/List;

    .line 87
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->yValue:Ljava/util/List;

    .line 89
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->value:Ljava/util/Map;

    .line 91
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->haseValue:Ljava/util/List;

    .line 93
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->selectIndex:I

    .line 107
    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->index:I

    .line 116
    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->standard1:I

    .line 117
    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->standard2:I

    .line 130
    invoke-direct {p0, p1, p2, p3}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->init(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 131
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->initPaint()V

    .line 132
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string p2, "fonts/DINCond-Medium.otf"

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->tf:Landroid/graphics/Typeface;

    return-void
.end method

.method private dpToPx(I)I
    .registers 4

    .line 482
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    int-to-float v1, p1

    mul-float v1, v1, v0

    if-ltz p1, :cond_15

    const/4 p1, 0x1

    goto :goto_16

    :cond_15
    const/4 p1, -0x1

    :goto_16
    int-to-float p1, p1

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float p1, p1, v0

    add-float/2addr v1, p1

    float-to-int p1, v1

    return p1
.end method

.method private drawBrokenLine(Landroid/graphics/Canvas;)V
    .registers 12

    .line 343
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 344
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linecolor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 346
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 347
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->mPathShader:Landroid/graphics/Path;

    .line 348
    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xInit:F

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->interval:I

    const/4 v3, 0x0

    mul-int/lit8 v2, v2, 0x0

    int-to-float v2, v2

    add-float/2addr v1, v2

    .line 351
    new-instance v2, Ljava/math/BigDecimal;

    iget v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->yOri:I

    int-to-float v4, v4

    iget v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->maxValue:I

    iget v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->mixValue:I

    sub-int/2addr v5, v6

    int-to-float v5, v5

    div-float/2addr v4, v5

    float-to-double v4, v4

    invoke-direct {v2, v4, v5}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 v4, 0x2

    const/4 v5, 0x4

    invoke-virtual {v2, v4, v5}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object v2

    invoke-virtual {v2}, Ljava/math/BigDecimal;->floatValue()F

    move-result v2

    .line 352
    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->value:Ljava/util/Map;

    iget-object v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xValue:Ljava/util/List;

    invoke-interface {v7, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iget v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->mixValue:I

    sub-int/2addr v6, v7

    int-to-float v6, v6

    mul-float v2, v2, v6

    .line 353
    iget v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->yOri:I

    int-to-float v6, v6

    sub-float/2addr v6, v2

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v2

    .line 358
    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 359
    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->mPathShader:Landroid/graphics/Path;

    invoke-virtual {v6, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 360
    :goto_65
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xValue:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v3, v1, :cond_da

    .line 361
    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xInit:F

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->interval:I

    mul-int v2, v2, v3

    int-to-float v2, v2

    add-float/2addr v1, v2

    .line 362
    new-instance v2, Ljava/math/BigDecimal;

    iget v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->yOri:I

    int-to-float v6, v6

    iget v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->maxValue:I

    iget v8, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->mixValue:I

    sub-int/2addr v7, v8

    int-to-float v7, v7

    div-float/2addr v6, v7

    float-to-double v6, v6

    invoke-direct {v2, v6, v7}, Ljava/math/BigDecimal;-><init>(D)V

    invoke-virtual {v2, v4, v5}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object v2

    invoke-virtual {v2}, Ljava/math/BigDecimal;->floatValue()F

    move-result v2

    .line 363
    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->value:Ljava/util/Map;

    iget-object v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xValue:Ljava/util/List;

    invoke-interface {v7, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iget v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->mixValue:I

    sub-int/2addr v6, v7

    int-to-float v6, v6

    mul-float v2, v2, v6

    .line 364
    iget v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->yOri:I

    int-to-float v6, v6

    sub-float/2addr v6, v2

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v2

    .line 368
    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 369
    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->mPathShader:Landroid/graphics/Path;

    invoke-virtual {v6, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 370
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xValue:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ne v3, v2, :cond_d7

    .line 371
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->mPathShader:Landroid/graphics/Path;

    iget v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->yOri:I

    int-to-float v6, v6

    invoke-virtual {v2, v1, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 372
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->mPathShader:Landroid/graphics/Path;

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xOri:I

    int-to-float v2, v2

    iget v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->yOri:I

    int-to-float v6, v6

    invoke-virtual {v1, v2, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 373
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->mPathShader:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    :cond_d7
    add-int/lit8 v3, v3, 0x1

    goto :goto_65

    .line 376
    :cond_da
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 378
    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->getHeight()I

    move-result v1

    int-to-float v6, v1

    iget-object v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->shadeColors:[I

    const/4 v8, 0x0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v2, v0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 379
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->mPaintShader:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 382
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->mPathShader:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->mPaintShader:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method private drawBrokenLineAndPoint(Landroid/graphics/Canvas;)V
    .registers 10

    .line 274
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xValue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-gtz v0, :cond_9

    return-void

    :cond_9
    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 277
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->width:I

    int-to-float v4, v0

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->height:I

    int-to-float v5, v0

    const/4 v6, 0x0

    const/16 v7, 0x1f

    move-object v1, p1

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;I)I

    move-result v0

    .line 278
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->drawBrokenLine(Landroid/graphics/Canvas;)V

    .line 279
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->drawBrokenPoint(Landroid/graphics/Canvas;)V

    .line 282
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 283
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->bgcolor:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 284
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/PorterDuffXfermode;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 285
    new-instance v1, Landroid/graphics/RectF;

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xOri:I

    int-to-float v2, v2

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->height:I

    int-to-float v3, v3

    const/4 v4, 0x0

    invoke-direct {v1, v4, v4, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 286
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 287
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 289
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method private drawBrokenPoint(Landroid/graphics/Canvas;)V
    .registers 15

    const/4 v0, 0x0

    .line 299
    :goto_1
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xValue:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_10a

    .line 300
    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xInit:F

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->interval:I

    mul-int v2, v2, v0

    int-to-float v2, v2

    add-float/2addr v1, v2

    .line 301
    new-instance v2, Ljava/math/BigDecimal;

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->yOri:I

    int-to-float v3, v3

    iget v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->maxValue:I

    iget v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->mixValue:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    div-float/2addr v3, v4

    float-to-double v3, v3

    invoke-direct {v2, v3, v4}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 v3, 0x4

    const/4 v9, 0x2

    invoke-virtual {v2, v9, v3}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object v2

    invoke-virtual {v2}, Ljava/math/BigDecimal;->floatValue()F

    move-result v2

    .line 302
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->value:Ljava/util/Map;

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xValue:Ljava/util/List;

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->mixValue:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    mul-float v2, v2, v3

    .line 303
    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->yOri:I

    int-to-float v3, v3

    sub-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v2

    .line 306
    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->standard1:I

    const v10, -0x7e2225

    const v11, -0x2f0c0e

    const/16 v12, -0x3bd8

    if-ne v0, v3, :cond_94

    .line 307
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 308
    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->yOri:I

    int-to-float v5, v3

    iget-object v8, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    move-object v3, p1

    move v4, v1

    move v6, v1

    move v7, v2

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 309
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 310
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 311
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 312
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->bitmap1:Landroid/graphics/Bitmap;

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    div-int/2addr v4, v9

    int-to-float v4, v4

    sub-float v4, v1, v4

    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    div-int/2addr v5, v9

    int-to-float v5, v5

    sub-float v5, v2, v5

    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 316
    :cond_94
    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->standard2:I

    if-ne v0, v3, :cond_d5

    .line 317
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 318
    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->yOri:I

    int-to-float v5, v3

    iget-object v8, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    move-object v3, p1

    move v4, v1

    move v6, v1

    move v7, v2

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 319
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 320
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 321
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 322
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->bitmap1:Landroid/graphics/Bitmap;

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    div-int/2addr v4, v9

    int-to-float v4, v4

    sub-float v4, v1, v4

    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    div-int/2addr v5, v9

    int-to-float v5, v5

    sub-float v5, v2, v5

    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 326
    :cond_d5
    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->index:I

    if-ne v0, v3, :cond_106

    .line 327
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 329
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 330
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 331
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 332
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    div-int/2addr v4, v9

    int-to-float v4, v4

    sub-float/2addr v1, v4

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    div-int/2addr v4, v9

    int-to-float v4, v4

    sub-float/2addr v2, v4

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1, v2, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_106
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    :cond_10a
    return-void
.end method

.method private drawXY(Landroid/graphics/Canvas;)V
    .registers 8

    .line 392
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xyPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 393
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xyTextPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->textColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 394
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xyTextPaint:Landroid/graphics/Paint;

    const/16 v1, 0xd

    invoke-direct {p0, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->dpToPx(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 395
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xyTextPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->tf:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/4 v0, 0x0

    .line 396
    :goto_22
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xValue:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_9e

    .line 397
    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xInit:F

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->interval:I

    mul-int v2, v2, v0

    int-to-float v2, v2

    add-float/2addr v1, v2

    .line 398
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xOri:I

    int-to-float v2, v2

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_9b

    .line 401
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->mix:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 402
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->max:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xa

    if-nez v0, :cond_79

    .line 405
    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xOri:I

    int-to-float v1, v1

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->yOri:I

    iget v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xylinewidth:I

    add-int/2addr v3, v5

    invoke-direct {p0, v4}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->dpToPx(I)I

    move-result v4

    add-int/2addr v3, v4

    int-to-float v3, v3

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xyTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_9b

    .line 406
    :cond_79
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xValue:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ne v0, v2, :cond_9b

    const/16 v2, 0x19

    .line 407
    invoke-direct {p0, v2}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->dpToPx(I)I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->yOri:I

    iget v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xylinewidth:I

    add-int/2addr v2, v5

    invoke-direct {p0, v4}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->dpToPx(I)I

    move-result v4

    add-int/2addr v2, v4

    int-to-float v2, v2

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xyTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_9b
    :goto_9b
    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    :cond_9e
    return-void
.end method

.method private getTextBounds(Ljava/lang/String;Landroid/graphics/Paint;)Landroid/graphics/Rect;
    .registers 6

    .line 470
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 471
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p2, p1, v2, v1, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    return-object v0
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 8

    .line 181
    sget-object v0, Lcom/leaone/btcontrol/main/R$styleable;->chartView:[I

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 182
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result p2

    const/4 p3, 0x0

    :goto_c
    if-ge p3, p2, :cond_a8

    .line 184
    invoke-virtual {p1, p3}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v0

    .line 185
    sget v2, Lcom/leaone/btcontrol/main/R$styleable;->chartView_xylinecolor:I

    if-ne v0, v2, :cond_20

    .line 186
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xylinecolor:I

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xylinecolor:I

    goto/16 :goto_a4

    .line 187
    :cond_20
    sget v2, Lcom/leaone/btcontrol/main/R$styleable;->chartView_xylinewidth:I

    if-ne v0, v2, :cond_3b

    .line 188
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xylinewidth:I

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v2

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xylinewidth:I

    goto :goto_a4

    .line 189
    :cond_3b
    sget v2, Lcom/leaone/btcontrol/main/R$styleable;->chartView_xytextcolor:I

    if-ne v0, v2, :cond_48

    .line 190
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xytextcolor:I

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xytextcolor:I

    goto :goto_a4

    .line 191
    :cond_48
    sget v2, Lcom/leaone/btcontrol/main/R$styleable;->chartView_xytextsize:I

    if-ne v0, v2, :cond_63

    .line 192
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xytextsize:I

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v2

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xytextsize:I

    goto :goto_a4

    .line 193
    :cond_63
    sget v2, Lcom/leaone/btcontrol/main/R$styleable;->chartView_linecolor:I

    if-ne v0, v2, :cond_70

    .line 194
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linecolor:I

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linecolor:I

    goto :goto_a4

    .line 195
    :cond_70
    sget v2, Lcom/leaone/btcontrol/main/R$styleable;->chartView_interval:I

    if-ne v0, v2, :cond_8b

    .line 196
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->interval:I

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v2

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->interval:I

    goto :goto_a4

    .line 197
    :cond_8b
    sget v2, Lcom/leaone/btcontrol/main/R$styleable;->chartView_bgcolor:I

    if-ne v0, v2, :cond_98

    .line 198
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->bgcolor:I

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->bgcolor:I

    goto :goto_a4

    .line 199
    :cond_98
    sget v2, Lcom/leaone/btcontrol/main/R$styleable;->chartView_isScroll:I

    if-ne v0, v2, :cond_a4

    .line 200
    iget-boolean v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->isScroll:Z

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->isScroll:Z

    :cond_a4
    :goto_a4
    add-int/lit8 p3, p3, 0x1

    goto/16 :goto_c

    .line 203
    :cond_a8
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private initPaint()V
    .registers 8

    .line 139
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xyPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    .line 140
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 141
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xyPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xylinewidth:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 142
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xyPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 143
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xyPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xylinecolor:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 145
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xyTextPaint:Landroid/graphics/Paint;

    .line 146
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 147
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xyTextPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xytextsize:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 148
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xyTextPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 149
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xyTextPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xytextcolor:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 150
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xyTextPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 152
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    .line 153
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 154
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xylinewidth:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 155
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 156
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linecolor:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 157
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->linePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 160
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->mPaintShader:Landroid/graphics/Paint;

    .line 161
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 162
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->mPaintShader:Landroid/graphics/Paint;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 v0, 0x3

    new-array v0, v0, [I

    const/16 v2, 0xc8

    const/16 v3, 0xfe

    const/16 v4, 0xcd

    const/16 v5, 0x4d

    .line 166
    invoke-static {v2, v3, v4, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    const/4 v6, 0x0

    aput v2, v0, v6

    const/16 v2, 0x64

    invoke-static {v2, v3, v4, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v0, v1

    .line 167
    invoke-static {v6, v3, v4, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    const/4 v2, 0x2

    aput v1, v0, v2

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->shadeColors:[I

    .line 169
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->weight_trend_is_icon:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->bitmap:Landroid/graphics/Bitmap;

    .line 170
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->weight_trend_is_icon_1:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->bitmap1:Landroid/graphics/Bitmap;

    return-void
.end method

.method private spToPx(I)I
    .registers 4

    .line 493
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->scaledDensity:F

    int-to-float v1, p1

    mul-float v0, v0, v1

    if-ltz p1, :cond_15

    const/4 p1, 0x1

    goto :goto_16

    :cond_15
    const/4 p1, -0x1

    :goto_16
    int-to-float p1, p1

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float p1, p1, v1

    add-float/2addr v0, p1

    float-to-int p1, v0

    return p1
.end method


# virtual methods
.method public getSelectIndex()I
    .registers 2

    .line 415
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->selectIndex:I

    return v0
.end method

.method public getValue()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 459
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->value:Ljava/util/Map;

    return-object v0
.end method

.method public getxValue()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 451
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xValue:Ljava/util/List;

    return-object v0
.end method

.method public getyValue()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 455
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->yValue:Ljava/util/List;

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 3

    .line 263
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->bgcolor:I

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 264
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->drawXY(Landroid/graphics/Canvas;)V

    .line 265
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->drawBrokenLineAndPoint(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 18

    move-object v0, p0

    if-eqz p1, :cond_169

    .line 211
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->getWidth()I

    move-result v1

    iput v1, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->width:I

    .line 212
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->getHeight()I

    move-result v1

    iput v1, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->height:I

    .line 213
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "+++height++++"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->height:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ContentValues"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    .line 214
    iput v1, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xOri:I

    const/4 v3, 0x2

    .line 216
    invoke-direct {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->dpToPx(I)I

    move-result v4

    const/4 v5, 0x3

    .line 217
    invoke-direct {p0, v5}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->dpToPx(I)I

    move-result v5

    .line 219
    iget-object v6, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xyTextPaint:Landroid/graphics/Paint;

    const-string v7, "000"

    invoke-direct {p0, v7, v6}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->getTextBounds(Ljava/lang/String;Landroid/graphics/Paint;)Landroid/graphics/Rect;

    move-result-object v6

    iput-object v6, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xValueRect:Landroid/graphics/Rect;

    .line 220
    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v6

    int-to-float v6, v6

    const/4 v8, 0x0

    .line 221
    :goto_46
    iget-object v9, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xValue:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    const-string v10, ""

    if-ge v8, v9, :cond_8e

    .line 222
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xValue:Ljava/util/List;

    invoke-interface {v11, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v10, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xyTextPaint:Landroid/graphics/Paint;

    invoke-direct {p0, v9, v10}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->getTextBounds(Ljava/lang/String;Landroid/graphics/Paint;)Landroid/graphics/Rect;

    move-result-object v9

    .line 223
    invoke-virtual {v9}, Landroid/graphics/Rect;->height()I

    move-result v10

    int-to-float v10, v10

    cmpl-float v10, v10, v6

    if-lez v10, :cond_7d

    .line 224
    invoke-virtual {v9}, Landroid/graphics/Rect;->height()I

    move-result v6

    int-to-float v6, v6

    .line 225
    :cond_7d
    invoke-virtual {v9}, Landroid/graphics/Rect;->width()I

    move-result v10

    iget-object v11, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xValueRect:Landroid/graphics/Rect;

    invoke-virtual {v11}, Landroid/graphics/Rect;->width()I

    move-result v11

    if-le v10, v11, :cond_8b

    .line 226
    iput-object v9, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xValueRect:Landroid/graphics/Rect;

    :cond_8b
    add-int/lit8 v8, v8, 0x1

    goto :goto_46

    .line 228
    :cond_8e
    iget v8, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->height:I

    sub-int/2addr v8, v4

    int-to-float v4, v8

    sub-float/2addr v4, v6

    int-to-float v5, v5

    sub-float/2addr v4, v5

    iget v5, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xylinewidth:I

    int-to-float v5, v5

    sub-float/2addr v4, v5

    invoke-direct {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->dpToPx(I)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v4, v3

    float-to-int v3, v4

    iput v3, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->yOri:I

    .line 231
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "+++yOri++"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->yOri:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 234
    :goto_bb
    iget-object v3, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xValue:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_d7

    .line 235
    iget-object v3, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->haseValue:Ljava/util/List;

    iget-object v4, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->value:Ljava/util/Map;

    iget-object v5, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xValue:Ljava/util/List;

    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_bb

    .line 238
    :cond_d7
    iget-object v2, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->haseValue:Ljava/util/List;

    invoke-static {v2}, Ljava/util/Collections;->max(Ljava/util/Collection;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->maxValue:I

    .line 239
    iget-object v2, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->haseValue:Ljava/util/List;

    invoke-static {v2}, Ljava/util/Collections;->min(Ljava/util/Collection;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->mixValue:I

    .line 243
    iget-object v2, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xyTextPaint:Landroid/graphics/Paint;

    invoke-direct {p0, v7, v2}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->getTextBounds(Ljava/lang/String;Landroid/graphics/Paint;)Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    .line 244
    :goto_fe
    iget-object v3, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->yValue:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_130

    .line 245
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->yValue:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xyTextPaint:Landroid/graphics/Paint;

    invoke-direct {p0, v3, v4}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->getTextBounds(Ljava/lang/String;Landroid/graphics/Paint;)Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    cmpl-float v4, v3, v2

    if-lez v4, :cond_12d

    move v2, v3

    :cond_12d
    add-int/lit8 v1, v1, 0x1

    goto :goto_fe

    .line 250
    :cond_130
    iget-object v1, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xValue:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_143

    .line 251
    iget v1, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->width:I

    iget-object v2, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xValue:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    div-int/2addr v1, v2

    iput v1, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->interval:I

    .line 253
    :cond_143
    iget v1, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->interval:I

    iget v2, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xOri:I

    add-int v3, v1, v2

    int-to-float v3, v3

    iput v3, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xInit:F

    .line 255
    iget v3, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->width:I

    int-to-float v4, v3

    sub-int/2addr v3, v2

    int-to-float v2, v3

    const v3, 0x3dcccccd    # 0.1f

    mul-float v2, v2, v3

    sub-float/2addr v4, v2

    iget-object v2, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xValue:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    mul-int v1, v1, v2

    int-to-float v1, v1

    sub-float/2addr v4, v1

    iput v4, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->minXInit:F

    .line 256
    iget v1, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xInit:F

    iput v1, v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->maxXInit:F

    .line 258
    :cond_169
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    return-void
.end method

.method public setSelectIndex(I)V
    .registers 2

    .line 419
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->selectIndex:I

    .line 420
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->invalidate()V

    return-void
.end method

.method public setValue(Ljava/util/Map;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 433
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->value:Ljava/util/Map;

    .line 434
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->invalidate()V

    return-void
.end method

.method public setValue(Ljava/util/Map;Ljava/util/List;Ljava/util/List;IIIII)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;IIIII)V"
        }
    .end annotation

    .line 438
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->value:Ljava/util/Map;

    .line 439
    iput-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xValue:Ljava/util/List;

    .line 440
    iput-object p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->yValue:Ljava/util/List;

    .line 441
    iput p4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->index:I

    .line 442
    iput p5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->mix:I

    .line 443
    iput p6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->max:I

    .line 444
    iput p7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->standard1:I

    .line 445
    iput p8, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->standard2:I

    .line 447
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->invalidate()V

    return-void
.end method

.method public setxValue(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 424
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->xValue:Ljava/util/List;

    return-void
.end method

.method public setyValue(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 428
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->yValue:Ljava/util/List;

    .line 429
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->invalidate()V

    return-void
.end method
