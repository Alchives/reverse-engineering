.class public Lcom/chipsea/btcontrol/upscale/widget/WaveView;
.super Landroid/view/View;
.source "WaveView.java"


# instance fields
.field private mAnimatorList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/animation/ValueAnimator;",
            ">;"
        }
    .end annotation
.end field

.field private mCenterBitmap:Landroid/graphics/Bitmap;

.field private mCenterBitmapArea:Landroid/graphics/Rect;

.field private mCenterBitmapPaint:Landroid/graphics/Paint;

.field private mCenterCircleBitmap:Landroid/graphics/Bitmap;

.field private mInterpolator:Landroid/view/animation/Interpolator;

.field private mIsCenterClick:Z

.field private mIsRuning:Z

.field private mMaxRadius:F

.field private mMiniRadius:F

.field private mSpeed:J

.field private mWaveColor:I

.field private mWaveDuration:J

.field private mWavePaint:Landroid/graphics/Paint;

.field private mWaveRunable:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 60
    invoke-direct {p0, p1, v0}, Lcom/chipsea/btcontrol/upscale/widget/WaveView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    .line 64
    invoke-direct {p0, p1, p2, v0}, Lcom/chipsea/btcontrol/upscale/widget/WaveView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 139
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/high16 p1, 0x41f00000    # 30.0f

    .line 31
    iput p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mMiniRadius:F

    const-wide/16 p1, 0xfa0

    .line 35
    iput-wide p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mWaveDuration:J

    const-wide/16 p1, 0x3e8

    .line 37
    iput-wide p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mSpeed:J

    .line 39
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mWavePaint:Landroid/graphics/Paint;

    .line 41
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mCenterBitmapPaint:Landroid/graphics/Paint;

    .line 43
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mCenterBitmapArea:Landroid/graphics/Rect;

    const p1, 0xc8def3

    .line 45
    iput p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mWaveColor:I

    .line 47
    new-instance p1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mInterpolator:Landroid/view/animation/Interpolator;

    .line 49
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mAnimatorList:Ljava/util/List;

    const/4 p1, 0x0

    .line 51
    iput-boolean p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mIsRuning:Z

    .line 53
    iput-boolean p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mIsCenterClick:Z

    .line 67
    new-instance p1, Lcom/chipsea/btcontrol/upscale/widget/WaveView$1;

    invoke-direct {p1, p0}, Lcom/chipsea/btcontrol/upscale/widget/WaveView$1;-><init>(Lcom/chipsea/btcontrol/upscale/widget/WaveView;)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mWaveRunable:Ljava/lang/Runnable;

    .line 141
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mWavePaint:Landroid/graphics/Paint;

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 142
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mWavePaint:Landroid/graphics/Paint;

    iget p3, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mWaveColor:I

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 143
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mWavePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setDither(Z)V

    .line 144
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mWavePaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 146
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/leaone/btcontrol/main/R$mipmap;->wave_center:I

    invoke-static {p1, p2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mCenterBitmap:Landroid/graphics/Bitmap;

    .line 147
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    iget-object p2, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mCenterBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    iput p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mMiniRadius:F

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btcontrol/upscale/widget/WaveView;)Z
    .registers 1

    .line 28
    iget-boolean p0, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mIsRuning:Z

    return p0
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/upscale/widget/WaveView;)Landroid/animation/ValueAnimator;
    .registers 1

    .line 28
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->newWaveAnimator()Landroid/animation/ValueAnimator;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/chipsea/btcontrol/upscale/widget/WaveView;)Ljava/lang/Runnable;
    .registers 1

    .line 28
    iget-object p0, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mWaveRunable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$300(Lcom/chipsea/btcontrol/upscale/widget/WaveView;)J
    .registers 3

    .line 28
    iget-wide v0, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mSpeed:J

    return-wide v0
.end method

.method private createCircleImage(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .registers 7

    .line 217
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const/4 v1, 0x1

    .line 218
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 219
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p2, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 221
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 223
    div-int/lit8 p2, p2, 0x2

    int-to-float p2, p2

    invoke-virtual {v2, p2, p2, p2, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 225
    new-instance p2, Landroid/graphics/PorterDuffXfermode;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p2, v3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    const/4 p2, 0x0

    .line 227
    invoke-virtual {v2, p1, p2, p2, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-object v1
.end method

.method private drawCenterBitmap(Landroid/graphics/Canvas;)V
    .registers 6

    .line 208
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mCenterCircleBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_10

    .line 209
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mCenterBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->createCircleImage(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mCenterCircleBitmap:Landroid/graphics/Bitmap;

    .line 211
    :cond_10
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mCenterCircleBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mCenterBitmapArea:Landroid/graphics/Rect;

    iget-object v3, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mCenterBitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    return-void
.end method

.method private getAlpha(F)I
    .registers 5

    .line 234
    iget v0, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mMaxRadius:F

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_15

    const/high16 v1, 0x3f800000    # 1.0f

    .line 235
    iget v2, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mMiniRadius:F

    sub-float/2addr p1, v2

    sub-float/2addr v0, v2

    div-float/2addr p1, v0

    sub-float/2addr v1, p1

    const/high16 p1, 0x437f0000    # 255.0f

    mul-float v1, v1, p1

    float-to-int p1, v1

    goto :goto_16

    :cond_15
    const/4 p1, 0x1

    :goto_16
    return p1
.end method

.method private newWaveAnimator()Landroid/animation/ValueAnimator;
    .registers 6

    .line 122
    new-instance v0, Landroid/animation/ValueAnimator;

    invoke-direct {v0}, Landroid/animation/ValueAnimator;-><init>()V

    const/4 v1, 0x2

    new-array v1, v1, [F

    .line 123
    iget v2, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mMiniRadius:F

    const/4 v3, 0x0

    aput v2, v1, v3

    iget v2, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mMaxRadius:F

    const/4 v4, 0x1

    aput v2, v1, v4

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 124
    iget-wide v1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mWaveDuration:J

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 125
    invoke-virtual {v0, v3}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 126
    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mInterpolator:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 127
    new-instance v1, Lcom/chipsea/btcontrol/upscale/widget/WaveView$2;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/upscale/widget/WaveView$2;-><init>(Lcom/chipsea/btcontrol/upscale/widget/WaveView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 133
    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mAnimatorList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 134
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-object v0
.end method


# virtual methods
.method public getMiniRadius()F
    .registers 2

    .line 118
    iget v0, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mMiniRadius:F

    return v0
.end method

.method public isStart()Z
    .registers 2

    .line 88
    iget-boolean v0, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mIsRuning:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 7

    .line 184
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mAnimatorList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 185
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5a

    .line 186
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/animation/ValueAnimator;

    .line 188
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v2

    iget v3, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mMaxRadius:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_53

    .line 190
    iget-object v2, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mWavePaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    invoke-direct {p0, v3}, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->getAlpha(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 192
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->getMeasuredWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->getMeasuredHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    iget-object v4, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mWavePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v1, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_6

    .line 194
    :cond_53
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 195
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_6

    .line 200
    :cond_5a
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->drawCenterBitmap(Landroid/graphics/Canvas;)V

    .line 201
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mAnimatorList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_6a

    const-wide/16 v0, 0xa

    .line 202
    invoke-virtual {p0, v0, v1}, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->postInvalidateDelayed(J)V

    :cond_6a
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 7

    .line 176
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p3

    div-int/lit8 p3, p3, 0x2

    int-to-float p3, p3

    iput p3, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mMaxRadius:F

    .line 178
    iget-object p3, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mCenterBitmapArea:Landroid/graphics/Rect;

    iget-object p4, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mCenterBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p4

    sub-int p4, p1, p4

    div-int/lit8 p4, p4, 0x2

    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mCenterBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    sub-int v0, p2, v0

    div-int/lit8 v0, v0, 0x2

    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mCenterBitmap:Landroid/graphics/Bitmap;

    .line 179
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    add-int/2addr p1, v1

    div-int/lit8 p1, p1, 0x2

    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mCenterBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    add-int/2addr p2, v1

    div-int/lit8 p2, p2, 0x2

    .line 178
    invoke-virtual {p3, p4, v0, p1, p2}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 152
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_16

    if-eq v0, v1, :cond_a

    goto :goto_2d

    .line 165
    :cond_a
    iget-boolean p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mIsCenterClick:Z

    if-eqz p1, :cond_2d

    iget-boolean p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mIsRuning:Z

    if-nez p1, :cond_2d

    .line 167
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->start()V

    goto :goto_2d

    :cond_16
    const/4 v0, 0x0

    .line 155
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mIsCenterClick:Z

    .line 156
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mCenterBitmapArea:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {v0, v2, p1}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    if-eqz p1, :cond_2d

    .line 157
    iput-boolean v1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mIsCenterClick:Z

    :cond_2d
    :goto_2d
    return v1
.end method

.method public setColor(I)V
    .registers 2

    .line 98
    iput p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mWaveColor:I

    return-void
.end method

.method public setDuration(J)V
    .registers 3

    .line 108
    iput-wide p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mWaveDuration:J

    return-void
.end method

.method public setInterpolator(Landroid/view/animation/Interpolator;)V
    .registers 2

    .line 103
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mInterpolator:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public setSpeed(J)V
    .registers 3

    .line 113
    iput-wide p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mSpeed:J

    return-void
.end method

.method public start()V
    .registers 2

    .line 80
    iget-boolean v0, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mIsRuning:Z

    if-nez v0, :cond_c

    const/4 v0, 0x1

    .line 81
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mIsRuning:Z

    .line 82
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mWaveRunable:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_c
    return-void
.end method

.method public stop()V
    .registers 2

    const/4 v0, 0x0

    .line 93
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->mIsRuning:Z

    return-void
.end method
