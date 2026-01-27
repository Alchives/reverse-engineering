.class public Lcom/chipsea/view/wheel/WheelView;
.super Lcom/chipsea/view/wheel/TosGallery;
.source "WheelView.java"


# instance fields
.field private final SHADOWS_COLORS:[I

.field private mBottomShadow:Landroid/graphics/drawable/GradientDrawable;

.field private mSelectorBound:Landroid/graphics/Rect;

.field private mSelectorDrawable:Landroid/graphics/drawable/Drawable;

.field private mTopShadow:Landroid/graphics/drawable/GradientDrawable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 52
    invoke-direct {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 23
    iput-object v0, p0, Lcom/chipsea/view/wheel/WheelView;->mSelectorDrawable:Landroid/graphics/drawable/Drawable;

    .line 28
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lcom/chipsea/view/wheel/WheelView;->mSelectorBound:Landroid/graphics/Rect;

    .line 33
    iput-object v0, p0, Lcom/chipsea/view/wheel/WheelView;->mTopShadow:Landroid/graphics/drawable/GradientDrawable;

    .line 38
    iput-object v0, p0, Lcom/chipsea/view/wheel/WheelView;->mBottomShadow:Landroid/graphics/drawable/GradientDrawable;

    const/16 v0, 0x8

    new-array v0, v0, [I

    .line 43
    fill-array-data v0, :array_1e

    iput-object v0, p0, Lcom/chipsea/view/wheel/WheelView;->SHADOWS_COLORS:[I

    .line 54
    invoke-direct {p0, p1}, Lcom/chipsea/view/wheel/WheelView;->initialize(Landroid/content/Context;)V

    return-void

    :array_1e
    .array-data 4
        -0x18000001
        -0x1e000001
        -0x3c000001    # -511.99997f
        -0x4f000001
        -0x7f000001
        0x60ffffff
        0x30ffffff
        0x10ffffff
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 7

    .line 64
    invoke-direct {p0, p1, p2}, Lcom/chipsea/view/wheel/TosGallery;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 23
    iput-object v0, p0, Lcom/chipsea/view/wheel/WheelView;->mSelectorDrawable:Landroid/graphics/drawable/Drawable;

    .line 28
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lcom/chipsea/view/wheel/WheelView;->mSelectorBound:Landroid/graphics/Rect;

    .line 33
    iput-object v0, p0, Lcom/chipsea/view/wheel/WheelView;->mTopShadow:Landroid/graphics/drawable/GradientDrawable;

    .line 38
    iput-object v0, p0, Lcom/chipsea/view/wheel/WheelView;->mBottomShadow:Landroid/graphics/drawable/GradientDrawable;

    const/16 v0, 0x8

    new-array v0, v0, [I

    .line 43
    fill-array-data v0, :array_3c

    iput-object v0, p0, Lcom/chipsea/view/wheel/WheelView;->SHADOWS_COLORS:[I

    .line 65
    sget-object v0, Lcom/leaone/btcontrol/view_library/R$styleable;->Wheel:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 67
    sget v0, Lcom/leaone/btcontrol/view_library/R$styleable;->Wheel_ShadowsColor:I

    const/4 v1, -0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    const/4 v1, 0x0

    .line 69
    :goto_28
    iget-object v2, p0, Lcom/chipsea/view/wheel/WheelView;->SHADOWS_COLORS:[I

    array-length v3, v2

    if-ge v1, v3, :cond_35

    .line 70
    aget v3, v2, v1

    and-int/2addr v3, v0

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 72
    :cond_35
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 73
    invoke-direct {p0, p1}, Lcom/chipsea/view/wheel/WheelView;->initialize(Landroid/content/Context;)V

    return-void

    :array_3c
    .array-data 4
        -0x18000001
        -0x1e000001
        -0x3c000001    # -511.99997f
        -0x4f000001
        -0x7f000001
        0x60ffffff
        0x30ffffff
        0x10ffffff
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 84
    invoke-direct {p0, p1, p2, p3}, Lcom/chipsea/view/wheel/TosGallery;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 23
    iput-object p2, p0, Lcom/chipsea/view/wheel/WheelView;->mSelectorDrawable:Landroid/graphics/drawable/Drawable;

    .line 28
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    iput-object p3, p0, Lcom/chipsea/view/wheel/WheelView;->mSelectorBound:Landroid/graphics/Rect;

    .line 33
    iput-object p2, p0, Lcom/chipsea/view/wheel/WheelView;->mTopShadow:Landroid/graphics/drawable/GradientDrawable;

    .line 38
    iput-object p2, p0, Lcom/chipsea/view/wheel/WheelView;->mBottomShadow:Landroid/graphics/drawable/GradientDrawable;

    const/16 p2, 0x8

    new-array p2, p2, [I

    .line 43
    fill-array-data p2, :array_1e

    iput-object p2, p0, Lcom/chipsea/view/wheel/WheelView;->SHADOWS_COLORS:[I

    .line 85
    invoke-direct {p0, p1}, Lcom/chipsea/view/wheel/WheelView;->initialize(Landroid/content/Context;)V

    return-void

    :array_1e
    .array-data 4
        -0x18000001
        -0x1e000001
        -0x3c000001    # -511.99997f
        -0x4f000001
        -0x7f000001
        0x60ffffff
        0x30ffffff
        0x10ffffff
    .end array-data
.end method

.method private drawCenterRect(Landroid/graphics/Canvas;)V
    .registers 4

    .line 183
    iget-object v0, p0, Lcom/chipsea/view/wheel/WheelView;->mSelectorDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_e

    .line 184
    iget-object v1, p0, Lcom/chipsea/view/wheel/WheelView;->mSelectorBound:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 185
    iget-object v0, p0, Lcom/chipsea/view/wheel/WheelView;->mSelectorDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_e
    return-void
.end method

.method private drawShadows(Landroid/graphics/Canvas;)V
    .registers 7

    .line 195
    iget-object v0, p0, Lcom/chipsea/view/wheel/WheelView;->mSelectorBound:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-double v0, v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    mul-double v0, v0, v2

    double-to-int v0, v0

    .line 196
    iget-object v1, p0, Lcom/chipsea/view/wheel/WheelView;->mTopShadow:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/WheelView;->getWidth()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v3, v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    .line 197
    iget-object v1, p0, Lcom/chipsea/view/wheel/WheelView;->mTopShadow:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 199
    iget-object v1, p0, Lcom/chipsea/view/wheel/WheelView;->mBottomShadow:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/WheelView;->getHeight()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/WheelView;->getWidth()I

    move-result v0

    .line 200
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/WheelView;->getHeight()I

    move-result v4

    .line 199
    invoke-virtual {v1, v3, v2, v0, v4}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    .line 201
    iget-object v0, p0, Lcom/chipsea/view/wheel/WheelView;->mBottomShadow:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method private initialize(Landroid/content/Context;)V
    .registers 5

    const/4 p1, 0x0

    .line 94
    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/WheelView;->setVerticalScrollBarEnabled(Z)V

    const/4 v0, 0x1

    .line 95
    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/WheelView;->setSlotInCenter(Z)V

    const/4 v1, 0x2

    .line 96
    invoke-virtual {p0, v1}, Lcom/chipsea/view/wheel/WheelView;->setOrientation(I)V

    .line 97
    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/WheelView;->setGravity(I)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 98
    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/WheelView;->setUnselectedAlpha(F)V

    .line 101
    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/WheelView;->setWillNotDraw(Z)V

    .line 104
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/WheelView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/view_library/R$drawable;->wheel_val:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/view/wheel/WheelView;->mSelectorDrawable:Landroid/graphics/drawable/Drawable;

    .line 106
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    iget-object v2, p0, Lcom/chipsea/view/wheel/WheelView;->SHADOWS_COLORS:[I

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    iput-object v0, p0, Lcom/chipsea/view/wheel/WheelView;->mTopShadow:Landroid/graphics/drawable/GradientDrawable;

    .line 108
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;

    iget-object v2, p0, Lcom/chipsea/view/wheel/WheelView;->SHADOWS_COLORS:[I

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    iput-object v0, p0, Lcom/chipsea/view/wheel/WheelView;->mBottomShadow:Landroid/graphics/drawable/GradientDrawable;

    .line 112
    sget v0, Lcom/leaone/btcontrol/view_library/R$drawable;->wheel_bg:I

    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/WheelView;->setBackgroundResource(I)V

    .line 115
    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/WheelView;->setSoundEffectsEnabled(Z)V

    return-void
.end method


# virtual methods
.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 2

    .line 125
    invoke-super {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 131
    invoke-direct {p0, p1}, Lcom/chipsea/view/wheel/WheelView;->drawCenterRect(Landroid/graphics/Canvas;)V

    .line 133
    invoke-direct {p0, p1}, Lcom/chipsea/view/wheel/WheelView;->drawShadows(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 7

    .line 154
    invoke-super/range {p0 .. p5}, Lcom/chipsea/view/wheel/TosGallery;->onLayout(ZIIII)V

    .line 156
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/WheelView;->getCenterOfGallery()I

    move-result p1

    const/4 p2, 0x0

    .line 157
    invoke-virtual {p0, p2}, Lcom/chipsea/view/wheel/WheelView;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_13

    .line 159
    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    goto :goto_15

    :cond_13
    const/16 p2, 0x32

    .line 160
    :goto_15
    div-int/lit8 p3, p2, 0x2

    sub-int/2addr p1, p3

    add-int/2addr p2, p1

    .line 163
    iget-object p3, p0, Lcom/chipsea/view/wheel/WheelView;->mSelectorBound:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/WheelView;->getPaddingLeft()I

    move-result p4

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/WheelView;->getWidth()I

    move-result p5

    .line 164
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/WheelView;->getPaddingRight()I

    move-result v0

    sub-int/2addr p5, v0

    .line 163
    invoke-virtual {p3, p4, p1, p5, p2}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method protected selectionChanged()V
    .registers 2

    .line 172
    invoke-super {p0}, Lcom/chipsea/view/wheel/TosGallery;->selectionChanged()V

    const/4 v0, 0x0

    .line 174
    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/WheelView;->playSoundEffect(I)V

    return-void
.end method

.method public setOrientation(I)V
    .registers 3

    const/4 v0, 0x1

    if-eq v0, p1, :cond_7

    .line 146
    invoke-super {p0, p1}, Lcom/chipsea/view/wheel/TosGallery;->setOrientation(I)V

    return-void

    .line 142
    :cond_7
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "The orientation must be VERTICAL"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
