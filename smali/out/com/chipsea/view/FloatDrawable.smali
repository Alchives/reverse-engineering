.class Lcom/chipsea/view/FloatDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "CropImageView.java"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mLinePaint:Landroid/graphics/Paint;

.field private mLinePaint2:Landroid/graphics/Paint;

.field private offset:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 7

    .line 387
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    const/16 v0, 0x32

    .line 369
    iput v0, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    .line 370
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/chipsea/view/FloatDrawable;->mLinePaint:Landroid/graphics/Paint;

    .line 371
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/chipsea/view/FloatDrawable;->mLinePaint2:Landroid/graphics/Paint;

    .line 373
    iget-object v1, p0, Lcom/chipsea/view/FloatDrawable;->mLinePaint:Landroid/graphics/Paint;

    const/16 v2, 0xc8

    invoke-virtual {v1, v2, v0, v0, v0}, Landroid/graphics/Paint;->setARGB(IIII)V

    .line 374
    iget-object v1, p0, Lcom/chipsea/view/FloatDrawable;->mLinePaint:Landroid/graphics/Paint;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 375
    iget-object v1, p0, Lcom/chipsea/view/FloatDrawable;->mLinePaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 376
    iget-object v1, p0, Lcom/chipsea/view/FloatDrawable;->mLinePaint:Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 377
    iget-object v1, p0, Lcom/chipsea/view/FloatDrawable;->mLinePaint:Landroid/graphics/Paint;

    const/4 v4, -0x1

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 379
    iget-object v1, p0, Lcom/chipsea/view/FloatDrawable;->mLinePaint2:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v0, v0, v0}, Landroid/graphics/Paint;->setARGB(IIII)V

    .line 380
    iget-object v0, p0, Lcom/chipsea/view/FloatDrawable;->mLinePaint2:Landroid/graphics/Paint;

    const/high16 v1, 0x40e00000    # 7.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 381
    iget-object v0, p0, Lcom/chipsea/view/FloatDrawable;->mLinePaint2:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 382
    iget-object v0, p0, Lcom/chipsea/view/FloatDrawable;->mLinePaint2:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 383
    iget-object v0, p0, Lcom/chipsea/view/FloatDrawable;->mLinePaint2:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 388
    iput-object p1, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public dipTopx(Landroid/content/Context;F)I
    .registers 3

    .line 474
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    mul-float p2, p2, p1

    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr p2, p1

    float-to-int p1, p2

    return p1
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 15

    .line 403
    invoke-virtual {p0}, Lcom/chipsea/view/FloatDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->left:I

    .line 404
    invoke-virtual {p0}, Lcom/chipsea/view/FloatDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->top:I

    .line 405
    invoke-virtual {p0}, Lcom/chipsea/view/FloatDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->right:I

    .line 406
    invoke-virtual {p0}, Lcom/chipsea/view/FloatDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    .line 408
    new-instance v4, Landroid/graphics/Rect;

    iget-object v5, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v6, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v6, v6

    invoke-virtual {p0, v5, v6}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v5, v0

    iget-object v6, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v7, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v7, v7

    .line 409
    invoke-virtual {p0, v6, v7}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v6, v1

    iget-object v7, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v8, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v8, v8

    .line 410
    invoke-virtual {p0, v7, v8}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v7

    div-int/lit8 v7, v7, 0x2

    sub-int v7, v2, v7

    iget-object v8, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v9, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v9, v9

    .line 411
    invoke-virtual {p0, v8, v9}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v8

    div-int/lit8 v8, v8, 0x2

    sub-int v8, v3, v8

    invoke-direct {v4, v5, v6, v7, v8}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 413
    iget-object v5, p0, Lcom/chipsea/view/FloatDrawable;->mLinePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 415
    iget-object v4, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v5, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v5, v5

    invoke-virtual {p0, v4, v5}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v0

    int-to-float v4, v4

    const/high16 v5, 0x40600000    # 3.5f

    sub-float v7, v4, v5

    iget-object v4, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v6, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v6, v6

    .line 416
    invoke-virtual {p0, v4, v6}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v1

    int-to-float v8, v4

    iget-object v4, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v6, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v6, v6

    .line 417
    invoke-virtual {p0, v4, v6}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v4

    add-int/2addr v4, v0

    int-to-float v4, v4

    const/high16 v12, 0x41000000    # 8.0f

    sub-float v9, v4, v12

    iget-object v4, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v6, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v6, v6

    .line 418
    invoke-virtual {p0, v4, v6}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v1

    int-to-float v10, v4

    iget-object v11, p0, Lcom/chipsea/view/FloatDrawable;->mLinePaint2:Landroid/graphics/Paint;

    move-object v6, p1

    .line 415
    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 419
    iget-object v4, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v6, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v6, v6

    invoke-virtual {p0, v4, v6}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v0

    int-to-float v7, v4

    iget-object v4, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v6, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v6, v6

    .line 420
    invoke-virtual {p0, v4, v6}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v1

    int-to-float v8, v4

    iget-object v4, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v6, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v6, v6

    .line 421
    invoke-virtual {p0, v4, v6}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v0

    int-to-float v9, v4

    iget-object v4, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v6, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v6, v6

    .line 422
    invoke-virtual {p0, v4, v6}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v1

    add-int/lit8 v4, v4, 0x1e

    int-to-float v10, v4

    iget-object v11, p0, Lcom/chipsea/view/FloatDrawable;->mLinePaint2:Landroid/graphics/Paint;

    move-object v6, p1

    .line 419
    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 423
    iget-object v4, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v6, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v6, v6

    invoke-virtual {p0, v4, v6}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v4

    sub-int v4, v2, v4

    int-to-float v4, v4

    add-float v7, v4, v12

    iget-object v4, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v6, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v6, v6

    .line 424
    invoke-virtual {p0, v4, v6}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v1

    int-to-float v8, v4

    iget-object v4, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v6, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v6, v6

    .line 425
    invoke-virtual {p0, v4, v6}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    sub-int v4, v2, v4

    int-to-float v9, v4

    iget-object v4, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v6, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v6, v6

    .line 426
    invoke-virtual {p0, v4, v6}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v1

    int-to-float v10, v4

    iget-object v11, p0, Lcom/chipsea/view/FloatDrawable;->mLinePaint2:Landroid/graphics/Paint;

    move-object v6, p1

    .line 423
    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 427
    iget-object v4, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v6, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v6, v6

    invoke-virtual {p0, v4, v6}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    sub-int v4, v2, v4

    int-to-float v7, v4

    iget-object v4, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v6, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v6, v6

    .line 428
    invoke-virtual {p0, v4, v6}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v1

    int-to-float v4, v4

    sub-float v8, v4, v5

    iget-object v4, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v6, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v6, v6

    .line 429
    invoke-virtual {p0, v4, v6}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    sub-int v4, v2, v4

    int-to-float v9, v4

    iget-object v4, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v6, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v6, v6

    .line 430
    invoke-virtual {p0, v4, v6}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v1, v4

    add-int/lit8 v1, v1, 0x1e

    int-to-float v10, v1

    iget-object v11, p0, Lcom/chipsea/view/FloatDrawable;->mLinePaint2:Landroid/graphics/Paint;

    move-object v6, p1

    .line 427
    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 431
    iget-object v1, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v4, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v4, v4

    invoke-virtual {p0, v1, v4}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v1, v0

    int-to-float v1, v1

    sub-float v7, v1, v5

    iget-object v1, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v4, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v4, v4

    .line 432
    invoke-virtual {p0, v1, v4}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    sub-int v1, v3, v1

    int-to-float v8, v1

    iget-object v1, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v4, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v4, v4

    .line 433
    invoke-virtual {p0, v1, v4}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v1

    add-int/2addr v1, v0

    int-to-float v1, v1

    sub-float v9, v1, v12

    iget-object v1, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v4, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v4, v4

    .line 434
    invoke-virtual {p0, v1, v4}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    sub-int v1, v3, v1

    int-to-float v10, v1

    iget-object v11, p0, Lcom/chipsea/view/FloatDrawable;->mLinePaint2:Landroid/graphics/Paint;

    .line 431
    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 435
    iget-object v1, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v4, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v4, v4

    invoke-virtual {p0, v1, v4}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v1, v0

    int-to-float v7, v1

    iget-object v1, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v4, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v4, v4

    .line 436
    invoke-virtual {p0, v1, v4}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    sub-int v1, v3, v1

    int-to-float v8, v1

    iget-object v1, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v4, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v4, v4

    .line 437
    invoke-virtual {p0, v1, v4}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    int-to-float v9, v0

    iget-object v0, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v1, v1

    .line 438
    invoke-virtual {p0, v0, v1}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int v0, v3, v0

    int-to-float v0, v0

    const/high16 v1, 0x41f00000    # 30.0f

    sub-float v10, v0, v1

    iget-object v11, p0, Lcom/chipsea/view/FloatDrawable;->mLinePaint2:Landroid/graphics/Paint;

    .line 435
    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 439
    iget-object v0, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v4, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v4, v4

    invoke-virtual {p0, v0, v4}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v0

    sub-int v0, v2, v0

    int-to-float v0, v0

    add-float v7, v0, v12

    iget-object v0, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v4, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v4, v4

    .line 440
    invoke-virtual {p0, v0, v4}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int v0, v3, v0

    int-to-float v8, v0

    iget-object v0, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v4, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v4, v4

    .line 441
    invoke-virtual {p0, v0, v4}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int v0, v2, v0

    int-to-float v9, v0

    iget-object v0, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v4, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v4, v4

    .line 442
    invoke-virtual {p0, v0, v4}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int v0, v3, v0

    int-to-float v10, v0

    iget-object v11, p0, Lcom/chipsea/view/FloatDrawable;->mLinePaint2:Landroid/graphics/Paint;

    .line 439
    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 443
    iget-object v0, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v4, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v4, v4

    invoke-virtual {p0, v0, v4}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int v0, v2, v0

    int-to-float v7, v0

    iget-object v0, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v4, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v4, v4

    .line 444
    invoke-virtual {p0, v0, v4}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int v0, v3, v0

    int-to-float v0, v0

    sub-float v8, v0, v1

    iget-object v0, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v1, v1

    .line 445
    invoke-virtual {p0, v0, v1}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr v2, v0

    int-to-float v9, v2

    iget-object v0, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v1, v1

    .line 446
    invoke-virtual {p0, v0, v1}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr v3, v0

    int-to-float v0, v3

    add-float v10, v0, v5

    iget-object v11, p0, Lcom/chipsea/view/FloatDrawable;->mLinePaint2:Landroid/graphics/Paint;

    .line 443
    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getBorderHeight()I
    .registers 3

    .line 397
    iget-object v0, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v1, v1

    invoke-virtual {p0, v0, v1}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v0

    return v0
.end method

.method public getBorderWidth()I
    .registers 3

    .line 393
    iget-object v0, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v1, v1

    invoke-virtual {p0, v0, v1}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v0

    return v0
.end method

.method public getOpacity()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public setAlpha(I)V
    .registers 2

    return-void
.end method

.method public setBounds(Landroid/graphics/Rect;)V
    .registers 8

    .line 452
    new-instance v0, Landroid/graphics/Rect;

    iget v1, p1, Landroid/graphics/Rect;->left:I

    iget-object v2, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v3, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v3, v3

    invoke-virtual {p0, v2, v3}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iget v2, p1, Landroid/graphics/Rect;->top:I

    iget-object v3, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v4, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v4, v4

    .line 453
    invoke-virtual {p0, v3, v4}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    iget v3, p1, Landroid/graphics/Rect;->right:I

    iget-object v4, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v5, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v5, v5

    .line 454
    invoke-virtual {p0, v4, v5}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    iget-object v4, p0, Lcom/chipsea/view/FloatDrawable;->mContext:Landroid/content/Context;

    iget v5, p0, Lcom/chipsea/view/FloatDrawable;->offset:I

    int-to-float v5, v5

    .line 455
    invoke-virtual {p0, v4, v5}, Lcom/chipsea/view/FloatDrawable;->dipTopx(Landroid/content/Context;F)I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr p1, v4

    invoke-direct {v0, v1, v2, v3, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 452
    invoke-super {p0, v0}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2

    return-void
.end method
