.class public Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;
.super Landroid/view/View;
.source "CircleRangeView.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CircleRangeView"


# instance fields
.field private borderColor:I

.field private borderSize:I

.field private currentValue:Ljava/lang/String;

.field private cursorColor:I

.field private endSarte:F

.field private endSweep:F

.field private extraList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private extraTextColor:I

.field private extraTextSize:I

.field private fristSweep:F

.field private index:I

.field private isAnimFinish:Z

.field private mAngleWhenAnim:F

.field private mBackgroundColor:I

.field private mCalibrationWidth:I

.field private mCenterX:F

.field private mCenterY:F

.field private mLength1:F

.field private mPadding:I

.field private mPaint:Landroid/graphics/Paint;

.field private mPath:Landroid/graphics/Path;

.field private mRadius:I

.field private mRectFCalibrationFArc:Landroid/graphics/RectF;

.field private mRectFProgressArc:Landroid/graphics/RectF;

.field private mRectText:Landroid/graphics/Rect;

.field private mSection:I

.field private mSparkleWidth:I

.field private mStartAngle:I

.field private mSweepAngle:I

.field private max:Ljava/lang/String;

.field private midleSarte:F

.field private midleSweep:F

.field private mix:Ljava/lang/String;

.field private rangeColorArray:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private rangeTextArray:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private rangeTextSize:I

.field private rangeUnitTextSize:I

.field private rangeValueArray:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private tf:Landroid/graphics/Typeface;

.field private tf_num:Landroid/graphics/Typeface;

.field private unit:Ljava/lang/String;

.field private useAngles:F

.field private values:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private weight:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 104
    invoke-direct {p0, p1, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    .line 108
    invoke-direct {p0, p1, p2, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 6

    .line 112
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p3, 0x8c

    .line 47
    iput p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mStartAngle:I

    const/16 p3, 0x104

    .line 48
    iput p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mSweepAngle:I

    .line 64
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->getContext()Landroid/content/Context;

    move-result-object p3

    sget v0, Lcom/leaone/btcontrol/main/R$color;->wdiget_circlerange_border_color:I

    invoke-static {p3, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p3

    iput p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->borderColor:I

    .line 66
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->getContext()Landroid/content/Context;

    move-result-object p3

    sget v0, Lcom/leaone/btcontrol/main/R$color;->wdiget_circlerange_cursor_color:I

    invoke-static {p3, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p3

    iput p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->cursorColor:I

    .line 67
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->getContext()Landroid/content/Context;

    move-result-object p3

    sget v0, Lcom/leaone/btcontrol/main/R$color;->widget_circlerange_extra_color:I

    invoke-static {p3, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p3

    iput p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->extraTextColor:I

    const/16 p3, 0x32

    .line 68
    invoke-direct {p0, p3}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->sp2px(I)I

    move-result p3

    iput p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->rangeTextSize:I

    const/16 p3, 0xe

    .line 69
    invoke-direct {p0, p3}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->sp2px(I)I

    move-result p3

    iput p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->rangeUnitTextSize:I

    const/16 p3, 0xc

    .line 70
    invoke-direct {p0, p3}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->sp2px(I)I

    move-result p3

    iput p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->extraTextSize:I

    const/4 p3, 0x5

    .line 71
    invoke-direct {p0, p3}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->dp2px(I)I

    move-result p3

    iput p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->borderSize:I

    const/4 p3, 0x0

    .line 74
    iput p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mSection:I

    .line 76
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->extraList:Ljava/util/List;

    .line 77
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->values:Ljava/util/List;

    const/4 p3, 0x1

    .line 79
    iput-boolean p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->isAnimFinish:Z

    const v0, 0x435a2c3a    # 218.17276f

    .line 82
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->midleSarte:F

    const v0, 0x42cf5461

    .line 83
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->midleSweep:F

    const v0, 0x429c5874    # 78.17276f

    .line 85
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->fristSweep:F

    const v0, 0x43a0eb35

    .line 87
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->endSarte:F

    const v0, 0x429ab5c0

    .line 88
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->endSweep:F

    const-string v0, ""

    .line 94
    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mix:Ljava/lang/String;

    .line 95
    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->max:Ljava/lang/String;

    .line 114
    sget-object v0, Lcom/leaone/btcontrol/main/R$styleable;->CircleRangeView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 116
    invoke-static {}, Lcom/chipsea/btcontrol/newversion/utils/AngleUtils;->getAngle()Ljava/util/List;

    move-result-object v0

    .line 117
    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/utils/AngleUtils;->getCorlor(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->rangeColorArray:Ljava/util/List;

    .line 118
    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->rangeValueArray:Ljava/util/List;

    .line 119
    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->rangeTextArray:Ljava/util/List;

    .line 121
    sget v0, Lcom/leaone/btcontrol/main/R$styleable;->CircleRangeView_borderColor:I

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->borderColor:I

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->borderColor:I

    .line 122
    sget v0, Lcom/leaone/btcontrol/main/R$styleable;->CircleRangeView_cursorColor:I

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->cursorColor:I

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->cursorColor:I

    .line 123
    sget v0, Lcom/leaone/btcontrol/main/R$styleable;->CircleRangeView_extraTextColor:I

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->extraTextColor:I

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->extraTextColor:I

    .line 125
    sget v0, Lcom/leaone/btcontrol/main/R$styleable;->CircleRangeView_rangeTextSize:I

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->rangeTextSize:I

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->rangeTextSize:I

    .line 126
    sget v0, Lcom/leaone/btcontrol/main/R$styleable;->CircleRangeView_extraTextSize:I

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->extraTextSize:I

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->extraTextSize:I

    .line 128
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 130
    iget-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->rangeColorArray:Ljava/util/List;

    if-eqz p2, :cond_167

    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->rangeValueArray:Ljava/util/List;

    if-eqz v0, :cond_167

    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->rangeTextArray:Ljava/util/List;

    if-eqz v0, :cond_167

    .line 133
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->rangeValueArray:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne p2, v0, :cond_15f

    iget-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->rangeColorArray:Ljava/util/List;

    .line 134
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->rangeTextArray:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne p2, v0, :cond_15f

    iget-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->rangeValueArray:Ljava/util/List;

    .line 135
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->rangeTextArray:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne p2, v0, :cond_15f

    .line 139
    iget-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->rangeColorArray:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    iput p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mSection:I

    const/16 p2, 0xa

    .line 141
    invoke-direct {p0, p2}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->dp2px(I)I

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mSparkleWidth:I

    .line 142
    invoke-direct {p0, p2}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->dp2px(I)I

    move-result p2

    iput p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCalibrationWidth:I

    .line 144
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    .line 145
    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 146
    iget-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 148
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mRectFProgressArc:Landroid/graphics/RectF;

    .line 149
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mRectFCalibrationFArc:Landroid/graphics/RectF;

    .line 150
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mRectText:Landroid/graphics/Rect;

    const p2, 0x106000d

    .line 152
    iput p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mBackgroundColor:I

    .line 154
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    const-string p3, "fonts/DINCond-Medium.otf"

    invoke-static {p2, p3}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p2

    iput-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->tf:Landroid/graphics/Typeface;

    .line 155
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string p2, "fonts/DINCond-Black.otf"

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->tf_num:Landroid/graphics/Typeface;

    .line 156
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPath:Landroid/graphics/Path;

    return-void

    .line 136
    :cond_15f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "arrays must be equal length"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 131
    :cond_167
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "CircleRangeView : rangeColorArray\u3001 rangeValueArray\u3001rangeTextArray  must be not null "

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$002(Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;F)F
    .registers 2

    .line 42
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mAngleWhenAnim:F

    return p1
.end method

.method static synthetic access$102(Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;Z)Z
    .registers 2

    .line 42
    iput-boolean p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->isAnimFinish:Z

    return p1
.end method

.method private calculateAngleWithValue1(Ljava/lang/String;Ljava/util/List;)F
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)F"
        }
    .end annotation

    const/4 v0, 0x0

    .line 391
    :goto_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, -0x1

    if-ge v0, v1, :cond_18

    .line 392
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    goto :goto_19

    :cond_15
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_18
    const/4 v0, -0x1

    .line 399
    :goto_19
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->index:I

    const/4 v1, 0x1

    const/high16 v3, 0x3f800000    # 1.0f

    if-ne p1, v1, :cond_2b

    .line 400
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->fristSweep:F

    mul-float p1, p1, v3

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    :goto_28
    int-to-float p2, p2

    div-float/2addr p1, p2

    goto :goto_40

    :cond_2b
    const/4 v1, 0x2

    if-ne p1, v1, :cond_37

    .line 402
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->midleSweep:F

    mul-float p1, p1, v3

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    goto :goto_28

    .line 404
    :cond_37
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->endSweep:F

    mul-float p1, p1, v3

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    goto :goto_28

    :goto_40
    if-ne v0, v2, :cond_44

    const/4 p1, 0x0

    return p1

    :cond_44
    const/high16 p2, 0x40000000    # 2.0f

    if-nez v0, :cond_4a

    div-float/2addr p1, p2

    return p1

    :cond_4a
    int-to-float v0, v0

    mul-float v0, v0, p1

    div-float/2addr p1, p2

    add-float/2addr v0, p1

    return v0
.end method

.method private dp2px(I)I
    .registers 4

    int-to-float p1, p1

    .line 334
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    .line 333
    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method private getCoordinatePoint(FF)[F
    .registers 13

    const/4 v0, 0x2

    new-array v0, v0, [F

    float-to-double v1, p2

    .line 352
    invoke-static {v1, v2}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v1

    const/high16 v3, 0x42b40000    # 90.0f

    const/4 v4, 0x1

    const/4 v5, 0x0

    cmpg-float v6, p2, v3

    if-gez v6, :cond_2d

    .line 354
    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterX:F

    float-to-double v6, p2

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    float-to-double p1, p1

    mul-double v8, v8, p1

    add-double/2addr v6, v8

    double-to-float v3, v6

    aput v3, v0, v5

    .line 355
    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterY:F

    float-to-double v5, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    mul-double v1, v1, p1

    add-double/2addr v5, v1

    double-to-float p1, v5

    aput p1, v0, v4

    goto/16 :goto_d6

    :cond_2d
    cmpl-float v1, p2, v3

    if-nez v1, :cond_3c

    .line 357
    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterX:F

    aput p2, v0, v5

    .line 358
    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterY:F

    add-float/2addr p2, p1

    aput p2, v0, v4

    goto/16 :goto_d6

    :cond_3c
    const-wide v2, 0x4066800000000000L    # 180.0

    const-wide v6, 0x400921fb54442d18L    # Math.PI

    const/high16 v8, 0x43340000    # 180.0f

    if-lez v1, :cond_6f

    cmpg-float v1, p2, v8

    if-gez v1, :cond_6f

    sub-float/2addr v8, p2

    float-to-double v8, v8

    mul-double v8, v8, v6

    div-double/2addr v8, v2

    .line 361
    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterX:F

    float-to-double v1, p2

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    float-to-double p1, p1

    mul-double v6, v6, p1

    sub-double/2addr v1, v6

    double-to-float v1, v1

    aput v1, v0, v5

    .line 362
    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterY:F

    float-to-double v1, v1

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    mul-double v5, v5, p1

    add-double/2addr v1, v5

    double-to-float p1, v1

    aput p1, v0, v4

    goto :goto_d6

    :cond_6f
    cmpl-float v1, p2, v8

    if-nez v1, :cond_7d

    .line 364
    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterX:F

    sub-float/2addr p2, p1

    aput p2, v0, v5

    .line 365
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterY:F

    aput p1, v0, v4

    goto :goto_d6

    :cond_7d
    const/high16 v9, 0x43870000    # 270.0f

    if-lez v1, :cond_a6

    cmpg-float v1, p2, v9

    if-gez v1, :cond_a6

    sub-float/2addr p2, v8

    float-to-double v8, p2

    mul-double v8, v8, v6

    div-double/2addr v8, v2

    .line 368
    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterX:F

    float-to-double v1, p2

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    float-to-double p1, p1

    mul-double v6, v6, p1

    sub-double/2addr v1, v6

    double-to-float v1, v1

    aput v1, v0, v5

    .line 369
    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterY:F

    float-to-double v1, v1

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    mul-double v5, v5, p1

    sub-double/2addr v1, v5

    double-to-float p1, v1

    aput p1, v0, v4

    goto :goto_d6

    :cond_a6
    cmpl-float v1, p2, v9

    if-nez v1, :cond_b4

    .line 371
    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterX:F

    aput p2, v0, v5

    .line 372
    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterY:F

    sub-float/2addr p2, p1

    aput p2, v0, v4

    goto :goto_d6

    :cond_b4
    const/high16 v1, 0x43b40000    # 360.0f

    sub-float/2addr v1, p2

    float-to-double v8, v1

    mul-double v8, v8, v6

    div-double/2addr v8, v2

    .line 375
    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterX:F

    float-to-double v1, p2

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    float-to-double p1, p1

    mul-double v6, v6, p1

    add-double/2addr v1, v6

    double-to-float v1, v1

    aput v1, v0, v5

    .line 376
    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterY:F

    float-to-double v1, v1

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    mul-double v5, v5, p1

    sub-double/2addr v1, v5

    double-to-float p1, v1

    aput p1, v0, v4

    :goto_d6
    return-object v0
.end method

.method private sp2px(I)I
    .registers 4

    int-to-float p1, p1

    .line 339
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x2

    .line 338
    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    .line 203
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 206
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mBackgroundColor:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 211
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 212
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 213
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCalibrationWidth:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 214
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    const/16 v6, 0x50

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 215
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->borderColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 216
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mRectFProgressArc:Landroid/graphics/RectF;

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mStartAngle:I

    const/4 v7, 0x1

    add-int/2addr v0, v7

    int-to-float v2, v0

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mSweepAngle:I

    const/4 v8, 0x2

    sub-int/2addr v0, v8

    int-to-float v3, v0

    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 223
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    const/16 v9, 0xff

    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 224
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    const/4 v10, -0x1

    invoke-virtual {v0, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 225
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 226
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 229
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 231
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->currentValue:Ljava/lang/String;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->values:Ljava/util/List;

    invoke-direct {p0, v0, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->calculateAngleWithValue1(Ljava/lang/String;Ljava/util/List;)F

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->useAngles:F

    .line 235
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->currentValue:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    float-to-double v0, v0

    const-wide v2, 0x4032800000000000L    # 18.5

    const/high16 v4, 0x40000000    # 2.0f

    cmpg-double v5, v0, v2

    if-gtz v5, :cond_95

    .line 236
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->midleSweep:F

    div-float/2addr v0, v4

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->fristSweep:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->useAngles:F

    sub-float/2addr v0, v1

    neg-float v0, v0

    .line 237
    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterX:F

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterY:F

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    goto :goto_e8

    .line 238
    :cond_95
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->currentValue:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    float-to-double v0, v0

    cmpl-double v5, v0, v2

    if-lez v5, :cond_db

    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->currentValue:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    float-to-double v0, v0

    const-wide v2, 0x4037e66666666666L    # 23.9

    cmpg-double v5, v0, v2

    if-gtz v5, :cond_db

    .line 239
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->useAngles:F

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->midleSweep:F

    div-float v2, v1, v4

    cmpg-float v2, v0, v2

    if-gtz v2, :cond_d1

    div-float/2addr v1, v4

    .line 240
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->fristSweep:F

    add-float/2addr v1, v2

    add-float/2addr v2, v0

    sub-float/2addr v1, v2

    neg-float v0, v1

    .line 241
    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterX:F

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterY:F

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    goto :goto_e8

    :cond_d1
    div-float/2addr v1, v4

    sub-float/2addr v0, v1

    .line 244
    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterX:F

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterY:F

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    goto :goto_e8

    .line 247
    :cond_db
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->midleSweep:F

    div-float/2addr v0, v4

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->useAngles:F

    add-float/2addr v0, v1

    .line 248
    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterX:F

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterY:F

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 252
    :goto_e8
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 253
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPath:Landroid/graphics/Path;

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterX:F

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mSparkleWidth:I

    mul-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 255
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPath:Landroid/graphics/Path;

    invoke-direct {p0, v8}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->dp2px(I)I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    const/16 v2, 0xb

    invoke-direct {p0, v2}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->dp2px(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->rLineTo(FF)V

    .line 257
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPath:Landroid/graphics/Path;

    const/4 v1, 0x6

    invoke-direct {p0, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->dp2px(I)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, -0x40000000    # -2.0f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->rLineTo(FF)V

    .line 258
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 259
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 260
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->dp2px(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 261
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->SQUARE:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 262
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 264
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterX:F

    invoke-direct {p0, v7}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->dp2px(I)I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, v0

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCalibrationWidth:I

    mul-int/lit8 v2, v0, 0x3

    int-to-float v2, v2

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterX:F

    const/high16 v4, 0x40800000    # 4.0f

    add-float/2addr v3, v4

    mul-int/lit8 v0, v0, 0x3

    add-int/lit8 v0, v0, 0xc

    int-to-float v4, v0

    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 266
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 270
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 272
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mRadius:I

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mSparkleWidth:I

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    int-to-float v0, v0

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->endSarte:F

    invoke-direct {p0, v0, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->getCoordinatePoint(FF)[F

    move-result-object v0

    const/4 v1, 0x0

    .line 273
    aget v2, v0, v1

    .line 274
    aget v0, v0, v7

    .line 275
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    const/16 v4, 0xa0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 276
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    iget v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->extraTextColor:I

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 277
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    iget v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->extraTextSize:I

    int-to-float v5, v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 278
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->tf:Landroid/graphics/Typeface;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 279
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->max:Ljava/lang/String;

    iget v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->extraTextSize:I

    int-to-float v11, v5

    add-float/2addr v2, v11

    int-to-float v11, v5

    add-float/2addr v2, v11

    int-to-float v5, v5

    sub-float/2addr v0, v5

    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v2, v0, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 282
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mRadius:I

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mSparkleWidth:I

    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v0, v2

    int-to-float v0, v0

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->midleSarte:F

    invoke-direct {p0, v0, v2}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->getCoordinatePoint(FF)[F

    move-result-object v0

    .line 284
    aget v1, v0, v1

    .line 285
    aget v0, v0, v7

    .line 286
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 287
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->extraTextColor:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 288
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->extraTextSize:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 289
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->tf:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 290
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mix:Ljava/lang/String;

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->extraTextSize:I

    int-to-float v4, v3

    sub-float/2addr v1, v4

    int-to-float v4, v3

    sub-float/2addr v1, v4

    int-to-float v3, v3

    sub-float/2addr v0, v3

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v0, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 293
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->SQUARE:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 294
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 295
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCalibrationWidth:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 296
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 297
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 299
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mRectFProgressArc:Landroid/graphics/RectF;

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->midleSarte:F

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->midleSweep:F

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 303
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 304
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 305
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 306
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 311
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->rangeColorArray:Ljava/util/List;

    if-eqz v0, :cond_28b

    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->rangeValueArray:Ljava/util/List;

    if-eqz v0, :cond_28b

    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->rangeTextArray:Ljava/util/List;

    if-eqz v0, :cond_28b

    .line 313
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->currentValue:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_28b

    .line 315
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    const-string v1, "#ffffff"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 316
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 318
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->rangeTextSize:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 319
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->tf_num:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 320
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->weight:Ljava/lang/String;

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterX:F

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterY:F

    const/4 v3, 0x5

    invoke-direct {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->dp2px(I)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 321
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->rangeUnitTextSize:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 322
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->tf:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 324
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->unit:Ljava/lang/String;

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterX:F

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterY:F

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->rangeTextSize:I

    div-int/2addr v3, v8

    int-to-float v3, v3

    add-float/2addr v2, v3

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_28b
    return-void
.end method

.method protected onMeasure(II)V
    .registers 8

    .line 162
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 165
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->getPaddingLeft()I

    move-result p2

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->getPaddingTop()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 166
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->getPaddingRight()I

    move-result v0

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->getPaddingBottom()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 164
    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPadding:I

    .line 168
    invoke-virtual {p0, p2, p2, p2, p2}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->setPadding(IIII)V

    .line 170
    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPadding:I

    int-to-float p2, p2

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mSparkleWidth:I

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    add-float/2addr p2, v0

    const/16 v0, 0xc

    invoke-direct {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->dp2px(I)I

    move-result v0

    int-to-float v0, v0

    add-float/2addr p2, v0

    iput p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mLength1:F

    const/16 p2, 0xdc

    .line 172
    invoke-direct {p0, p2}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->dp2px(I)I

    move-result p2

    invoke-static {p2, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->resolveSize(II)I

    move-result p1

    .line 173
    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPadding:I

    mul-int/lit8 p2, p2, 0x2

    sub-int p2, p1, p2

    div-int/lit8 p2, p2, 0x2

    iput p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mRadius:I

    const/16 p2, 0x1e

    .line 175
    invoke-direct {p0, p2}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->dp2px(I)I

    move-result p2

    sub-int p2, p1, p2

    invoke-virtual {p0, p1, p2}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->setMeasuredDimension(II)V

    .line 177
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->getMeasuredWidth()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v1

    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterY:F

    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCenterX:F

    .line 179
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mRectFProgressArc:Landroid/graphics/RectF;

    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPadding:I

    int-to-float v0, p2

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mSparkleWidth:I

    int-to-float v3, v2

    div-float/2addr v3, v1

    add-float/2addr v0, v3

    int-to-float p2, p2

    int-to-float v2, v2

    div-float/2addr v2, v1

    add-float/2addr p2, v2

    .line 182
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->getMeasuredWidth()I

    move-result v2

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPadding:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mSparkleWidth:I

    int-to-float v3, v3

    div-float/2addr v3, v1

    sub-float/2addr v2, v3

    .line 183
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->getMeasuredWidth()I

    move-result v3

    iget v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPadding:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    iget v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mSparkleWidth:I

    int-to-float v4, v4

    div-float/2addr v4, v1

    sub-float/2addr v3, v4

    .line 179
    invoke-virtual {p1, v0, p2, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 185
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mRectFCalibrationFArc:Landroid/graphics/RectF;

    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mLength1:F

    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCalibrationWidth:I

    int-to-float v2, v0

    div-float/2addr v2, v1

    add-float/2addr v2, p2

    int-to-float v0, v0

    div-float/2addr v0, v1

    add-float/2addr p2, v0

    .line 188
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->getMeasuredWidth()I

    move-result v0

    int-to-float v0, v0

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mLength1:F

    sub-float/2addr v0, v3

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCalibrationWidth:I

    int-to-float v3, v3

    div-float/2addr v3, v1

    sub-float/2addr v0, v3

    .line 189
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->getMeasuredWidth()I

    move-result v3

    int-to-float v3, v3

    iget v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mLength1:F

    sub-float/2addr v3, v4

    iget v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mCalibrationWidth:I

    int-to-float v4, v4

    div-float/2addr v4, v1

    sub-float/2addr v3, v4

    .line 185
    invoke-virtual {p1, v2, p2, v0, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 192
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    const/16 p2, 0xa

    invoke-direct {p0, p2}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->sp2px(I)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 193
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mPaint:Landroid/graphics/Paint;

    iget-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mRectText:Landroid/graphics/Rect;

    const-string v0, "0"

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    return-void
.end method

.method public setValueWithAnim(Ljava/lang/String;Ljava/util/List;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 428
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->currentValue:Ljava/lang/String;

    .line 429
    iput-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->values:Ljava/util/List;

    .line 430
    iput p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->index:I

    .line 431
    iput-object p4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->weight:Ljava/lang/String;

    .line 432
    iput-object p5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->unit:Ljava/lang/String;

    .line 433
    iput-object p6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mix:Ljava/lang/String;

    .line 434
    iput-object p7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->max:Ljava/lang/String;

    .line 437
    invoke-direct {p0, p1, p2}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->calculateAngleWithValue1(Ljava/lang/String;Ljava/util/List;)F

    move-result p1

    const/4 p2, 0x0

    const/4 p4, 0x2

    const/4 p5, 0x1

    if-ne p3, p5, :cond_27

    new-array p3, p4, [F

    .line 442
    iget p4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mStartAngle:I

    int-to-float p6, p4

    aput p6, p3, p2

    int-to-float p4, p4

    add-float/2addr p4, p1

    aput p4, p3, p5

    invoke-static {p3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    goto :goto_4a

    :cond_27
    if-ne p3, p4, :cond_3a

    new-array p3, p4, [F

    .line 444
    iget p4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mStartAngle:I

    int-to-float p4, p4

    aput p4, p3, p2

    iget p4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->midleSarte:F

    add-float/2addr p4, p1

    aput p4, p3, p5

    invoke-static {p3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    goto :goto_4a

    :cond_3a
    new-array p3, p4, [F

    .line 446
    iget p4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->mStartAngle:I

    int-to-float p4, p4

    aput p4, p3, p2

    iget p4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->endSarte:F

    add-float/2addr p4, p1

    aput p4, p3, p5

    invoke-static {p3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 449
    :goto_4a
    new-instance p3, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView$1;

    invoke-direct {p3, p0}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView$1;-><init>(Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;)V

    invoke-virtual {p1, p3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    const-wide/16 p3, 0x5dc

    .line 460
    new-instance p6, Landroid/animation/AnimatorSet;

    invoke-direct {p6}, Landroid/animation/AnimatorSet;-><init>()V

    .line 462
    invoke-virtual {p6, p3, p4}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    move-result-object p3

    new-array p4, p5, [Landroid/animation/Animator;

    aput-object p1, p4, p2

    .line 463
    invoke-virtual {p3, p4}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 464
    new-instance p1, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView$2;

    invoke-direct {p1, p0}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView$2;-><init>(Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;)V

    invoke-virtual {p6, p1}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 483
    invoke-virtual {p6}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method
