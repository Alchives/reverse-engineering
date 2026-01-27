.class public Lcom/chipsea/view/CropImageView;
.super Landroid/view/View;
.source "CropImageView.java"


# instance fields
.field private final EDGE_LB:I

.field private final EDGE_LT:I

.field private final EDGE_MOVE_IN:I

.field private final EDGE_MOVE_OUT:I

.field private final EDGE_NONE:I

.field private final EDGE_RB:I

.field private final EDGE_RT:I

.field private final STATUS_MULTI_START:I

.field private final STATUS_MULTI_TOUCHING:I

.field private final STATUS_SINGLE:I

.field private cropHeight:I

.field private cropWidth:I

.field public currentEdge:I

.field protected isFrist:Z

.field private isTouchInSquare:Z

.field protected mContext:Landroid/content/Context;

.field protected mDrawable:Landroid/graphics/drawable/Drawable;

.field protected mDrawableDst:Landroid/graphics/Rect;

.field protected mDrawableFloat:Landroid/graphics/Rect;

.field protected mDrawableSrc:Landroid/graphics/Rect;

.field protected mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

.field private mStatus:I

.field private mX_1:F

.field private mY_1:F

.field protected final maxZoomOut:F

.field protected final minZoomIn:F

.field protected oriRationWH:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 6

    .line 65
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 27
    iput v0, p0, Lcom/chipsea/view/CropImageView;->mX_1:F

    .line 28
    iput v0, p0, Lcom/chipsea/view/CropImageView;->mY_1:F

    const/4 v1, 0x1

    .line 30
    iput v1, p0, Lcom/chipsea/view/CropImageView;->STATUS_SINGLE:I

    const/4 v2, 0x2

    .line 31
    iput v2, p0, Lcom/chipsea/view/CropImageView;->STATUS_MULTI_START:I

    const/4 v3, 0x3

    .line 32
    iput v3, p0, Lcom/chipsea/view/CropImageView;->STATUS_MULTI_TOUCHING:I

    .line 34
    iput v1, p0, Lcom/chipsea/view/CropImageView;->mStatus:I

    .line 39
    iput v1, p0, Lcom/chipsea/view/CropImageView;->EDGE_LT:I

    .line 40
    iput v2, p0, Lcom/chipsea/view/CropImageView;->EDGE_RT:I

    .line 41
    iput v3, p0, Lcom/chipsea/view/CropImageView;->EDGE_LB:I

    const/4 v2, 0x4

    .line 42
    iput v2, p0, Lcom/chipsea/view/CropImageView;->EDGE_RB:I

    const/4 v2, 0x5

    .line 43
    iput v2, p0, Lcom/chipsea/view/CropImageView;->EDGE_MOVE_IN:I

    const/4 v2, 0x6

    .line 44
    iput v2, p0, Lcom/chipsea/view/CropImageView;->EDGE_MOVE_OUT:I

    const/4 v2, 0x7

    .line 45
    iput v2, p0, Lcom/chipsea/view/CropImageView;->EDGE_NONE:I

    .line 47
    iput v2, p0, Lcom/chipsea/view/CropImageView;->currentEdge:I

    .line 49
    iput v0, p0, Lcom/chipsea/view/CropImageView;->oriRationWH:F

    const/high16 v0, 0x40a00000    # 5.0f

    .line 50
    iput v0, p0, Lcom/chipsea/view/CropImageView;->maxZoomOut:F

    const v0, 0x3eaaaa9f

    .line 51
    iput v0, p0, Lcom/chipsea/view/CropImageView;->minZoomIn:F

    .line 56
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/chipsea/view/CropImageView;->mDrawableSrc:Landroid/graphics/Rect;

    .line 57
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/chipsea/view/CropImageView;->mDrawableDst:Landroid/graphics/Rect;

    .line 58
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    .line 59
    iput-boolean v1, p0, Lcom/chipsea/view/CropImageView;->isFrist:Z

    .line 60
    iput-boolean v1, p0, Lcom/chipsea/view/CropImageView;->isTouchInSquare:Z

    .line 66
    invoke-direct {p0, p1}, Lcom/chipsea/view/CropImageView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 6

    .line 70
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 27
    iput p2, p0, Lcom/chipsea/view/CropImageView;->mX_1:F

    .line 28
    iput p2, p0, Lcom/chipsea/view/CropImageView;->mY_1:F

    const/4 v0, 0x1

    .line 30
    iput v0, p0, Lcom/chipsea/view/CropImageView;->STATUS_SINGLE:I

    const/4 v1, 0x2

    .line 31
    iput v1, p0, Lcom/chipsea/view/CropImageView;->STATUS_MULTI_START:I

    const/4 v2, 0x3

    .line 32
    iput v2, p0, Lcom/chipsea/view/CropImageView;->STATUS_MULTI_TOUCHING:I

    .line 34
    iput v0, p0, Lcom/chipsea/view/CropImageView;->mStatus:I

    .line 39
    iput v0, p0, Lcom/chipsea/view/CropImageView;->EDGE_LT:I

    .line 40
    iput v1, p0, Lcom/chipsea/view/CropImageView;->EDGE_RT:I

    .line 41
    iput v2, p0, Lcom/chipsea/view/CropImageView;->EDGE_LB:I

    const/4 v1, 0x4

    .line 42
    iput v1, p0, Lcom/chipsea/view/CropImageView;->EDGE_RB:I

    const/4 v1, 0x5

    .line 43
    iput v1, p0, Lcom/chipsea/view/CropImageView;->EDGE_MOVE_IN:I

    const/4 v1, 0x6

    .line 44
    iput v1, p0, Lcom/chipsea/view/CropImageView;->EDGE_MOVE_OUT:I

    const/4 v1, 0x7

    .line 45
    iput v1, p0, Lcom/chipsea/view/CropImageView;->EDGE_NONE:I

    .line 47
    iput v1, p0, Lcom/chipsea/view/CropImageView;->currentEdge:I

    .line 49
    iput p2, p0, Lcom/chipsea/view/CropImageView;->oriRationWH:F

    const/high16 p2, 0x40a00000    # 5.0f

    .line 50
    iput p2, p0, Lcom/chipsea/view/CropImageView;->maxZoomOut:F

    const p2, 0x3eaaaa9f

    .line 51
    iput p2, p0, Lcom/chipsea/view/CropImageView;->minZoomIn:F

    .line 56
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/chipsea/view/CropImageView;->mDrawableSrc:Landroid/graphics/Rect;

    .line 57
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/chipsea/view/CropImageView;->mDrawableDst:Landroid/graphics/Rect;

    .line 58
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    .line 59
    iput-boolean v0, p0, Lcom/chipsea/view/CropImageView;->isFrist:Z

    .line 60
    iput-boolean v0, p0, Lcom/chipsea/view/CropImageView;->isTouchInSquare:Z

    .line 71
    invoke-direct {p0, p1}, Lcom/chipsea/view/CropImageView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 6

    .line 75
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 27
    iput p2, p0, Lcom/chipsea/view/CropImageView;->mX_1:F

    .line 28
    iput p2, p0, Lcom/chipsea/view/CropImageView;->mY_1:F

    const/4 p3, 0x1

    .line 30
    iput p3, p0, Lcom/chipsea/view/CropImageView;->STATUS_SINGLE:I

    const/4 v0, 0x2

    .line 31
    iput v0, p0, Lcom/chipsea/view/CropImageView;->STATUS_MULTI_START:I

    const/4 v1, 0x3

    .line 32
    iput v1, p0, Lcom/chipsea/view/CropImageView;->STATUS_MULTI_TOUCHING:I

    .line 34
    iput p3, p0, Lcom/chipsea/view/CropImageView;->mStatus:I

    .line 39
    iput p3, p0, Lcom/chipsea/view/CropImageView;->EDGE_LT:I

    .line 40
    iput v0, p0, Lcom/chipsea/view/CropImageView;->EDGE_RT:I

    .line 41
    iput v1, p0, Lcom/chipsea/view/CropImageView;->EDGE_LB:I

    const/4 v0, 0x4

    .line 42
    iput v0, p0, Lcom/chipsea/view/CropImageView;->EDGE_RB:I

    const/4 v0, 0x5

    .line 43
    iput v0, p0, Lcom/chipsea/view/CropImageView;->EDGE_MOVE_IN:I

    const/4 v0, 0x6

    .line 44
    iput v0, p0, Lcom/chipsea/view/CropImageView;->EDGE_MOVE_OUT:I

    const/4 v0, 0x7

    .line 45
    iput v0, p0, Lcom/chipsea/view/CropImageView;->EDGE_NONE:I

    .line 47
    iput v0, p0, Lcom/chipsea/view/CropImageView;->currentEdge:I

    .line 49
    iput p2, p0, Lcom/chipsea/view/CropImageView;->oriRationWH:F

    const/high16 p2, 0x40a00000    # 5.0f

    .line 50
    iput p2, p0, Lcom/chipsea/view/CropImageView;->maxZoomOut:F

    const p2, 0x3eaaaa9f

    .line 51
    iput p2, p0, Lcom/chipsea/view/CropImageView;->minZoomIn:F

    .line 56
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/chipsea/view/CropImageView;->mDrawableSrc:Landroid/graphics/Rect;

    .line 57
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/chipsea/view/CropImageView;->mDrawableDst:Landroid/graphics/Rect;

    .line 58
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    .line 59
    iput-boolean p3, p0, Lcom/chipsea/view/CropImageView;->isFrist:Z

    .line 60
    iput-boolean p3, p0, Lcom/chipsea/view/CropImageView;->isTouchInSquare:Z

    .line 76
    invoke-direct {p0, p1}, Lcom/chipsea/view/CropImageView;->init(Landroid/content/Context;)V

    return-void
.end method

.method private init(Landroid/content/Context;)V
    .registers 4

    .line 82
    iput-object p1, p0, Lcom/chipsea/view/CropImageView;->mContext:Landroid/content/Context;

    .line 84
    :try_start_2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-lt v0, v1, :cond_12

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 85
    invoke-virtual {p0, v0, v1}, Lcom/chipsea/view/CropImageView;->setLayerType(ILandroid/graphics/Paint;)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_d} :catch_e

    goto :goto_12

    :catch_e
    move-exception v0

    .line 88
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 90
    :cond_12
    :goto_12
    new-instance v0, Lcom/chipsea/view/FloatDrawable;

    invoke-direct {v0, p1}, Lcom/chipsea/view/FloatDrawable;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    return-void
.end method


# virtual methods
.method protected checkBounds()V
    .registers 7

    .line 303
    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    .line 304
    iget-object v1, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    .line 307
    iget-object v2, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    invoke-virtual {p0}, Lcom/chipsea/view/CropImageView;->getLeft()I

    move-result v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_19

    .line 308
    invoke-virtual {p0}, Lcom/chipsea/view/CropImageView;->getLeft()I

    move-result v0

    const/4 v2, 0x1

    goto :goto_1a

    :cond_19
    const/4 v2, 0x0

    .line 312
    :goto_1a
    iget-object v3, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0}, Lcom/chipsea/view/CropImageView;->getTop()I

    move-result v5

    if-ge v3, v5, :cond_29

    .line 313
    invoke-virtual {p0}, Lcom/chipsea/view/CropImageView;->getTop()I

    move-result v1

    const/4 v2, 0x1

    .line 317
    :cond_29
    iget-object v3, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    invoke-virtual {p0}, Lcom/chipsea/view/CropImageView;->getRight()I

    move-result v5

    if-le v3, v5, :cond_3f

    .line 318
    invoke-virtual {p0}, Lcom/chipsea/view/CropImageView;->getRight()I

    move-result v0

    iget-object v2, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    sub-int/2addr v0, v2

    const/4 v2, 0x1

    .line 322
    :cond_3f
    iget-object v3, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p0}, Lcom/chipsea/view/CropImageView;->getBottom()I

    move-result v5

    if-le v3, v5, :cond_55

    .line 323
    invoke-virtual {p0}, Lcom/chipsea/view/CropImageView;->getBottom()I

    move-result v1

    iget-object v2, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    sub-int/2addr v1, v2

    goto :goto_56

    :cond_55
    move v4, v2

    .line 327
    :goto_56
    iget-object v2, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    invoke-virtual {v2, v0, v1}, Landroid/graphics/Rect;->offsetTo(II)V

    if-eqz v4, :cond_60

    .line 329
    invoke-virtual {p0}, Lcom/chipsea/view/CropImageView;->invalidate()V

    :cond_60
    return-void
.end method

.method protected configureBounds()V
    .registers 6

    .line 259
    iget-boolean v0, p0, Lcom/chipsea/view/CropImageView;->isFrist:Z

    if-eqz v0, :cond_a3

    .line 260
    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/chipsea/view/CropImageView;->mDrawable:Landroid/graphics/drawable/Drawable;

    .line 261
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    iput v0, p0, Lcom/chipsea/view/CropImageView;->oriRationWH:F

    .line 263
    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 264
    invoke-virtual {p0}, Lcom/chipsea/view/CropImageView;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/chipsea/view/CropImageView;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr v2, v0

    float-to-int v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v1, v0

    .line 266
    iget v2, p0, Lcom/chipsea/view/CropImageView;->oriRationWH:F

    div-float/2addr v1, v2

    float-to-int v1, v1

    .line 268
    invoke-virtual {p0}, Lcom/chipsea/view/CropImageView;->getWidth()I

    move-result v2

    sub-int/2addr v2, v0

    div-int/lit8 v2, v2, 0x2

    .line 269
    invoke-virtual {p0}, Lcom/chipsea/view/CropImageView;->getHeight()I

    move-result v3

    sub-int/2addr v3, v1

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v0, v2

    add-int/2addr v1, v3

    .line 273
    iget-object v4, p0, Lcom/chipsea/view/CropImageView;->mDrawableSrc:Landroid/graphics/Rect;

    invoke-virtual {v4, v2, v3, v0, v1}, Landroid/graphics/Rect;->set(IIII)V

    .line 274
    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mDrawableDst:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/chipsea/view/CropImageView;->mDrawableSrc:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 276
    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/chipsea/view/CropImageView;->cropWidth:I

    int-to-float v1, v1

    invoke-virtual {p0, v0, v1}, Lcom/chipsea/view/CropImageView;->dipTopx(Landroid/content/Context;F)I

    move-result v0

    .line 277
    iget-object v1, p0, Lcom/chipsea/view/CropImageView;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/chipsea/view/CropImageView;->cropHeight:I

    int-to-float v2, v2

    invoke-virtual {p0, v1, v2}, Lcom/chipsea/view/CropImageView;->dipTopx(Landroid/content/Context;F)I

    move-result v1

    .line 279
    invoke-virtual {p0}, Lcom/chipsea/view/CropImageView;->getWidth()I

    move-result v2

    if-le v0, v2, :cond_7a

    .line 280
    invoke-virtual {p0}, Lcom/chipsea/view/CropImageView;->getWidth()I

    move-result v0

    .line 281
    iget v1, p0, Lcom/chipsea/view/CropImageView;->cropHeight:I

    mul-int v1, v1, v0

    iget v2, p0, Lcom/chipsea/view/CropImageView;->cropWidth:I

    div-int/2addr v1, v2

    .line 284
    :cond_7a
    invoke-virtual {p0}, Lcom/chipsea/view/CropImageView;->getHeight()I

    move-result v2

    if-le v1, v2, :cond_8b

    .line 285
    invoke-virtual {p0}, Lcom/chipsea/view/CropImageView;->getHeight()I

    move-result v1

    .line 286
    iget v0, p0, Lcom/chipsea/view/CropImageView;->cropWidth:I

    mul-int v0, v0, v1

    iget v2, p0, Lcom/chipsea/view/CropImageView;->cropHeight:I

    div-int/2addr v0, v2

    .line 289
    :cond_8b
    invoke-virtual {p0}, Lcom/chipsea/view/CropImageView;->getWidth()I

    move-result v2

    sub-int/2addr v2, v0

    div-int/lit8 v2, v2, 0x2

    .line 290
    invoke-virtual {p0}, Lcom/chipsea/view/CropImageView;->getHeight()I

    move-result v3

    sub-int/2addr v3, v1

    div-int/lit8 v3, v3, 0x2

    .line 291
    iget-object v4, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    add-int/2addr v0, v2

    add-int/2addr v1, v3

    invoke-virtual {v4, v2, v3, v0, v1}, Landroid/graphics/Rect;->set(IIII)V

    const/4 v0, 0x0

    .line 294
    iput-boolean v0, p0, Lcom/chipsea/view/CropImageView;->isFrist:Z

    .line 297
    :cond_a3
    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mDrawable:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/chipsea/view/CropImageView;->mDrawableDst:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 298
    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    iget-object v1, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Lcom/chipsea/view/FloatDrawable;->setBounds(Landroid/graphics/Rect;)V

    return-void
.end method

.method public dipTopx(Landroid/content/Context;F)I
    .registers 3

    .line 355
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

.method public getCropImage()Landroid/graphics/Bitmap;
    .registers 11

    .line 335
    invoke-virtual {p0}, Lcom/chipsea/view/CropImageView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/chipsea/view/CropImageView;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 337
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 338
    iget-object v2, p0, Lcom/chipsea/view/CropImageView;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 340
    new-instance v8, Landroid/graphics/Matrix;

    invoke-direct {v8}, Landroid/graphics/Matrix;-><init>()V

    .line 341
    iget-object v1, p0, Lcom/chipsea/view/CropImageView;->mDrawableSrc:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/chipsea/view/CropImageView;->mDrawableDst:Landroid/graphics/Rect;

    .line 342
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 343
    invoke-virtual {v8, v1, v1}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 345
    iget-object v1, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    iget v4, v1, Landroid/graphics/Rect;->left:I

    iget-object v1, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    iget v5, v1, Landroid/graphics/Rect;->top:I

    iget-object v1, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    .line 346
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v6

    iget-object v1, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    .line 347
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v7

    const/4 v9, 0x1

    move-object v3, v0

    .line 345
    invoke-static/range {v3 .. v9}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 348
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    return-object v1
.end method

.method public getTouch(II)I
    .registers 5

    .line 196
    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    invoke-virtual {v0}, Lcom/chipsea/view/FloatDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->left:I

    if-gt v0, p1, :cond_38

    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    .line 197
    invoke-virtual {v0}, Lcom/chipsea/view/FloatDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->left:I

    iget-object v1, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    .line 198
    invoke-virtual {v1}, Lcom/chipsea/view/FloatDrawable;->getBorderWidth()I

    move-result v1

    add-int/2addr v0, v1

    if-ge p1, v0, :cond_38

    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    .line 199
    invoke-virtual {v0}, Lcom/chipsea/view/FloatDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->top:I

    if-gt v0, p2, :cond_38

    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    .line 200
    invoke-virtual {v0}, Lcom/chipsea/view/FloatDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget-object v1, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    .line 201
    invoke-virtual {v1}, Lcom/chipsea/view/FloatDrawable;->getBorderHeight()I

    move-result v1

    add-int/2addr v0, v1

    if-ge p2, v0, :cond_38

    const/4 p1, 0x1

    return p1

    .line 203
    :cond_38
    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    invoke-virtual {v0}, Lcom/chipsea/view/FloatDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->right:I

    iget-object v1, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    .line 204
    invoke-virtual {v1}, Lcom/chipsea/view/FloatDrawable;->getBorderWidth()I

    move-result v1

    sub-int/2addr v0, v1

    if-gt v0, p1, :cond_70

    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    .line 205
    invoke-virtual {v0}, Lcom/chipsea/view/FloatDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->right:I

    if-ge p1, v0, :cond_70

    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    .line 206
    invoke-virtual {v0}, Lcom/chipsea/view/FloatDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->top:I

    if-gt v0, p2, :cond_70

    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    .line 207
    invoke-virtual {v0}, Lcom/chipsea/view/FloatDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget-object v1, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    .line 208
    invoke-virtual {v1}, Lcom/chipsea/view/FloatDrawable;->getBorderHeight()I

    move-result v1

    add-int/2addr v0, v1

    if-ge p2, v0, :cond_70

    const/4 p1, 0x2

    return p1

    .line 210
    :cond_70
    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    invoke-virtual {v0}, Lcom/chipsea/view/FloatDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->left:I

    if-gt v0, p1, :cond_a8

    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    .line 211
    invoke-virtual {v0}, Lcom/chipsea/view/FloatDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->left:I

    iget-object v1, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    .line 212
    invoke-virtual {v1}, Lcom/chipsea/view/FloatDrawable;->getBorderWidth()I

    move-result v1

    add-int/2addr v0, v1

    if-ge p1, v0, :cond_a8

    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    .line 213
    invoke-virtual {v0}, Lcom/chipsea/view/FloatDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iget-object v1, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    .line 214
    invoke-virtual {v1}, Lcom/chipsea/view/FloatDrawable;->getBorderHeight()I

    move-result v1

    sub-int/2addr v0, v1

    if-gt v0, p2, :cond_a8

    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    .line 215
    invoke-virtual {v0}, Lcom/chipsea/view/FloatDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    if-ge p2, v0, :cond_a8

    const/4 p1, 0x3

    return p1

    .line 217
    :cond_a8
    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    invoke-virtual {v0}, Lcom/chipsea/view/FloatDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->right:I

    iget-object v1, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    .line 218
    invoke-virtual {v1}, Lcom/chipsea/view/FloatDrawable;->getBorderWidth()I

    move-result v1

    sub-int/2addr v0, v1

    if-gt v0, p1, :cond_e0

    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    .line 219
    invoke-virtual {v0}, Lcom/chipsea/view/FloatDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->right:I

    if-ge p1, v0, :cond_e0

    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    .line 220
    invoke-virtual {v0}, Lcom/chipsea/view/FloatDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iget-object v1, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    .line 221
    invoke-virtual {v1}, Lcom/chipsea/view/FloatDrawable;->getBorderHeight()I

    move-result v1

    sub-int/2addr v0, v1

    if-gt v0, p2, :cond_e0

    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    .line 222
    invoke-virtual {v0}, Lcom/chipsea/view/FloatDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    if-ge p2, v0, :cond_e0

    const/4 p1, 0x4

    return p1

    .line 224
    :cond_e0
    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    invoke-virtual {v0}, Lcom/chipsea/view/FloatDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    if-eqz p1, :cond_ee

    const/4 p1, 0x5

    return p1

    :cond_ee
    const/4 p1, 0x6

    return p1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 4

    .line 233
    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mDrawable:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_5

    return-void

    .line 237
    :cond_5
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mDrawable:Landroid/graphics/drawable/Drawable;

    .line 238
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    if-nez v0, :cond_14

    goto :goto_37

    .line 242
    :cond_14
    invoke-virtual {p0}, Lcom/chipsea/view/CropImageView;->configureBounds()V

    .line 244
    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 245
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 247
    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    sget-object v1, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;Landroid/graphics/Region$Op;)Z

    const-string v0, "#a0000000"

    .line 249
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 250
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 252
    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mFloatDrawable:Lcom/chipsea/view/FloatDrawable;

    invoke-virtual {v0, p1}, Lcom/chipsea/view/FloatDrawable;->draw(Landroid/graphics/Canvas;)V

    :cond_37
    :goto_37
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 8

    .line 105
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-le v0, v3, :cond_15

    .line 106
    iget v0, p0, Lcom/chipsea/view/CropImageView;->mStatus:I

    if-ne v0, v3, :cond_10

    .line 107
    iput v2, p0, Lcom/chipsea/view/CropImageView;->mStatus:I

    goto :goto_29

    :cond_10
    if-ne v0, v2, :cond_29

    .line 109
    iput v1, p0, Lcom/chipsea/view/CropImageView;->mStatus:I

    goto :goto_29

    .line 112
    :cond_15
    iget v0, p0, Lcom/chipsea/view/CropImageView;->mStatus:I

    if-eq v0, v2, :cond_1b

    if-ne v0, v1, :cond_27

    .line 114
    :cond_1b
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/chipsea/view/CropImageView;->mX_1:F

    .line 115
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/chipsea/view/CropImageView;->mY_1:F

    .line 118
    :cond_27
    iput v3, p0, Lcom/chipsea/view/CropImageView;->mStatus:I

    .line 121
    :cond_29
    :goto_29
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_e2

    if-eq v0, v3, :cond_de

    if-eq v0, v2, :cond_3d

    const/4 p1, 0x6

    if-eq v0, p1, :cond_38

    goto/16 :goto_10a

    :cond_38
    const/4 p1, 0x7

    .line 136
    iput p1, p0, Lcom/chipsea/view/CropImageView;->currentEdge:I

    goto/16 :goto_10a

    .line 140
    :cond_3d
    iget v0, p0, Lcom/chipsea/view/CropImageView;->mStatus:I

    if-ne v0, v1, :cond_43

    goto/16 :goto_10a

    :cond_43
    if-ne v0, v3, :cond_10a

    .line 143
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v4, p0, Lcom/chipsea/view/CropImageView;->mX_1:F

    sub-float/2addr v0, v4

    float-to-int v0, v0

    .line 144
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    iget v5, p0, Lcom/chipsea/view/CropImageView;->mY_1:F

    sub-float/2addr v4, v5

    float-to-int v4, v4

    .line 146
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    iput v5, p0, Lcom/chipsea/view/CropImageView;->mX_1:F

    .line 147
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/chipsea/view/CropImageView;->mY_1:F

    if-nez v0, :cond_65

    if-eqz v4, :cond_10a

    .line 150
    :cond_65
    iget p1, p0, Lcom/chipsea/view/CropImageView;->currentEdge:I

    if-eq p1, v3, :cond_c0

    if-eq p1, v2, :cond_aa

    if-eq p1, v1, :cond_94

    const/4 v1, 0x4

    if-eq p1, v1, :cond_7e

    const/4 v1, 0x5

    if-eq p1, v1, :cond_74

    goto :goto_d5

    .line 176
    :cond_74
    iget-boolean p1, p0, Lcom/chipsea/view/CropImageView;->isTouchInSquare:Z

    if-eqz p1, :cond_d5

    .line 177
    iget-object p1, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    invoke-virtual {p1, v0, v4}, Landroid/graphics/Rect;->offset(II)V

    goto :goto_d5

    .line 170
    :cond_7e
    iget-object p1, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    iget v1, p1, Landroid/graphics/Rect;->left:I

    iget-object v2, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    iget-object v5, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->right:I

    add-int/2addr v5, v0

    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v0, v4

    invoke-virtual {p1, v1, v2, v5, v0}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_d5

    .line 164
    :cond_94
    iget-object p1, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    iget v1, p1, Landroid/graphics/Rect;->left:I

    add-int/2addr v1, v0

    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget-object v2, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    iget-object v5, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v5, v4

    invoke-virtual {p1, v1, v0, v2, v5}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_d5

    .line 158
    :cond_aa
    iget-object p1, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    iget v1, p1, Landroid/graphics/Rect;->left:I

    iget-object v2, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    add-int/2addr v2, v4

    iget-object v4, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    add-int/2addr v4, v0

    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p1, v1, v2, v4, v0}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_d5

    .line 152
    :cond_c0
    iget-object p1, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    iget v1, p1, Landroid/graphics/Rect;->left:I

    add-int/2addr v1, v0

    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    add-int/2addr v0, v4

    iget-object v2, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    iget-object v4, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p1, v1, v0, v2, v4}, Landroid/graphics/Rect;->set(IIII)V

    .line 184
    :cond_d5
    :goto_d5
    iget-object p1, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->sort()V

    .line 185
    invoke-virtual {p0}, Lcom/chipsea/view/CropImageView;->invalidate()V

    goto :goto_10a

    .line 132
    :cond_de
    invoke-virtual {p0}, Lcom/chipsea/view/CropImageView;->checkBounds()V

    goto :goto_10a

    .line 123
    :cond_e2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/chipsea/view/CropImageView;->mX_1:F

    .line 124
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/chipsea/view/CropImageView;->mY_1:F

    .line 125
    iget v1, p0, Lcom/chipsea/view/CropImageView;->mX_1:F

    float-to-int v1, v1

    float-to-int v0, v0

    invoke-virtual {p0, v1, v0}, Lcom/chipsea/view/CropImageView;->getTouch(II)I

    move-result v0

    iput v0, p0, Lcom/chipsea/view/CropImageView;->currentEdge:I

    .line 126
    iget-object v0, p0, Lcom/chipsea/view/CropImageView;->mDrawableFloat:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    .line 127
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    .line 126
    invoke-virtual {v0, v1, p1}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    iput-boolean p1, p0, Lcom/chipsea/view/CropImageView;->isTouchInSquare:Z

    :cond_10a
    :goto_10a
    return v3
.end method

.method public setDrawable(Landroid/graphics/drawable/Drawable;II)V
    .registers 4

    .line 94
    iput-object p1, p0, Lcom/chipsea/view/CropImageView;->mDrawable:Landroid/graphics/drawable/Drawable;

    .line 95
    iput p2, p0, Lcom/chipsea/view/CropImageView;->cropWidth:I

    .line 96
    iput p3, p0, Lcom/chipsea/view/CropImageView;->cropHeight:I

    const/4 p1, 0x1

    .line 97
    iput-boolean p1, p0, Lcom/chipsea/view/CropImageView;->isFrist:Z

    .line 98
    invoke-virtual {p0}, Lcom/chipsea/view/CropImageView;->invalidate()V

    return-void
.end method
