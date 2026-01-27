.class public Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;
.super Landroid/view/View;
.source "ChartView.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ChartView"


# instance fields
.field private bgcolor:I

.field private centerX:F

.field private curValue:Ljava/lang/String;

.field private curX:F

.field private dataSelectCallback:Lcom/chipsea/btcontrol/newversion/intface/DataSelectCallback;

.field private endX:F

.field private eventX:F

.field private eventY:F

.field private haseValues:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private height:I

.field private interval:I

.field private isAotoScroll1:Z

.field isFnish:Z

.field private isScroll:Z

.field private isScrolling:Z

.field private linePaint:Landroid/graphics/Paint;

.field private linecolor:I

.field private maxValue:I

.field private maxXInit:F

.field private minXInit:F

.field private mixValue:I

.field private noSelectBt:Landroid/graphics/Bitmap;

.field private satrtX:F

.field private selectBt:Landroid/graphics/Bitmap;

.field private selectIndex:I

.field private startX:F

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

    .line 107
    invoke-direct {p0, p1, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    .line 111
    invoke-direct {p0, p1, p2, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 7

    .line 115
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const v0, -0x1d1d1e

    .line 44
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xylinecolor:I

    const/4 v0, 0x1

    .line 46
    invoke-direct {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->dpToPx(I)I

    move-result v1

    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xylinewidth:I

    const v1, -0x818182

    .line 48
    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xytextcolor:I

    const/16 v1, 0xc

    .line 50
    invoke-direct {p0, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->spToPx(I)I

    move-result v1

    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xytextsize:I

    const v1, -0xfd4449

    .line 52
    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->linecolor:I

    const/16 v1, 0x32

    .line 54
    invoke-direct {p0, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->dpToPx(I)I

    move-result v1

    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->interval:I

    const/4 v1, -0x1

    .line 56
    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->bgcolor:I

    const/4 v1, 0x0

    .line 58
    iput-boolean v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->isScroll:Z

    .line 78
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xValue:Ljava/util/List;

    .line 80
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->yValue:Ljava/util/List;

    .line 82
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->value:Ljava/util/Map;

    .line 84
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->selectIndex:I

    .line 89
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->isFnish:Z

    .line 95
    iput-boolean v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->isAotoScroll1:Z

    .line 435
    iput-boolean v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->isScrolling:Z

    .line 116
    invoke-direct {p0, p1, p2, p3}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->init(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 117
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->initPaint()V

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;)F
    .registers 1

    .line 41
    iget p0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xInit:F

    return p0
.end method

.method static synthetic access$002(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;F)F
    .registers 2

    .line 41
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xInit:F

    return p1
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;)F
    .registers 1

    .line 41
    iget p0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->minXInit:F

    return p0
.end method

.method static synthetic access$200(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;)F
    .registers 1

    .line 41
    iget p0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->maxXInit:F

    return p0
.end method

.method static synthetic access$302(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;Z)Z
    .registers 2

    .line 41
    iput-boolean p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->isScrolling:Z

    return p1
.end method

.method private clickAction(Landroid/view/MotionEvent;)V
    .registers 9

    .line 516
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->eventX:F

    .line 517
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->eventY:F

    .line 518
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "+++\u70b9\u51fb\u70b9x++"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->eventX:F

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ChartView"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 519
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "+++\u70b9\u51fb\u70b9y++"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->eventY:F

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 524
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->eventX:F

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->satrtX:F

    cmpg-float v0, p1, v0

    if-ltz v0, :cond_a2

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->endX:F

    cmpl-float v0, p1, v0

    if-lez v0, :cond_4d

    goto :goto_a2

    .line 527
    :cond_4d
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->centerX:F

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    cmpg-float v3, p1, v0

    if-gez v3, :cond_79

    sub-float/2addr v0, p1

    .line 528
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->interval:I

    int-to-float p1, p1

    div-float/2addr v0, p1

    float-to-double v3, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    cmpl-double p1, v3, v1

    if-lez p1, :cond_70

    .line 530
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xInit:F

    float-to-double v0, p1

    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->interval:I

    int-to-double v5, p1

    mul-double v5, v5, v3

    add-double/2addr v0, v5

    double-to-float p1, v0

    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xInit:F

    goto :goto_9c

    .line 532
    :cond_70
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xInit:F

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->interval:I

    int-to-float v0, v0

    add-float/2addr p1, v0

    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xInit:F

    goto :goto_9c

    :cond_79
    sub-float/2addr p1, v0

    .line 535
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->interval:I

    int-to-float v0, v0

    div-float/2addr p1, v0

    float-to-double v3, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    cmpl-double p1, v3, v1

    if-lez p1, :cond_94

    .line 537
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xInit:F

    float-to-double v0, p1

    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->interval:I

    int-to-double v5, p1

    mul-double v5, v5, v3

    sub-double/2addr v0, v5

    double-to-float p1, v0

    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xInit:F

    goto :goto_9c

    .line 539
    :cond_94
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xInit:F

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->interval:I

    int-to-float v0, v0

    sub-float/2addr p1, v0

    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xInit:F

    .line 542
    :goto_9c
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->invalidate()V

    const/4 p1, 0x0

    .line 544
    iput-boolean p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->isAotoScroll1:Z

    :cond_a2
    :goto_a2
    return-void
.end method

.method private dpToPx(I)I
    .registers 4

    .line 638
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->getContext()Landroid/content/Context;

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
    .registers 16

    .line 316
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->linePaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 317
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->linePaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 318
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->linePaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->linecolor:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 320
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 321
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xInit:F

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->interval:I

    const/4 v3, 0x0

    mul-int/lit8 v2, v2, 0x0

    int-to-float v2, v2

    add-float/2addr v0, v2

    .line 323
    new-instance v2, Ljava/math/BigDecimal;

    iget v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->yOri:I

    int-to-float v4, v4

    iget v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->maxValue:I

    iget v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->mixValue:I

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

    .line 324
    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->value:Ljava/util/Map;

    iget-object v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xValue:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v8

    sub-int/2addr v8, v1

    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iget v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->mixValue:I

    sub-int/2addr v6, v7

    int-to-float v6, v6

    mul-float v2, v2, v6

    .line 325
    iget v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->yOri:I

    int-to-float v6, v6

    sub-float/2addr v6, v2

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v6, 0x41700000    # 15.0f

    cmpg-float v6, v2, v6

    if-gez v6, :cond_68

    goto :goto_6d

    .line 328
    :cond_68
    iget v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->yOri:I

    int-to-float v6, v6

    cmpl-float v2, v2, v6

    .line 331
    :goto_6d
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->satrtX:F

    .line 334
    :goto_6f
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xValue:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v3, v2, :cond_10e

    .line 354
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xValue:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v1

    if-eq v3, v2, :cond_10a

    .line 355
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xInit:F

    iget v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->interval:I

    mul-int v7, v6, v3

    int-to-float v7, v7

    add-float v9, v2, v7

    add-int/lit8 v7, v3, 0x1

    mul-int v6, v6, v7

    int-to-float v6, v6

    add-float v11, v2, v6

    .line 357
    new-instance v2, Ljava/math/BigDecimal;

    iget v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->yOri:I

    int-to-float v6, v6

    iget v8, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->maxValue:I

    iget v10, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->mixValue:I

    sub-int/2addr v8, v10

    int-to-float v8, v8

    div-float/2addr v6, v8

    float-to-double v12, v6

    invoke-direct {v2, v12, v13}, Ljava/math/BigDecimal;-><init>(D)V

    invoke-virtual {v2, v4, v5}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object v2

    invoke-virtual {v2}, Ljava/math/BigDecimal;->floatValue()F

    move-result v2

    .line 358
    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->value:Ljava/util/Map;

    iget-object v8, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xValue:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v10

    sub-int/2addr v10, v1

    sub-int/2addr v10, v3

    invoke-interface {v8, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iget v8, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->mixValue:I

    sub-int/2addr v6, v8

    int-to-float v6, v6

    mul-float v6, v6, v2

    .line 359
    iget v8, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->yOri:I

    int-to-float v8, v8

    sub-float/2addr v8, v6

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v10

    .line 360
    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->value:Ljava/util/Map;

    iget-object v8, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xValue:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v12

    sub-int/2addr v12, v1

    sub-int/2addr v12, v7

    invoke-interface {v8, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iget v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->mixValue:I

    sub-int/2addr v6, v7

    int-to-float v6, v6

    mul-float v2, v2, v6

    .line 361
    iget v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->yOri:I

    int-to-float v6, v6

    sub-float/2addr v6, v2

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v12

    .line 364
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->curValue:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v3, v2, :cond_102

    .line 365
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->curX:F

    .line 368
    :cond_102
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->endX:F

    .line 369
    iget-object v13, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->linePaint:Landroid/graphics/Paint;

    move-object v8, p1

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_10a
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_6f

    :cond_10e
    return-void
.end method

.method private drawBrokenLineAndPoint(Landroid/graphics/Canvas;)V
    .registers 10

    .line 263
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xValue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-gtz v0, :cond_9

    return-void

    :cond_9
    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 266
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->width:I

    int-to-float v4, v0

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->height:I

    int-to-float v5, v0

    const/4 v6, 0x0

    const/16 v7, 0x1f

    move-object v1, p1

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;I)I

    move-result v0

    .line 267
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->drawBrokenLine(Landroid/graphics/Canvas;)V

    .line 268
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->drawBrokenPoint(Landroid/graphics/Canvas;)V

    .line 271
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->linePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 272
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->linePaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->bgcolor:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 273
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->linePaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/PorterDuffXfermode;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 274
    new-instance v1, Landroid/graphics/RectF;

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xOri:I

    int-to-float v2, v2

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->height:I

    int-to-float v3, v3

    const/4 v4, 0x0

    invoke-direct {v1, v4, v4, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 275
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 276
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->linePaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 278
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method private drawBrokenPoint(Landroid/graphics/Canvas;)V
    .registers 10

    const/4 v0, 0x0

    .line 288
    :goto_1
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xValue:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_af

    .line 289
    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xInit:F

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->interval:I

    mul-int v2, v2, v0

    int-to-float v2, v2

    add-float/2addr v1, v2

    .line 291
    new-instance v2, Ljava/math/BigDecimal;

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->yOri:I

    int-to-float v3, v3

    iget v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->maxValue:I

    iget v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->mixValue:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    div-float/2addr v3, v4

    float-to-double v3, v3

    invoke-direct {v2, v3, v4}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 v3, 0x4

    const/4 v4, 0x2

    invoke-virtual {v2, v4, v3}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object v2

    invoke-virtual {v2}, Ljava/math/BigDecimal;->floatValue()F

    move-result v2

    .line 292
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->value:Ljava/util/Map;

    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xValue:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    sub-int/2addr v6, v0

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->mixValue:I

    sub-int/2addr v3, v5

    int-to-float v3, v3

    mul-float v2, v2, v3

    .line 293
    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->yOri:I

    int-to-float v3, v3

    sub-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x41700000    # 15.0f

    cmpg-float v3, v2, v3

    if-gez v3, :cond_5b

    const/high16 v2, 0x41a00000    # 20.0f

    goto :goto_65

    .line 296
    :cond_5b
    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->yOri:I

    int-to-float v5, v3

    cmpl-float v5, v2, v5

    if-nez v5, :cond_65

    add-int/lit8 v3, v3, -0x14

    int-to-float v2, v3

    .line 299
    :cond_65
    :goto_65
    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->centerX:F

    iget v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->interval:I

    div-int/lit8 v6, v5, 0x2

    int-to-float v6, v6

    sub-float v6, v3, v6

    cmpl-float v6, v1, v6

    if-lez v6, :cond_98

    div-int/lit8 v5, v5, 0x2

    int-to-float v5, v5

    add-float/2addr v3, v5

    cmpg-float v3, v1, v3

    if-gez v3, :cond_98

    .line 301
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->selectBt:Landroid/graphics/Bitmap;

    const/16 v5, 0xe

    invoke-direct {p0, v5}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->dpToPx(I)I

    move-result v6

    int-to-float v6, v6

    sub-float v6, v1, v6

    invoke-direct {p0, v5}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->dpToPx(I)I

    move-result v5

    int-to-float v5, v5

    sub-float v5, v2, v5

    iget-object v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v6, v5, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 302
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->dataSelectCallback:Lcom/chipsea/btcontrol/newversion/intface/DataSelectCallback;

    if-eqz v3, :cond_98

    .line 303
    invoke-interface {v3, v0}, Lcom/chipsea/btcontrol/newversion/intface/DataSelectCallback;->getData(I)V

    .line 306
    :cond_98
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->noSelectBt:Landroid/graphics/Bitmap;

    invoke-direct {p0, v4}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->dpToPx(I)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v1, v5

    invoke-direct {p0, v4}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->dpToPx(I)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v2, v4

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1, v2, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    :cond_af
    return-void
.end method

.method private getTextBounds(Ljava/lang/String;Landroid/graphics/Paint;)Landroid/graphics/Rect;
    .registers 6

    .line 626
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 627
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p2, p1, v2, v1, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    return-object v0
.end method

.method private getVelocity()F
    .registers 3

    .line 503
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_10

    const/16 v1, 0x3e8

    .line 504
    invoke-virtual {v0, v1}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 505
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v0

    return v0

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 8

    .line 158
    sget-object v0, Lcom/leaone/btcontrol/main/R$styleable;->chartView:[I

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 159
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result p2

    const/4 p3, 0x0

    :goto_c
    if-ge p3, p2, :cond_a8

    .line 161
    invoke-virtual {p1, p3}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v0

    .line 162
    sget v2, Lcom/leaone/btcontrol/main/R$styleable;->chartView_xylinecolor:I

    if-ne v0, v2, :cond_20

    .line 163
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xylinecolor:I

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xylinecolor:I

    goto/16 :goto_a4

    .line 164
    :cond_20
    sget v2, Lcom/leaone/btcontrol/main/R$styleable;->chartView_xylinewidth:I

    if-ne v0, v2, :cond_3b

    .line 165
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xylinewidth:I

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v2

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xylinewidth:I

    goto :goto_a4

    .line 166
    :cond_3b
    sget v2, Lcom/leaone/btcontrol/main/R$styleable;->chartView_xytextcolor:I

    if-ne v0, v2, :cond_48

    .line 167
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xytextcolor:I

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xytextcolor:I

    goto :goto_a4

    .line 168
    :cond_48
    sget v2, Lcom/leaone/btcontrol/main/R$styleable;->chartView_xytextsize:I

    if-ne v0, v2, :cond_63

    .line 169
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xytextsize:I

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v2

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xytextsize:I

    goto :goto_a4

    .line 170
    :cond_63
    sget v2, Lcom/leaone/btcontrol/main/R$styleable;->chartView_linecolor:I

    if-ne v0, v2, :cond_70

    .line 171
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->linecolor:I

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->linecolor:I

    goto :goto_a4

    .line 172
    :cond_70
    sget v2, Lcom/leaone/btcontrol/main/R$styleable;->chartView_interval:I

    if-ne v0, v2, :cond_8b

    .line 173
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->interval:I

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v2

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->interval:I

    goto :goto_a4

    .line 174
    :cond_8b
    sget v2, Lcom/leaone/btcontrol/main/R$styleable;->chartView_bgcolor:I

    if-ne v0, v2, :cond_98

    .line 175
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->bgcolor:I

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->bgcolor:I

    goto :goto_a4

    .line 176
    :cond_98
    sget v2, Lcom/leaone/btcontrol/main/R$styleable;->chartView_isScroll:I

    if-ne v0, v2, :cond_a4

    .line 177
    iget-boolean v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->isScroll:Z

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->isScroll:Z

    :cond_a4
    :goto_a4
    add-int/lit8 p3, p3, 0x1

    goto/16 :goto_c

    .line 180
    :cond_a8
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private initPaint()V
    .registers 4

    .line 124
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xyPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    .line 125
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 126
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xyPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xylinewidth:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 127
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xyPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 128
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xyPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xylinecolor:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 130
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xyTextPaint:Landroid/graphics/Paint;

    .line 131
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 132
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xyTextPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xytextsize:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 133
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xyTextPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 134
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xyTextPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xytextcolor:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 135
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xyTextPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 137
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->linePaint:Landroid/graphics/Paint;

    .line 138
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 139
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->linePaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xylinewidth:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 140
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->linePaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 141
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->linePaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->linecolor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 142
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->linePaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 144
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->weight_no_select:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->noSelectBt:Landroid/graphics/Bitmap;

    .line 145
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->weight_select:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->selectBt:Landroid/graphics/Bitmap;

    return-void
.end method

.method private obtainVelocityTracker(Landroid/view/MotionEvent;)V
    .registers 3

    .line 556
    iget-boolean v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->isScroll:Z

    if-nez v0, :cond_5

    return-void

    .line 558
    :cond_5
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->velocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_f

    .line 559
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->velocityTracker:Landroid/view/VelocityTracker;

    .line 561
    :cond_f
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    return-void
.end method

.method private recycleVelocityTracker()V
    .registers 2

    .line 568
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_a

    .line 569
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    .line 570
    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->velocityTracker:Landroid/view/VelocityTracker;

    :cond_a
    return-void
.end method

.method private scrollAfterActionUp()V
    .registers 6

    .line 441
    iget-boolean v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->isScroll:Z

    if-nez v0, :cond_5

    return-void

    .line 443
    :cond_5
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->getVelocity()F

    move-result v0

    .line 444
    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->maxXInit:F

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->minXInit:F

    sub-float/2addr v1, v2

    .line 445
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x461c4000    # 10000.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_25

    .line 446
    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->maxXInit:F

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->minXInit:F

    sub-float/2addr v1, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v2

    mul-float v1, v1, v2

    div-float/2addr v1, v3

    :cond_25
    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v3, 0x0

    const/4 v4, 0x0

    aput v4, v2, v3

    const/4 v3, 0x1

    aput v1, v2, v3

    .line 447
    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    .line 448
    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->maxXInit:F

    iget v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->minXInit:F

    sub-float/2addr v3, v4

    div-float/2addr v1, v3

    const/high16 v3, 0x447a0000    # 1000.0f

    mul-float v1, v1, v3

    float-to-long v3, v1

    invoke-virtual {v2, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 449
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v2, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 450
    new-instance v1, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$1;

    invoke-direct {v1, p0, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$1;-><init>(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;F)V

    invoke-virtual {v2, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 472
    new-instance v0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$2;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$2;-><init>(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;)V

    invoke-virtual {v2, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 493
    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private spToPx(I)I
    .registers 4

    .line 649
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->getContext()Landroid/content/Context;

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

    .line 575
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->selectIndex:I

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

    .line 615
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->value:Ljava/util/Map;

    return-object v0
.end method

.method public getZeroValue(F)D
    .registers 5

    .line 660
    new-instance v0, Ljava/math/BigDecimal;

    float-to-double v1, p1

    invoke-direct {v0, v1, v2}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 p1, 0x0

    const/4 v1, 0x4

    .line 661
    invoke-virtual {v0, p1, v1}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object p1

    invoke-virtual {p1}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide v0

    return-wide v0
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

    .line 607
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xValue:Ljava/util/List;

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

    .line 611
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->yValue:Ljava/util/List;

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 3

    .line 246
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->bgcolor:I

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 247
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->drawBrokenLineAndPoint(Landroid/graphics/Canvas;)V

    .line 249
    iget-boolean p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->isFnish:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_16

    .line 250
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->curX:F

    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xInit:F

    .line 251
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->isFnish:Z

    .line 252
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->invalidate()V

    .line 254
    :cond_16
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->isAotoScroll1:Z

    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 15

    if-eqz p1, :cond_144

    const-string v0, "ChartView"

    const-string v1, "+++onLayout++"

    .line 187
    invoke-static {v0, v1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 189
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->getWidth()I

    move-result v1

    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->width:I

    .line 190
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->getHeight()I

    move-result v1

    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->height:I

    .line 193
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xyTextPaint:Landroid/graphics/Paint;

    const-string v2, "000"

    invoke-direct {p0, v2, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->getTextBounds(Ljava/lang/String;Landroid/graphics/Paint;)Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 194
    :goto_24
    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->yValue:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    const-string v6, ""

    if-ge v4, v5, :cond_58

    .line 195
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->yValue:Ljava/util/List;

    invoke-interface {v7, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xyTextPaint:Landroid/graphics/Paint;

    invoke-direct {p0, v5, v6}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->getTextBounds(Ljava/lang/String;Landroid/graphics/Paint;)Landroid/graphics/Rect;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result v5

    int-to-float v5, v5

    cmpl-float v6, v5, v1

    if-lez v6, :cond_55

    move v1, v5

    :cond_55
    add-int/lit8 v4, v4, 0x1

    goto :goto_24

    :cond_58
    const/4 v1, 0x2

    .line 199
    invoke-direct {p0, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->dpToPx(I)I

    const/4 v4, 0x3

    .line 200
    invoke-direct {p0, v4}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->dpToPx(I)I

    .line 201
    iput v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xOri:I

    .line 203
    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xyTextPaint:Landroid/graphics/Paint;

    invoke-direct {p0, v2, v4}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->getTextBounds(Ljava/lang/String;Landroid/graphics/Paint;)Landroid/graphics/Rect;

    move-result-object v2

    iput-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xValueRect:Landroid/graphics/Rect;

    .line 204
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    const/4 v4, 0x0

    .line 205
    :goto_70
    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xValue:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_b6

    .line 206
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xValue:Ljava/util/List;

    invoke-interface {v7, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xyTextPaint:Landroid/graphics/Paint;

    invoke-direct {p0, v5, v7}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->getTextBounds(Ljava/lang/String;Landroid/graphics/Paint;)Landroid/graphics/Rect;

    move-result-object v5

    .line 207
    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result v7

    int-to-float v7, v7

    cmpl-float v7, v7, v2

    if-lez v7, :cond_a5

    .line 208
    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    .line 209
    :cond_a5
    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result v7

    iget-object v8, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xValueRect:Landroid/graphics/Rect;

    invoke-virtual {v8}, Landroid/graphics/Rect;->width()I

    move-result v8

    if-le v7, v8, :cond_b3

    .line 210
    iput-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xValueRect:Landroid/graphics/Rect;

    :cond_b3
    add-int/lit8 v4, v4, 0x1

    goto :goto_70

    .line 212
    :cond_b6
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->height:I

    iput v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->yOri:I

    .line 214
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "+++yOri+++"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->yOri:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->width:I

    int-to-float v2, v0

    iget v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xOri:I

    sub-int/2addr v0, v4

    int-to-float v0, v0

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v0, v0, v4

    sub-float/2addr v2, v0

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->interval:I

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xValue:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    mul-int v0, v0, v4

    int-to-float v0, v0

    sub-float/2addr v2, v0

    iput v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->minXInit:F

    .line 217
    iget-boolean v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->isFnish:Z

    if-eqz v0, :cond_f5

    .line 218
    iput v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xInit:F

    goto :goto_fd

    .line 220
    :cond_f5
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->interval:I

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xOri:I

    add-int/2addr v0, v2

    int-to-float v0, v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xInit:F

    .line 223
    :goto_fd
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->width:I

    div-int/2addr v0, v1

    int-to-float v0, v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->maxXInit:F

    .line 224
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->centerX:F

    .line 228
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->haseValues:Ljava/util/List;

    .line 230
    :goto_10c
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xValue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v3, v0, :cond_128

    .line 232
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->haseValues:Ljava/util/List;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->value:Ljava/util/Map;

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xValue:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_10c

    .line 236
    :cond_128
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->haseValues:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->max(Ljava/util/Collection;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->maxValue:I

    .line 237
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->haseValues:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->min(Ljava/util/Collection;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->mixValue:I

    .line 241
    :cond_144
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 8

    .line 383
    iget-boolean v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->isScrolling:Z

    if-eqz v0, :cond_9

    .line 384
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 385
    :cond_9
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 386
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->obtainVelocityTracker(Landroid/view/MotionEvent;)V

    .line 387
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const-string v2, "ChartView"

    if-eqz v0, :cond_a3

    const/4 v3, 0x0

    if-eq v0, v1, :cond_89

    const/4 v4, 0x2

    if-eq v0, v4, :cond_38

    const/4 p1, 0x3

    if-eq v0, p1, :cond_27

    goto/16 :goto_ae

    :cond_27
    const-string p1, "+++ACTION_CANCEL++"

    .line 426
    invoke-static {v2, p1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 427
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 428
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->recycleVelocityTracker()V

    goto/16 :goto_ae

    :cond_38
    const-string v0, "+++ACTION_MOVE++"

    .line 393
    invoke-static {v2, v0}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 394
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->interval:I

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xValue:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    mul-int v0, v0, v4

    iget v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->width:I

    iget v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xOri:I

    sub-int/2addr v4, v5

    if-le v0, v4, :cond_81

    const-string v0, "+++\u5f53\u524d\u7684\u5bbd\u5ea6\u4e0d\u8db3\u4ee5\u5448\u73b0\u5168\u90e8\u6570\u636e+++"

    .line 395
    invoke-static {v2, v0}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 396
    iput-boolean v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->isAotoScroll1:Z

    .line 397
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->startX:F

    sub-float/2addr v0, v2

    .line 398
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->startX:F

    .line 400
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xInit:F

    add-float v2, p1, v0

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->minXInit:F

    cmpg-float v2, v2, v3

    if-gez v2, :cond_6f

    .line 401
    iput v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xInit:F

    goto :goto_7d

    :cond_6f
    add-float v2, p1, v0

    .line 402
    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->maxXInit:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_7a

    .line 403
    iput v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xInit:F

    goto :goto_7d

    :cond_7a
    add-float/2addr p1, v0

    .line 405
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xInit:F

    .line 407
    :goto_7d
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->invalidate()V

    goto :goto_ae

    :cond_81
    const-string p1, "+++\u5f53\u524d\u7684\u5bbd\u5ea6\u8db3\u4ee5\u5448\u73b0\u5168\u90e8\u6570\u636e+++"

    .line 412
    invoke-static {v2, p1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 413
    iput-boolean v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->isAotoScroll1:Z

    goto :goto_ae

    :cond_89
    const-string v0, "+++ACTION_UP++"

    .line 417
    invoke-static {v2, v0}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 418
    iget-boolean v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->isAotoScroll1:Z

    if-nez v0, :cond_95

    .line 419
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->clickAction(Landroid/view/MotionEvent;)V

    .line 421
    :cond_95
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->scrollAfterActionUp()V

    .line 422
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 423
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->recycleVelocityTracker()V

    goto :goto_ae

    :cond_a3
    const-string v0, "+++ACTION_DOWN++"

    .line 389
    invoke-static {v2, v0}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 390
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->startX:F

    :goto_ae
    return v1
.end method

.method public setSelectIndex(I)V
    .registers 2

    .line 579
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->selectIndex:I

    .line 580
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->invalidate()V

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

    .line 593
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->value:Ljava/util/Map;

    .line 594
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->invalidate()V

    return-void
.end method

.method public setValue(Ljava/util/Map;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Lcom/chipsea/btcontrol/newversion/intface/DataSelectCallback;)V
    .registers 6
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
            ">;",
            "Ljava/lang/String;",
            "Lcom/chipsea/btcontrol/newversion/intface/DataSelectCallback;",
            ")V"
        }
    .end annotation

    .line 598
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->value:Ljava/util/Map;

    .line 599
    iput-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xValue:Ljava/util/List;

    .line 600
    iput-object p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->yValue:Ljava/util/List;

    .line 601
    iput-object p4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->curValue:Ljava/lang/String;

    .line 602
    iput-object p5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->dataSelectCallback:Lcom/chipsea/btcontrol/newversion/intface/DataSelectCallback;

    .line 603
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->invalidate()V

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

    .line 584
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->xValue:Ljava/util/List;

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

    .line 588
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->yValue:Ljava/util/List;

    .line 589
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->invalidate()V

    return-void
.end method
