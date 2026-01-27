.class public Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;
.super Landroid/view/View;
.source "BodyroundTrendView.java"


# static fields
.field public static final MAX_SCALE:F = 1.05f

.field public static final MIN_SCALE:F = 0.95f

.field private static final MOVE:I = 0x1

.field private static final NONE:I = 0x0

.field private static final POINT:I = 0xa

.field private static final RADIUS:I = 0x3

.field private static final TE_SHU_POINT:I = 0x7

.field private static final ZOOM:I = 0x2

.field public static final ZOOM_MIN_DISTANCE:I = 0xa


# instance fields
.field private afterLength:D

.field private basePadding:I

.field private beforeLength:D

.field private bgColor:I

.field private bgPaint:Landroid/graphics/Paint;

.field private bigcirclePaint:Landroid/graphics/Paint;

.field private centerx:F

.field private circlePaint:Landroid/graphics/Paint;

.field private contentArea:Landroid/graphics/RectF;

.field private dataSelectCallback:Lcom/chipsea/btcontrol/newversion/intface/DataSelectCallback;

.field private datas:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/btcontrol/newversion/utils/PointUtil;",
            ">;"
        }
    .end annotation
.end field

.field private defaultValueSize:F

.field private defaultXySize:F

.field private firstX:F

.field private firstY:F

.field private havePoint:I

.field private isFrist:Z

.field private isMinimumLevel:Z

.field private isZoom:Z

.field private lastX:F

.field lastXRight:F

.field private lastY:F

.field private linePaint:Landroid/graphics/Paint;

.field private maxOffsetX:F

.field private maxRealBetween:F

.field maxScale:F

.field private maxVelocity:I

.field private maxY:Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

.field private minRealBetween:F

.field private minY:Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

.field private mode:I

.field private offsetX:F

.field public onTouchListener:Landroid/view/View$OnTouchListener;

.field orientationX:F

.field orientationY:F

.field private paints:Landroid/graphics/Paint;

.field private path:Landroid/graphics/Path;

.field private postion:I

.field private radius:I

.field private realBetween:F

.field private realHeight:F

.field private scroller:Landroid/widget/Scroller;

.field private startOffset:F

.field private textHeight:F

.field private textPaint:Landroid/graphics/Paint;

.field private textWidth:F

.field private validArea:Landroid/graphics/RectF;

.field private valuePaint:Landroid/graphics/Paint;

.field private velocityTracker:Landroid/view/VelocityTracker;

.field private xArea:Landroid/graphics/RectF;

.field private yArea:Landroid/graphics/RectF;

.field private zoomScale:D


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 136
    invoke-direct {p0, p1, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    .line 140
    invoke-direct {p0, p1, p2, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 8

    .line 144
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x4

    .line 44
    iput p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->basePadding:I

    const/high16 p2, 0x41000000    # 8.0f

    .line 49
    iput p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->defaultXySize:F

    const/high16 p2, 0x41400000    # 12.0f

    .line 50
    iput p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->defaultValueSize:F

    const/4 p2, 0x0

    .line 61
    iput p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->postion:I

    .line 62
    iput-boolean p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->isFrist:Z

    .line 65
    iput-boolean p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->isZoom:Z

    .line 66
    iput-boolean p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->isMinimumLevel:Z

    .line 182
    new-instance p3, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView$1;

    invoke-direct {p3, p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView$1;-><init>(Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;)V

    iput-object p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->onTouchListener:Landroid/view/View$OnTouchListener;

    .line 337
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3}, Landroid/graphics/Paint;-><init>()V

    iput-object p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->paints:Landroid/graphics/Paint;

    .line 338
    new-instance p3, Landroid/graphics/Path;

    invoke-direct {p3}, Landroid/graphics/Path;-><init>()V

    iput-object p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->path:Landroid/graphics/Path;

    const/4 p3, 0x0

    .line 393
    iput p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->lastXRight:F

    .line 446
    iput p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->mode:I

    const-wide/16 p2, 0x0

    .line 447
    iput-wide p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->beforeLength:D

    iput-wide p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->afterLength:D

    .line 145
    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->basePadding:I

    int-to-float p2, p2

    invoke-static {p2}, Lcom/chipsea/btcontrol/newversion/utils/Utili;->dip2px(F)I

    move-result p2

    iput p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->basePadding:I

    .line 146
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    const/high16 p3, 0x40400000    # 3.0f

    mul-float p2, p2, p3

    float-to-int p2, p2

    iput p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->radius:I

    .line 147
    new-instance p2, Landroid/widget/Scroller;

    invoke-direct {p2, p1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->scroller:Landroid/widget/Scroller;

    .line 148
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->textPaint:Landroid/graphics/Paint;

    .line 149
    iget p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->defaultXySize:F

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p3, v0}, Lcom/chipsea/btcontrol/newversion/utils/Utili;->size2sp(FLandroid/content/Context;)F

    move-result p3

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 150
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->textPaint:Landroid/graphics/Paint;

    const-string p3, "#ffffff"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 152
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->valuePaint:Landroid/graphics/Paint;

    .line 153
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->defaultValueSize:F

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/newversion/utils/Utili;->size2sp(FLandroid/content/Context;)F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 154
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->valuePaint:Landroid/graphics/Paint;

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 156
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->linePaint:Landroid/graphics/Paint;

    .line 157
    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 158
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x3e4ccccd    # 0.2f

    invoke-static {v1, v0}, Lcom/chipsea/btcontrol/newversion/utils/Utili;->size2sp(FLandroid/content/Context;)F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 160
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->circlePaint:Landroid/graphics/Paint;

    .line 161
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 162
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->circlePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 163
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->circlePaint:Landroid/graphics/Paint;

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 164
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->circlePaint:Landroid/graphics/Paint;

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    float-to-double v0, v0

    const-wide/high16 v2, 0x3ff8000000000000L    # 1.5

    mul-double v0, v0, v2

    double-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 166
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->bigcirclePaint:Landroid/graphics/Paint;

    .line 167
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 168
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->bigcirclePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 169
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->bigcirclePaint:Landroid/graphics/Paint;

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 170
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->bigcirclePaint:Landroid/graphics/Paint;

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    iget p3, p3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x40c00000    # 6.0f

    mul-float p3, p3, v0

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 172
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->bgPaint:Landroid/graphics/Paint;

    .line 173
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 174
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->bgPaint:Landroid/graphics/Paint;

    const-string p2, "#00000000"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 175
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->bgPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 176
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->bgPaint:Landroid/graphics/Paint;

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 177
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->onTouchListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;)F
    .registers 1

    .line 37
    iget p0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->maxOffsetX:F

    return p0
.end method

.method private buildPaintColor()Landroid/graphics/LinearGradient;
    .registers 10

    const/4 v0, 0x2

    new-array v6, v0, [I

    .line 387
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$color;->white:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    const/4 v1, 0x0

    aput v0, v6, v1

    .line 388
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$color;->transparent:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    const/4 v1, 0x1

    aput v0, v6, v1

    .line 389
    new-instance v0, Landroid/graphics/LinearGradient;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    iget v3, v1, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    iget v4, v1, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    iget v5, v1, Landroid/graphics/RectF;->bottom:F

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    return-object v0
.end method

.method private calYMaxMin(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/btcontrol/newversion/utils/PointUtil;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 108
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    const/4 v1, 0x1

    .line 109
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    .line 111
    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getValue()F

    move-result v1

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getValue()F

    move-result v2

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-nez v2, :cond_37

    .line 113
    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getValue()F

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    add-float/2addr v1, v2

    invoke-virtual {p1, v1}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->setValue(F)V

    .line 114
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->maxY:Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    .line 115
    invoke-virtual {v0}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getValue()F

    move-result p1

    sub-float/2addr p1, v2

    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->setValue(F)V

    .line 119
    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->minY:Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    goto :goto_4b

    .line 121
    :cond_37
    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getValue()F

    move-result v2

    add-float/2addr v2, v1

    invoke-virtual {p1, v2}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->setValue(F)V

    .line 122
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->maxY:Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    .line 123
    invoke-virtual {v0}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getValue()F

    move-result p1

    sub-float/2addr p1, v1

    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->setValue(F)V

    .line 127
    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->minY:Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    :goto_4b
    return-void
.end method

.method private calcAreas()V
    .registers 7

    .line 218
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->textPaint:Landroid/graphics/Paint;

    const-string v1, "10-21"

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->textWidth:F

    .line 219
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->textPaint:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/utils/Utili;->getTextHeight(Landroid/graphics/Paint;)F

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->textHeight:F

    .line 220
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->getPaddingLeft()I

    move-result v1

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->basePadding:I

    add-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->getPaddingTop()I

    move-result v2

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->basePadding:I

    mul-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    int-to-float v2, v2

    .line 221
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->getMeasuredWidth()I

    move-result v3

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->getPaddingRight()I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->getMeasuredHeight()I

    move-result v4

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->getPaddingBottom()I

    move-result v5

    sub-int/2addr v4, v5

    int-to-float v4, v4

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->validArea:Landroid/graphics/RectF;

    .line 222
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->validArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->validArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->textHeight:F

    sub-float/2addr v2, v3

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->basePadding:I

    mul-int/lit8 v3, v3, 0x5

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->validArea:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    iget v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->basePadding:I

    mul-int/lit8 v4, v4, 0x2

    int-to-float v4, v4

    sub-float/2addr v3, v4

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->validArea:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->xArea:Landroid/graphics/RectF;

    .line 223
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->validArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->validArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->validArea:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    iget v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->textWidth:F

    add-float/2addr v3, v4

    iget v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->basePadding:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->xArea:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->yArea:Landroid/graphics/RectF;

    .line 225
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->yArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->yArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->xArea:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->xArea:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    return-void
.end method

.method private calcDataXY()V
    .registers 6

    .line 247
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    if-eqz v0, :cond_47

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_47

    :cond_b
    const/4 v0, 0x0

    .line 248
    :goto_c
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_47

    .line 249
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    new-instance v2, Landroid/graphics/PointF;

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v3}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getPositon()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->getXCalAxle(I)F

    move-result v3

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v4}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getValue()F

    move-result v4

    invoke-virtual {p0, v4}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->getYCalAxle(F)F

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v1, v2}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->setXY(Landroid/graphics/PointF;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_47
    :goto_47
    return-void
.end method

.method private clickAction(Landroid/view/MotionEvent;)V
    .registers 8

    .line 601
    iget-boolean v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->isMinimumLevel:Z

    if-eqz v0, :cond_5

    return-void

    .line 602
    :cond_5
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->mode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_b

    return-void

    .line 603
    :cond_b
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v2

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->radius:I

    mul-int/lit8 v2, v2, 0x2

    int-to-float v1, v2

    add-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->centerx:F

    .line 605
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->centerx:F

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_5d

    .line 606
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    sub-float/2addr v1, p1

    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->realBetween:F

    div-float/2addr v1, p1

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    cmpl-double p1, v0, v2

    if-lez p1, :cond_4b

    .line 608
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    float-to-double v2, p1

    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->realBetween:F

    float-to-double v4, p1

    mul-double v4, v4, v0

    add-double/2addr v2, v4

    double-to-float p1, v2

    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    goto :goto_52

    .line 610
    :cond_4b
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->realBetween:F

    add-float/2addr p1, v0

    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    .line 612
    :goto_52
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->centerx:F

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_8e

    .line 613
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    goto :goto_8e

    .line 617
    :cond_5d
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->centerx:F

    sub-float/2addr p1, v0

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->realBetween:F

    div-float/2addr p1, v0

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    cmpl-double p1, v0, v2

    if-lez p1, :cond_7d

    .line 619
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    float-to-double v2, p1

    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->realBetween:F

    float-to-double v4, p1

    mul-double v4, v4, v0

    sub-double/2addr v2, v4

    double-to-float p1, v2

    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    goto :goto_84

    .line 621
    :cond_7d
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->realBetween:F

    sub-float/2addr p1, v0

    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    .line 624
    :goto_84
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->startOffset:F

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_8e

    .line 625
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    .line 628
    :cond_8e
    :goto_8e
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->centerx:F

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    sub-float/2addr p1, v0

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->realBetween:F

    div-float/2addr p1, v0

    float-to-int p1, p1

    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->postion:I

    .line 629
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "++postion++"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->postion:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ContentValues"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 630
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->invalidate()V

    const/4 p1, 0x0

    .line 631
    iput-boolean p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->isFrist:Z

    return-void
.end method

.method private drawData(Landroid/graphics/Canvas;)V
    .registers 7

    .line 290
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    if-eqz v0, :cond_94

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    goto/16 :goto_94

    .line 291
    :cond_c
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->bgColor:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 292
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->drawLineAndShade(Landroid/graphics/Canvas;)V

    const/4 v0, 0x0

    .line 293
    :goto_1f
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_8d

    .line 294
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v1}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getXY()Landroid/graphics/PointF;

    move-result-object v1

    iget v1, v1, Landroid/graphics/PointF;->x:F

    .line 295
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v2}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getXY()Landroid/graphics/PointF;

    move-result-object v2

    iget v2, v2, Landroid/graphics/PointF;->y:F

    if-nez v0, :cond_54

    .line 300
    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->radius:I

    int-to-float v3, v3

    add-float/2addr v1, v3

    .line 301
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    add-float/2addr v1, v3

    .line 304
    :cond_54
    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->havePoint:I

    const/16 v4, 0xa

    if-gt v3, v4, :cond_8a

    .line 305
    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->postion:I

    if-ne v0, v3, :cond_7a

    .line 307
    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->radius:I

    mul-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 308
    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->radius:I

    mul-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->bigcirclePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 309
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->dataSelectCallback:Lcom/chipsea/btcontrol/newversion/intface/DataSelectCallback;

    if-eqz v1, :cond_8a

    .line 310
    invoke-interface {v1, v0}, Lcom/chipsea/btcontrol/newversion/intface/DataSelectCallback;->getData(I)V

    goto :goto_8a

    .line 313
    :cond_7a
    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->radius:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 314
    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->radius:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->circlePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_8a
    :goto_8a
    add-int/lit8 v0, v0, 0x1

    goto :goto_1f

    .line 319
    :cond_8d
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->textPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    :cond_94
    :goto_94
    return-void
.end method

.method private drawXAxle(Landroid/graphics/Canvas;)V
    .registers 9

    const/4 v0, 0x0

    .line 397
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->lastXRight:F

    const/4 v0, 0x0

    .line 398
    :goto_4
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_b5

    .line 399
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v1}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getxText()Ljava/lang/String;

    move-result-object v1

    .line 400
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_20

    goto/16 :goto_b1

    :cond_20
    const/high16 v2, 0x40000000    # 2.0f

    const/4 v3, 0x7

    if-nez v0, :cond_46

    .line 405
    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->textPaint:Landroid/graphics/Paint;

    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-gt v5, v3, :cond_32

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    goto :goto_34

    :cond_32
    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    :goto_34
    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 406
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v3}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getXY()Landroid/graphics/PointF;

    move-result-object v3

    iget v3, v3, Landroid/graphics/PointF;->x:F

    goto :goto_8c

    .line 407
    :cond_46
    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ne v0, v4, :cond_73

    .line 408
    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->textPaint:Landroid/graphics/Paint;

    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-gt v5, v3, :cond_5d

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    goto :goto_5f

    :cond_5d
    sget-object v3, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    :goto_5f
    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 409
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v3}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getXY()Landroid/graphics/PointF;

    move-result-object v3

    iget v3, v3, Landroid/graphics/PointF;->x:F

    iget v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->textWidth:F

    goto :goto_8b

    .line 411
    :cond_73
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->textPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 412
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v3}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getXY()Landroid/graphics/PointF;

    move-result-object v3

    iget v3, v3, Landroid/graphics/PointF;->x:F

    iget v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->textWidth:F

    div-float/2addr v4, v2

    :goto_8b
    sub-float/2addr v3, v4

    .line 414
    :goto_8c
    iget v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->lastXRight:F

    cmpg-float v4, v3, v4

    if-gez v4, :cond_93

    goto :goto_b1

    .line 417
    :cond_93
    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v4}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getXY()Landroid/graphics/PointF;

    move-result-object v4

    iget v4, v4, Landroid/graphics/PointF;->x:F

    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->xArea:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v4, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 418
    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->textWidth:F

    mul-float v1, v1, v2

    add-float/2addr v3, v1

    iput v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->lastXRight:F

    :goto_b1
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_4

    :cond_b5
    return-void
.end method

.method private getDistance(Landroid/view/MotionEvent;)D
    .registers 7

    const/4 v0, 0x0

    .line 640
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    sub-float/2addr v1, v3

    float-to-double v3, v1

    .line 641
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    sub-float/2addr v0, p1

    float-to-double v0, v0

    mul-double v3, v3, v3

    mul-double v0, v0, v0

    add-double/2addr v3, v0

    .line 642
    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    return-wide v0
.end method

.method private getMiddleX(Landroid/view/MotionEvent;)D
    .registers 4

    const/4 v0, 0x0

    .line 263
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    add-float/2addr v0, p1

    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr v0, p1

    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    sub-float/2addr v0, p1

    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, p1

    float-to-double v0, v0

    return-wide v0
.end method

.method private initOrResetVelocityTracker()V
    .registers 2

    .line 646
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->velocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_b

    .line 647
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->velocityTracker:Landroid/view/VelocityTracker;

    goto :goto_e

    .line 649
    :cond_b
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->clear()V

    :goto_e
    return-void
.end method

.method private onScrollX(FF)V
    .registers 5

    .line 661
    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->mode:I

    const/4 v0, 0x2

    if-ne p2, v0, :cond_6

    return-void

    .line 662
    :cond_6
    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    add-float/2addr p2, p1

    iput p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    .line 663
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr p1, v1

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->radius:I

    mul-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    add-float/2addr p1, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p1, v1

    cmpl-float p1, p2, p1

    if-lez p1, :cond_36

    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    iget-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    sub-float/2addr p1, p2

    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->radius:I

    mul-int/lit8 p2, p2, 0x2

    int-to-float p2, p2

    add-float/2addr p1, p2

    div-float/2addr p1, v1

    goto :goto_46

    :cond_36
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->maxOffsetX:F

    cmpl-float p1, p1, p2

    if-lez p1, :cond_44

    neg-float p1, p2

    goto :goto_46

    :cond_44
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    :goto_46
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    .line 664
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "+offsetX++"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ContentValues"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 665
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->centerx:F

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    sub-float/2addr p1, v0

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->realBetween:F

    div-float/2addr p1, v0

    float-to-int p1, p1

    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->postion:I

    .line 667
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "++postion++"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->postion:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 668
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->invalidate()V

    return-void
.end method

.method private recycleVelocityTracker()V
    .registers 2

    .line 654
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_a

    .line 655
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    .line 656
    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->velocityTracker:Landroid/view/VelocityTracker;

    :cond_a
    return-void
.end method


# virtual methods
.method public calcMaxOffset()V
    .registers 4

    .line 254
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->getXCalAxle(I)F

    move-result v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->radius:I

    mul-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    add-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    const/4 v1, 0x0

    cmpg-float v2, v0, v1

    if-gez v2, :cond_27

    const/4 v0, 0x0

    .line 255
    :cond_27
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->maxOffsetX:F

    .line 256
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "maxOffsetX:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->maxOffsetX:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "maxOffsetX"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public computeScroll()V
    .registers 4

    .line 673
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_34

    .line 674
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrX()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->lastX:F

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->getCurrY()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->lastY:F

    sub-float/2addr v1, v2

    invoke-direct {p0, v0, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->onScrollX(FF)V

    .line 675
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrX()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->lastX:F

    .line 676
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrY()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->lastY:F

    .line 677
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->postInvalidate()V

    :cond_34
    return-void
.end method

.method public drawLineAndShade(Landroid/graphics/Canvas;)V
    .registers 12

    .line 341
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 343
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "++++datas.size():++"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ContentValues"

    invoke-static {v1, v0}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 344
    :goto_25
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_108

    .line 353
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->havePoint:I

    const/16 v3, 0xa

    if-le v2, v3, :cond_b0

    .line 354
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    .line 356
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getXY()Landroid/graphics/PointF;

    move-result-object v4

    iget v4, v4, Landroid/graphics/PointF;->x:F

    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v5}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getXY()Landroid/graphics/PointF;

    move-result-object v5

    iget v5, v5, Landroid/graphics/PointF;->x:F

    add-float/2addr v4, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    iget-object v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->bottom:F

    .line 357
    invoke-virtual {v2}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getXY()Landroid/graphics/PointF;

    move-result-object v8

    iget v8, v8, Landroid/graphics/PointF;->y:F

    sub-float/2addr v7, v8

    invoke-virtual {v2}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getPercent()F

    move-result v8

    mul-float v7, v7, v8

    sub-float/2addr v6, v7

    .line 358
    invoke-virtual {v2}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getXY()Landroid/graphics/PointF;

    move-result-object v2

    iget v2, v2, Landroid/graphics/PointF;->x:F

    iget-object v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v7}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getXY()Landroid/graphics/PointF;

    move-result-object v7

    iget v7, v7, Landroid/graphics/PointF;->x:F

    add-float/2addr v2, v7

    div-float/2addr v2, v5

    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v5}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getXY()Landroid/graphics/PointF;

    move-result-object v5

    iget v7, v5, Landroid/graphics/PointF;->y:F

    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    .line 359
    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v5}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getXY()Landroid/graphics/PointF;

    move-result-object v5

    iget v8, v5, Landroid/graphics/PointF;->x:F

    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v5}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getXY()Landroid/graphics/PointF;

    move-result-object v5

    iget v9, v5, Landroid/graphics/PointF;->y:F

    move v5, v6

    move v6, v2

    .line 356
    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 366
    :cond_b0
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_104

    .line 367
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v2}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getXY()Landroid/graphics/PointF;

    move-result-object v2

    iget v2, v2, Landroid/graphics/PointF;->x:F

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->radius:I

    int-to-float v3, v3

    add-float v5, v2, v3

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v2}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getXY()Landroid/graphics/PointF;

    move-result-object v2

    iget v6, v2, Landroid/graphics/PointF;->y:F

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v2}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getXY()Landroid/graphics/PointF;

    move-result-object v2

    iget v2, v2, Landroid/graphics/PointF;->x:F

    iget v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->radius:I

    int-to-float v4, v4

    add-float v7, v2, v4

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v2}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getXY()Landroid/graphics/PointF;

    move-result-object v2

    iget v8, v2, Landroid/graphics/PointF;->y:F

    iget-object v9, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->circlePaint:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_104
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_25

    .line 377
    :cond_108
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v1}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getXY()Landroid/graphics/PointF;

    move-result-object v1

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 378
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getXY()Landroid/graphics/PointF;

    move-result-object v0

    iget v0, v0, Landroid/graphics/PointF;->x:F

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 379
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->path:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    .line 380
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->paints:Landroid/graphics/Paint;

    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->buildPaintColor()Landroid/graphics/LinearGradient;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 382
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->path:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    return-void
.end method

.method public drawValueText(Landroid/graphics/Canvas;)V
    .registers 8

    const/4 v0, 0x0

    .line 323
    :goto_1
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_92

    .line 324
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    .line 325
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getValue()F

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x7

    if-nez v0, :cond_3e

    .line 327
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->valuePaint:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-gt v4, v2, :cond_38

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    goto :goto_3a

    :cond_38
    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    :goto_3a
    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    goto :goto_62

    .line 328
    :cond_3e
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ne v0, v3, :cond_5b

    .line 329
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->valuePaint:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-gt v4, v2, :cond_55

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    goto :goto_57

    :cond_55
    sget-object v2, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    :goto_57
    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    goto :goto_62

    .line 331
    :cond_5b
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->valuePaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 333
    :goto_62
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v2}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getXY()Landroid/graphics/PointF;

    move-result-object v2

    iget v2, v2, Landroid/graphics/PointF;->x:F

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v3}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getXY()Landroid/graphics/PointF;

    move-result-object v3

    iget v3, v3, Landroid/graphics/PointF;->y:F

    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/chipsea/btcontrol/newversion/utils/Utili;->size2sp(FLandroid/content/Context;)F

    move-result v4

    sub-float/2addr v3, v4

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->valuePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    :cond_92
    return-void
.end method

.method public getMaxYPoint()Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chipsea/btcontrol/newversion/utils/PointUtil;",
            ">;"
        }
    .end annotation

    .line 90
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 91
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v1}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->clone()Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    move-result-object v1

    .line 92
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v2}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->clone()Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    move-result-object v2

    const/4 v3, 0x1

    .line 93
    :goto_1f
    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_6b

    .line 94
    invoke-virtual {v1}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getValue()F

    move-result v4

    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v5}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getValue()F

    move-result v5

    cmpl-float v4, v4, v5

    if-lez v4, :cond_48

    .line 95
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v1}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->clone()Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    move-result-object v1

    goto :goto_68

    .line 98
    :cond_48
    invoke-virtual {v2}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getValue()F

    move-result v4

    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v5}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getValue()F

    move-result v5

    cmpg-float v4, v4, v5

    if-gez v4, :cond_68

    .line 99
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v2}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->clone()Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    move-result-object v2

    :cond_68
    :goto_68
    add-int/lit8 v3, v3, 0x1

    goto :goto_1f

    .line 102
    :cond_6b
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 103
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public getXCalAxle(I)F
    .registers 6

    .line 432
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x7

    if-gt v0, v1, :cond_32

    .line 433
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->radius:I

    mul-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    int-to-float v2, v2

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->maxRealBetween:F

    mul-float v2, v2, v3

    sub-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->realBetween:F

    :goto_2d
    int-to-float p1, p1

    mul-float v1, v1, p1

    add-float/2addr v0, v1

    return v0

    .line 435
    :cond_32
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->realBetween:F

    goto :goto_2d
.end method

.method public getYCalAxle(F)F
    .registers 6

    .line 424
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->yArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->textHeight:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->realHeight:F

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->maxY:Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v2}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getValue()F

    move-result v2

    sub-float/2addr v2, p1

    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->maxY:Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getValue()F

    move-result p1

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->minY:Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    invoke-virtual {v3}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;->getValue()F

    move-result v3

    sub-float/2addr p1, v3

    div-float/2addr v2, p1

    mul-float v1, v1, v2

    add-float/2addr v0, v1

    .line 425
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->xArea:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->top:F

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->radius:I

    int-to-float v1, v1

    sub-float/2addr p1, v1

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    sub-float/2addr p1, v1

    cmpl-float p1, v0, p1

    if-ltz p1, :cond_4f

    .line 426
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->xArea:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->top:F

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->radius:I

    int-to-float v0, v0

    sub-float/2addr p1, v0

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    sub-float/2addr p1, v0

    return p1

    :cond_4f
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 7

    .line 270
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 271
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    if-eqz v0, :cond_5b

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_5b

    .line 272
    :cond_e
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 273
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->xArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->xArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->xArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->xArea:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    const/high16 v4, 0x3f800000    # 1.0f

    add-float/2addr v3, v4

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 274
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 275
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->drawXAxle(Landroid/graphics/Canvas;)V

    .line 276
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 278
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 279
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 280
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 281
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->drawData(Landroid/graphics/Canvas;)V

    .line 282
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    const-string p1, "ContentValues"

    const-string v0, "+++onDraw\u6267\u884c\u5b8c\u6bd5+++"

    .line 285
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5b
    :goto_5b
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 199
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    const-string p1, "TrendView"

    const-string p2, "onSizeChanged: \u8c03\u7528"

    .line 200
    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    if-eqz p1, :cond_64

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_15

    goto :goto_64

    .line 202
    :cond_15
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->calcAreas()V

    .line 203
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->refrshBetween()V

    .line 204
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->calcDataXY()V

    .line 205
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->calcMaxOffset()V

    .line 206
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->maxOffsetX:F

    neg-float p1, p1

    iget-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    iget p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->postion:I

    sub-int/2addr p2, p3

    int-to-float p2, p2

    iget p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->realBetween:F

    mul-float p2, p2, p3

    add-float/2addr p1, p2

    sub-float/2addr p1, p3

    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    .line 208
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "++onSizeChanged++offsetX+"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "++postion++"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->postion:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ContentValues"

    invoke-static {p2, p1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 209
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->maxOffsetX:F

    neg-float p1, p1

    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->startOffset:F

    .line 210
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->invalidate()V

    :cond_64
    :goto_64
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 13

    .line 460
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-eqz v0, :cond_311

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto/16 :goto_311

    .line 464
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MotionEvent"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 465
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "offsetX---->"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 466
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_2e6

    const-string v3, "ContentValues"

    if-eq v0, v2, :cond_22f

    const/4 v4, 0x2

    if-eq v0, v4, :cond_c2

    const/4 v5, 0x3

    if-eq v0, v5, :cond_22f

    const/4 v3, 0x5

    if-eq v0, v3, :cond_a1

    const/4 v3, 0x6

    if-eq v0, v3, :cond_5a

    goto/16 :goto_2e1

    .line 562
    :cond_5a
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->mode:I

    if-ne v0, v2, :cond_9d

    .line 563
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    const/4 v3, 0x0

    .line 564
    :goto_63
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v4

    if-ge v3, v4, :cond_76

    .line 565
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v4

    if-gt v4, v0, :cond_73

    .line 566
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    :cond_73
    add-int/lit8 v3, v3, 0x1

    goto :goto_63

    .line 569
    :cond_76
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    if-ne v3, v0, :cond_89

    .line 570
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    add-int/2addr v0, v2

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    .line 572
    :cond_89
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    iput v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->lastX:F

    .line 573
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->lastY:F

    .line 575
    :cond_9d
    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->mode:I

    goto/16 :goto_2e1

    .line 482
    :cond_a1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-ne v0, v4, :cond_2e1

    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-le v0, v5, :cond_2e1

    .line 483
    iput-boolean v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->isZoom:Z

    .line 484
    iput v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->mode:I

    .line 485
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->getDistance(Landroid/view/MotionEvent;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->beforeLength:D

    const-string v0, "ACTION_POINTER_DOWN"

    const-string v1, "\u83b7\u53d6\u521d\u59cb\u4e24\u70b9\u7684\u8ddd\u79bb"

    .line 486
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_2e1

    .line 490
    :cond_c2
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->mode:I

    const/4 v1, 0x0

    if-ne v0, v4, :cond_1af

    .line 491
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->getDistance(Landroid/view/MotionEvent;)D

    move-result-wide v5

    iput-wide v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->afterLength:D

    .line 492
    iget-wide v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->beforeLength:D

    sub-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide v5

    const/high16 v0, 0x41200000    # 10.0f

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    mul-float v2, v2, v0

    float-to-double v7, v2

    cmpg-double v0, v5, v7

    if-ltz v0, :cond_2e1

    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x7

    if-gt v0, v2, :cond_f2

    goto/16 :goto_2e1

    .line 497
    :cond_f2
    iget-wide v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->afterLength:D

    iget-wide v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->beforeLength:D

    div-double v7, v5, v7

    iput-wide v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->zoomScale:D

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    cmpg-double v0, v7, v9

    if-gez v0, :cond_104

    const v0, 0x3f733333    # 0.95f

    goto :goto_107

    :cond_104
    const v0, 0x3f866666    # 1.05f

    .line 500
    :goto_107
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->realBetween:F

    iget v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->minRealBetween:F

    iget v8, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->maxScale:F

    mul-float v8, v8, v7

    cmpl-float v8, v2, v8

    if-ltz v8, :cond_11d

    const/high16 v8, 0x3f800000    # 1.0f

    cmpl-float v8, v0, v8

    if-lez v8, :cond_11d

    .line 501
    iput-wide v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->beforeLength:D

    goto/16 :goto_2e1

    :cond_11d
    mul-float v2, v2, v0

    .line 505
    iput v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->realBetween:F

    cmpg-float v5, v2, v7

    if-gtz v5, :cond_126

    goto :goto_127

    :cond_126
    move v7, v2

    .line 506
    :goto_127
    iput v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->realBetween:F

    .line 508
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->maxRealBetween:F

    cmpl-float v5, v7, v2

    if-ltz v5, :cond_130

    move v7, v2

    :cond_130
    iput v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->realBetween:F

    .line 510
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->calcMaxOffset()V

    .line 511
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->calcDataXY()V

    .line 514
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->getMiddleX(Landroid/view/MotionEvent;)D

    move-result-wide v5

    .line 515
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    float-to-double v7, v2

    float-to-double v9, v0

    mul-double v9, v9, v5

    sub-double/2addr v9, v5

    sub-double/2addr v7, v9

    double-to-float v0, v7

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    .line 518
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->maxOffsetX:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_159

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->maxOffsetX:F

    neg-float v0, v0

    goto :goto_15b

    :cond_159
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    :goto_15b
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    cmpl-float v2, v0, v1

    if-lez v2, :cond_162

    goto :goto_163

    :cond_162
    move v1, v0

    .line 519
    :goto_163
    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    .line 522
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->radius:I

    mul-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    add-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->centerx:F

    .line 523
    iget-boolean v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->isFrist:Z

    if-eqz v2, :cond_186

    .line 524
    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->realBetween:F

    div-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->havePoint:I

    goto :goto_18e

    :cond_186
    mul-float v0, v0, v1

    .line 526
    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->realBetween:F

    div-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->havePoint:I

    .line 530
    :goto_18e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "+++havePoint+++"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->havePoint:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 532
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->invalidate()V

    .line 533
    iget-wide v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->afterLength:D

    iput-wide v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->beforeLength:D

    goto/16 :goto_2e1

    :cond_1af
    if-ne v0, v2, :cond_2e1

    .line 537
    iget-boolean v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->isMinimumLevel:Z

    if-nez v0, :cond_2e1

    .line 539
    iget-boolean v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->isFrist:Z

    if-eqz v0, :cond_1bc

    .line 540
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->clickAction(Landroid/view/MotionEvent;)V

    .line 542
    :cond_1bc
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->lastX:F

    sub-float/2addr v0, v2

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->orientationX:F

    .line 543
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->lastY:F

    sub-float/2addr v0, v2

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->orientationY:F

    .line 545
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->lastX:F

    .line 546
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->lastY:F

    .line 548
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "orientationX---->"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->orientationX:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ,orientationY--->"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->orientationY:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "ACTION_MOVE"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 550
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->orientationX:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-double v2, v0

    const-wide/high16 v4, 0x3ff8000000000000L    # 1.5

    cmpg-double v0, v2, v4

    if-gez v0, :cond_20f

    const/4 v0, 0x0

    goto :goto_211

    :cond_20f
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->orientationX:F

    :goto_211
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->orientationX:F

    .line 551
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->orientationY:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-double v2, v0

    cmpg-double v0, v2, v4

    if-gez v0, :cond_21f

    goto :goto_221

    :cond_21f
    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->orientationY:F

    :goto_221
    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->orientationY:F

    .line 553
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->orientationX:F

    invoke-direct {p0, v0, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->onScrollX(FF)V

    .line 555
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    goto/16 :goto_2e1

    .line 579
    :cond_22f
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->mode:I

    if-ne v0, v2, :cond_2df

    .line 580
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->firstX:F

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v2, 0x41a00000    # 20.0f

    cmpg-float v0, v0, v2

    if-gez v0, :cond_2bf

    .line 581
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->firstY:F

    sub-float/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v2

    if-gez v0, :cond_2bf

    .line 582
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u70b9\u51fb +\u3000event.getX() -offset "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    sub-float/2addr v2, v4

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u70b9\u51fb"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 583
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "+event.getX()++"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "++offsetX+++"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "++realBetween++"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->realBetween:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "++maxOffsetX+"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->maxOffsetX:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "++startOffset++"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->startOffset:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 585
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->clickAction(Landroid/view/MotionEvent;)V

    .line 588
    :cond_2bf
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 589
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->velocityTracker:Landroid/view/VelocityTracker;

    const/16 v2, 0x3e8

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->maxVelocity:I

    int-to-float v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    .line 590
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->clear()V

    .line 591
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->lastX:F

    .line 592
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->lastY:F

    .line 594
    :cond_2df
    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->mode:I

    .line 597
    :cond_2e1
    :goto_2e1
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 468
    :cond_2e6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-ne v0, v2, :cond_310

    .line 469
    iput-boolean v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->isZoom:Z

    .line 470
    iput v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->mode:I

    .line 471
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->lastX:F

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->firstX:F

    .line 472
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->lastY:F

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->firstY:F

    .line 475
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    .line 476
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->initOrResetVelocityTracker()V

    .line 477
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 478
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    :cond_310
    return v2

    .line 461
    :cond_311
    :goto_311
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->recycleVelocityTracker()V

    return v1
.end method

.method public refrshBetween()V
    .registers 4

    .line 229
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 230
    :cond_9
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->radius:I

    mul-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    sub-float/2addr v0, v1

    const/high16 v1, 0x40c00000    # 6.0f

    div-float/2addr v0, v1

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->maxRealBetween:F

    .line 231
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->realBetween:F

    const/4 v0, 0x0

    .line 232
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->maxOffsetX:F

    .line 233
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x7

    if-le v0, v1, :cond_3a

    .line 235
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->contentArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->radius:I

    mul-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    add-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    div-float/2addr v1, v0

    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->minRealBetween:F

    .line 237
    :cond_3a
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->yArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->textHeight:F

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->realHeight:F

    .line 239
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->maxRealBetween:F

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->minRealBetween:F

    div-float/2addr v0, v1

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->maxScale:F

    return-void
.end method

.method public setData(Ljava/util/ArrayList;IZILcom/chipsea/btcontrol/newversion/intface/DataSelectCallback;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/btcontrol/newversion/utils/PointUtil;",
            ">;IZI",
            "Lcom/chipsea/btcontrol/newversion/intface/DataSelectCallback;",
            ")V"
        }
    .end annotation

    .line 71
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->datas:Ljava/util/ArrayList;

    .line 72
    iput p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->bgColor:I

    .line 73
    iput-boolean p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->isFrist:Z

    .line 74
    iput-object p5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->dataSelectCallback:Lcom/chipsea/btcontrol/newversion/intface/DataSelectCallback;

    .line 75
    iput p4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->postion:I

    .line 77
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->getMaxYPoint()Ljava/util/List;

    move-result-object p2

    .line 78
    invoke-direct {p0, p2}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->calYMaxMin(Ljava/util/List;)V

    .line 79
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->calcAreas()V

    .line 80
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->refrshBetween()V

    .line 81
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->calcDataXY()V

    .line 82
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->calcMaxOffset()V

    .line 83
    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->maxOffsetX:F

    neg-float p2, p2

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    iget p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->postion:I

    sub-int/2addr p1, p3

    int-to-float p1, p1

    iget p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->realBetween:F

    mul-float p1, p1, p3

    add-float/2addr p2, p1

    sub-float/2addr p2, p3

    iput p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    .line 84
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "++setData++offsetX+"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->offsetX:F

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "++postion++"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->postion:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ContentValues"

    invoke-static {p2, p1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->invalidate()V

    return-void
.end method
