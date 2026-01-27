.class public Lcom/chipsea/view/button/ThreeSwitchButton;
.super Landroid/view/View;
.source "ThreeSwitchButton.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# static fields
.field public static final STATE_LEFT:I = 0x0

.field public static final STATE_MIDDLE:I = 0x1

.field public static final STATE_RIGHT:I = 0x2


# instance fields
.field private bg_m:Landroid/graphics/Bitmap;

.field private context:Landroid/content/Context;

.field private downX:F

.field private listener:Lcom/chipsea/code/listener/OnChangedListener;

.field private nowStatus:I

.field private nowX:F

.field private onSlip:Z

.field private slipper_btn:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 31
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 25
    iput v0, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->nowStatus:I

    .line 27
    iput-boolean v0, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->onSlip:Z

    .line 32
    iput-object p1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->context:Landroid/content/Context;

    .line 33
    invoke-virtual {p0}, Lcom/chipsea/view/button/ThreeSwitchButton;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 37
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 25
    iput p2, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->nowStatus:I

    .line 27
    iput-boolean p2, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->onSlip:Z

    .line 38
    iput-object p1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->context:Landroid/content/Context;

    .line 39
    invoke-virtual {p0}, Lcom/chipsea/view/button/ThreeSwitchButton;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 43
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 25
    iput p2, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->nowStatus:I

    .line 27
    iput-boolean p2, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->onSlip:Z

    .line 44
    iput-object p1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->context:Landroid/content/Context;

    .line 45
    invoke-virtual {p0}, Lcom/chipsea/view/button/ThreeSwitchButton;->init()V

    return-void
.end method

.method private getFontSize(Landroid/content/Context;I)I
    .registers 5

    .line 56
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    const-string v1, "window"

    .line 58
    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    .line 59
    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 60
    iget p1, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float p2, p2

    int-to-float p1, p1

    mul-float p2, p2, p1

    const/high16 p1, 0x44a00000    # 1280.0f

    div-float/2addr p2, p1

    float-to-int p1, p2

    return p1
.end method


# virtual methods
.method public init()V
    .registers 3

    .line 67
    invoke-virtual {p0}, Lcom/chipsea/view/button/ThreeSwitchButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/view_library/R$mipmap;->three_switch_bar:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->bg_m:Landroid/graphics/Bitmap;

    .line 68
    invoke-virtual {p0}, Lcom/chipsea/view/button/ThreeSwitchButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/view_library/R$mipmap;->three_switch_button:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->slipper_btn:Landroid/graphics/Bitmap;

    .line 69
    invoke-virtual {p0, p0}, Lcom/chipsea/view/button/ThreeSwitchButton;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 8

    .line 73
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 74
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 76
    iget-object v1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->bg_m:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->slipper_btn:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    const/4 v3, 0x2

    div-int/2addr v2, v3

    add-int/lit8 v2, v2, 0xa

    int-to-float v2, v2

    const/4 v4, 0x0

    invoke-virtual {p1, v1, v4, v2, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 77
    iget-boolean v1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->onSlip:Z

    if-eqz v1, :cond_45

    .line 78
    iget v1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->nowX:F

    iget-object v2, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->bg_m:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_39

    .line 79
    iget-object v1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->bg_m:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->slipper_btn:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    goto :goto_86

    .line 81
    :cond_39
    iget v1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->nowX:F

    iget-object v2, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->slipper_btn:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    div-int/2addr v2, v3

    int-to-float v2, v2

    sub-float/2addr v1, v2

    goto :goto_86

    .line 83
    :cond_45
    iget v1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->nowStatus:I

    if-ne v1, v3, :cond_5f

    .line 84
    iget-object v1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->bg_m:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->slipper_btn:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    .line 85
    iget-object v2, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->listener:Lcom/chipsea/code/listener/OnChangedListener;

    if-eqz v2, :cond_86

    .line 86
    invoke-interface {v2, p0, v3}, Lcom/chipsea/code/listener/OnChangedListener;->OnChanged(Landroid/view/View;I)V

    goto :goto_86

    :cond_5f
    if-nez v1, :cond_6a

    .line 90
    iget-object v1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->listener:Lcom/chipsea/code/listener/OnChangedListener;

    if-eqz v1, :cond_85

    const/4 v2, 0x0

    .line 91
    invoke-interface {v1, p0, v2}, Lcom/chipsea/code/listener/OnChangedListener;->OnChanged(Landroid/view/View;I)V

    goto :goto_85

    :cond_6a
    const/4 v2, 0x1

    if-ne v1, v2, :cond_85

    .line 94
    iget-object v1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->bg_m:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    div-int/2addr v1, v3

    iget-object v5, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->slipper_btn:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    div-int/2addr v5, v3

    sub-int/2addr v1, v5

    int-to-float v1, v1

    .line 95
    iget-object v3, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->listener:Lcom/chipsea/code/listener/OnChangedListener;

    if-eqz v3, :cond_86

    .line 96
    invoke-interface {v3, p0, v2}, Lcom/chipsea/code/listener/OnChangedListener;->OnChanged(Landroid/view/View;I)V

    goto :goto_86

    :cond_85
    :goto_85
    const/4 v1, 0x0

    :cond_86
    :goto_86
    cmpg-float v2, v1, v4

    if-gez v2, :cond_8b

    goto :goto_ad

    .line 103
    :cond_8b
    iget-object v2, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->bg_m:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->slipper_btn:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    cmpl-float v2, v1, v2

    if-lez v2, :cond_ac

    .line 104
    iget-object v1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->bg_m:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->slipper_btn:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v4, v1

    goto :goto_ad

    :cond_ac
    move v4, v1

    .line 108
    :goto_ad
    iget-object v1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->slipper_btn:Landroid/graphics/Bitmap;

    const/high16 v2, 0x41300000    # 11.0f

    invoke-virtual {p1, v1, v4, v2, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onMeasure(II)V
    .registers 4

    .line 112
    iget-object p1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->bg_m:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    .line 113
    iget-object p2, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->slipper_btn:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    .line 114
    iget-object v0, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->slipper_btn:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    mul-int/lit8 v0, v0, 0x3

    if-ge p1, v0, :cond_1e

    .line 115
    iget-object p1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->slipper_btn:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    mul-int/lit8 p1, p1, 0x3

    :cond_1e
    add-int/lit8 p2, p2, 0x14

    .line 117
    invoke-virtual {p0, p1, p2}, Lcom/chipsea/view/button/ThreeSwitchButton;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 7

    .line 121
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_6b

    const/4 v2, 0x2

    if-eq p1, v1, :cond_17

    if-eq p1, v2, :cond_f

    goto/16 :goto_92

    .line 134
    :cond_f
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->nowX:F

    goto/16 :goto_92

    .line 138
    :cond_17
    iput-boolean v0, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->onSlip:Z

    .line 139
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget-object v3, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->bg_m:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    div-int/lit8 v3, v3, 0x3

    int-to-float v3, v3

    cmpl-float p1, p1, v3

    if-ltz p1, :cond_3f

    .line 140
    iput v2, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->nowStatus:I

    .line 141
    iget-object p1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->bg_m:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    iget-object p2, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->slipper_btn:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    sub-int/2addr p1, p2

    int-to-float p1, p1

    iput p1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->nowX:F

    goto :goto_92

    .line 142
    :cond_3f
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget-object p2, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->bg_m:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    div-int/lit8 p2, p2, 0x3

    int-to-float p2, p2

    cmpg-float p1, p1, p2

    if-gtz p1, :cond_56

    .line 143
    iput v0, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->nowStatus:I

    const/4 p1, 0x0

    .line 144
    iput p1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->nowX:F

    goto :goto_92

    .line 146
    :cond_56
    iput v1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->nowStatus:I

    .line 147
    iget-object p1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->bg_m:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    div-int/2addr p1, v2

    iget-object p2, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->slipper_btn:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    div-int/2addr p2, v2

    sub-int/2addr p1, p2

    int-to-float p1, p1

    iput p1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->nowX:F

    goto :goto_92

    .line 123
    :cond_6b
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget-object v2, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->bg_m:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    cmpl-float p1, p1, v2

    if-gtz p1, :cond_96

    .line 124
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0}, Lcom/chipsea/view/button/ThreeSwitchButton;->getMeasuredHeight()I

    move-result v2

    int-to-float v2, v2

    cmpl-float p1, p1, v2

    if-lez p1, :cond_88

    goto :goto_96

    .line 127
    :cond_88
    iput-boolean v1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->onSlip:Z

    .line 128
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->downX:F

    .line 129
    iput p1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->nowX:F

    .line 153
    :goto_92
    invoke-virtual {p0}, Lcom/chipsea/view/button/ThreeSwitchButton;->invalidate()V

    return v1

    :cond_96
    :goto_96
    return v0
.end method

.method public setChecked(I)V
    .registers 4

    const/4 v0, 0x2

    if-ne p1, v0, :cond_14

    .line 159
    iget-object v0, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->bg_m:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->slipper_btn:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    iput v0, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->nowX:F

    goto :goto_27

    :cond_14
    if-nez p1, :cond_1a

    const/4 v0, 0x0

    .line 161
    iput v0, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->nowX:F

    goto :goto_27

    :cond_1a
    const/4 v1, 0x1

    if-ne p1, v1, :cond_27

    .line 163
    iget-object v1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->bg_m:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    div-int/2addr v1, v0

    int-to-float v0, v1

    iput v0, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->nowX:F

    .line 165
    :cond_27
    :goto_27
    iput p1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->nowStatus:I

    .line 166
    invoke-virtual {p0}, Lcom/chipsea/view/button/ThreeSwitchButton;->invalidate()V

    return-void
.end method

.method public setOnChangedListener(Lcom/chipsea/code/listener/OnChangedListener;)V
    .registers 2

    .line 170
    iput-object p1, p0, Lcom/chipsea/view/button/ThreeSwitchButton;->listener:Lcom/chipsea/code/listener/OnChangedListener;

    return-void
.end method
