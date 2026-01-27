.class public Lzrc/widget/SimpleFooter;
.super Ljava/lang/Object;
.source "SimpleFooter.java"

# interfaces
.implements Lzrc/widget/Footable;


# instance fields
.field private PI:F

.field private mCircleColor:I

.field private mHeight:I

.field private mPaint:Landroid/graphics/Paint;

.field private mPice:I

.field private mTime:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 6

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x40490fdb    # (float)Math.PI

    .line 11
    iput v0, p0, Lzrc/widget/SimpleFooter;->PI:F

    const/4 v0, 0x6

    .line 12
    iput v0, p0, Lzrc/widget/SimpleFooter;->mPice:I

    const/4 v0, 0x0

    .line 14
    iput v0, p0, Lzrc/widget/SimpleFooter;->mTime:I

    .line 19
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lzrc/widget/SimpleFooter;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    .line 20
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 21
    iget-object v0, p0, Lzrc/widget/SimpleFooter;->mPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 23
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 24
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v2, 0x2

    const/high16 v3, 0x41a00000    # 20.0f

    .line 23
    invoke-static {v2, v3, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    .line 25
    iget-object v2, p0, Lzrc/widget/SimpleFooter;->mPaint:Landroid/graphics/Paint;

    int-to-float v0, v0

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 26
    iget-object v0, p0, Lzrc/widget/SimpleFooter;->mPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/4 v0, -0x1

    .line 27
    iput v0, p0, Lzrc/widget/SimpleFooter;->mCircleColor:I

    .line 29
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 30
    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    const/high16 v0, 0x41f00000    # 30.0f

    .line 29
    invoke-static {v1, v0, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lzrc/widget/SimpleFooter;->mHeight:I

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;IIII)Z
    .registers 21

    move-object v0, p0

    move-object/from16 v1, p1

    sub-int v2, p4, p2

    .line 40
    iget v3, v0, Lzrc/widget/SimpleFooter;->mHeight:I

    sub-int v4, p5, p3

    .line 42
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    add-int/lit8 v5, p2, 0x5

    add-int/lit8 v6, p3, 0x1

    add-int/lit8 v7, p4, 0x5

    const/4 v8, 0x1

    add-int/lit8 v9, p5, -0x1

    .line 43
    invoke-virtual {v1, v5, v6, v7, v9}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 44
    iget-object v5, v0, Lzrc/widget/SimpleFooter;->mPaint:Landroid/graphics/Paint;

    iget v6, v0, Lzrc/widget/SimpleFooter;->mCircleColor:I

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v5, 0x0

    .line 45
    :goto_20
    iget v6, v0, Lzrc/widget/SimpleFooter;->mPice:I

    if-ge v5, v6, :cond_63

    .line 46
    iget v7, v0, Lzrc/widget/SimpleFooter;->mTime:I

    mul-int/lit8 v7, v7, 0x5

    const/16 v9, 0x168

    .line 47
    div-int/2addr v9, v6

    mul-int v9, v9, v5

    sub-int/2addr v9, v7

    neg-int v6, v9

    int-to-float v6, v6

    iget v7, v0, Lzrc/widget/SimpleFooter;->PI:F

    mul-float v6, v6, v7

    const/high16 v7, 0x43340000    # 180.0f

    div-float/2addr v6, v7

    .line 48
    div-int/lit8 v7, v3, 0x4

    int-to-float v7, v7

    .line 49
    div-int/lit8 v9, v2, 0x2

    int-to-double v9, v9

    float-to-double v11, v7

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v13

    mul-double v13, v13, v11

    add-double/2addr v9, v13

    double-to-float v9, v9

    .line 50
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v10

    div-int/lit8 v10, v10, 0x2

    add-int v10, p3, v10

    int-to-double v13, v10

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    mul-double v11, v11, v6

    add-double/2addr v13, v11

    double-to-float v6, v13

    .line 51
    div-int/lit8 v7, v3, 0xf

    int-to-float v7, v7

    iget-object v10, v0, Lzrc/widget/SimpleFooter;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v6, v7, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_20

    .line 53
    :cond_63
    iget v2, v0, Lzrc/widget/SimpleFooter;->mTime:I

    add-int/2addr v2, v8

    iput v2, v0, Lzrc/widget/SimpleFooter;->mTime:I

    .line 54
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    return v8
.end method

.method public getHeight()I
    .registers 2

    .line 60
    iget v0, p0, Lzrc/widget/SimpleFooter;->mHeight:I

    return v0
.end method

.method public setCircleColor(I)V
    .registers 2

    .line 34
    iput p1, p0, Lzrc/widget/SimpleFooter;->mCircleColor:I

    return-void
.end method
