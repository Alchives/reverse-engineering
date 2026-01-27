.class public Lcom/chipsea/view/button/SwitchButton;
.super Landroid/view/View;
.source "SwitchButton.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/view/button/SwitchButton$OnChangedListener;
    }
.end annotation


# instance fields
.field private bg_off:Landroid/graphics/Bitmap;

.field private bg_on:Landroid/graphics/Bitmap;

.field private downX:F

.field private listener:Lcom/chipsea/view/button/SwitchButton$OnChangedListener;

.field private nowStatus:Z

.field private nowX:F

.field private onSlip:Z

.field private slipper_btn:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 43
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 30
    iput-boolean p1, p0, Lcom/chipsea/view/button/SwitchButton;->onSlip:Z

    .line 35
    iput-boolean p1, p0, Lcom/chipsea/view/button/SwitchButton;->nowStatus:Z

    .line 44
    invoke-virtual {p0}, Lcom/chipsea/view/button/SwitchButton;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 48
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 30
    iput-boolean p1, p0, Lcom/chipsea/view/button/SwitchButton;->onSlip:Z

    .line 35
    iput-boolean p1, p0, Lcom/chipsea/view/button/SwitchButton;->nowStatus:Z

    .line 49
    invoke-virtual {p0}, Lcom/chipsea/view/button/SwitchButton;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 53
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 30
    iput-boolean p1, p0, Lcom/chipsea/view/button/SwitchButton;->onSlip:Z

    .line 35
    iput-boolean p1, p0, Lcom/chipsea/view/button/SwitchButton;->nowStatus:Z

    .line 54
    invoke-virtual {p0}, Lcom/chipsea/view/button/SwitchButton;->init()V

    return-void
.end method

.method private getFontSize(Landroid/content/Context;I)I
    .registers 5

    .line 194
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    const-string v1, "window"

    .line 196
    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    .line 197
    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 198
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

    .line 59
    invoke-virtual {p0}, Lcom/chipsea/view/button/SwitchButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/view_library/R$mipmap;->remind_switch_on:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/view/button/SwitchButton;->bg_on:Landroid/graphics/Bitmap;

    .line 61
    invoke-virtual {p0}, Lcom/chipsea/view/button/SwitchButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/view_library/R$mipmap;->remind_switch_off:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/view/button/SwitchButton;->bg_off:Landroid/graphics/Bitmap;

    .line 63
    invoke-virtual {p0}, Lcom/chipsea/view/button/SwitchButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/view_library/R$mipmap;->remind_switch_thumb:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/view/button/SwitchButton;->slipper_btn:Landroid/graphics/Bitmap;

    .line 65
    invoke-virtual {p0, p0}, Lcom/chipsea/view/button/SwitchButton;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 7

    .line 76
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 77
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 78
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    .line 80
    iget-object v2, p0, Lcom/chipsea/view/button/SwitchButton;->bg_off:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v2, v0, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 81
    iget-boolean v2, p0, Lcom/chipsea/view/button/SwitchButton;->onSlip:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_42

    .line 82
    iget v0, p0, Lcom/chipsea/view/button/SwitchButton;->nowX:F

    iget-object v2, p0, Lcom/chipsea/view/button/SwitchButton;->bg_on:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_35

    .line 83
    iget-object v0, p0, Lcom/chipsea/view/button/SwitchButton;->bg_on:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iget-object v2, p0, Lcom/chipsea/view/button/SwitchButton;->slipper_btn:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v0, v2

    int-to-float v0, v0

    goto :goto_73

    .line 85
    :cond_35
    iget v0, p0, Lcom/chipsea/view/button/SwitchButton;->nowX:F

    iget-object v2, p0, Lcom/chipsea/view/button/SwitchButton;->slipper_btn:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    sub-float/2addr v0, v2

    goto :goto_73

    .line 87
    :cond_42
    iget-boolean v2, p0, Lcom/chipsea/view/button/SwitchButton;->nowStatus:Z

    if-eqz v2, :cond_64

    .line 88
    iget-object v2, p0, Lcom/chipsea/view/button/SwitchButton;->bg_on:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget-object v4, p0, Lcom/chipsea/view/button/SwitchButton;->slipper_btn:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    sub-int/2addr v2, v4

    int-to-float v2, v2

    .line 89
    iget-object v4, p0, Lcom/chipsea/view/button/SwitchButton;->bg_on:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v4, v0, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 90
    iget-object v0, p0, Lcom/chipsea/view/button/SwitchButton;->listener:Lcom/chipsea/view/button/SwitchButton$OnChangedListener;

    if-eqz v0, :cond_62

    .line 91
    iget-boolean v4, p0, Lcom/chipsea/view/button/SwitchButton;->nowStatus:Z

    invoke-interface {v0, p0, v4}, Lcom/chipsea/view/button/SwitchButton$OnChangedListener;->OnChanged(Lcom/chipsea/view/button/SwitchButton;Z)V

    :cond_62
    move v0, v2

    goto :goto_73

    .line 95
    :cond_64
    iget-object v2, p0, Lcom/chipsea/view/button/SwitchButton;->bg_off:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v2, v0, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 96
    iget-object v0, p0, Lcom/chipsea/view/button/SwitchButton;->listener:Lcom/chipsea/view/button/SwitchButton$OnChangedListener;

    if-eqz v0, :cond_72

    .line 97
    iget-boolean v2, p0, Lcom/chipsea/view/button/SwitchButton;->nowStatus:Z

    invoke-interface {v0, p0, v2}, Lcom/chipsea/view/button/SwitchButton$OnChangedListener;->OnChanged(Lcom/chipsea/view/button/SwitchButton;Z)V

    :cond_72
    const/4 v0, 0x0

    :goto_73
    cmpg-float v2, v0, v3

    if-gez v2, :cond_79

    const/4 v0, 0x0

    goto :goto_99

    .line 105
    :cond_79
    iget-object v2, p0, Lcom/chipsea/view/button/SwitchButton;->bg_on:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget-object v4, p0, Lcom/chipsea/view/button/SwitchButton;->slipper_btn:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    sub-int/2addr v2, v4

    int-to-float v2, v2

    cmpl-float v2, v0, v2

    if-lez v2, :cond_99

    .line 106
    iget-object v0, p0, Lcom/chipsea/view/button/SwitchButton;->bg_on:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iget-object v2, p0, Lcom/chipsea/view/button/SwitchButton;->slipper_btn:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    sub-int/2addr v0, v2

    int-to-float v0, v0

    .line 110
    :cond_99
    :goto_99
    iget-object v2, p0, Lcom/chipsea/view/button/SwitchButton;->slipper_btn:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v2, v0, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onMeasure(II)V
    .registers 3

    .line 70
    iget-object p1, p0, Lcom/chipsea/view/button/SwitchButton;->bg_on:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    .line 71
    iget-object p2, p0, Lcom/chipsea/view/button/SwitchButton;->bg_on:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    .line 72
    invoke-virtual {p0, p1, p2}, Lcom/chipsea/view/button/SwitchButton;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 6

    .line 115
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_40

    const/4 v2, 0x2

    if-eq p1, v1, :cond_15

    if-eq p1, v2, :cond_e

    goto :goto_69

    .line 128
    :cond_e
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/chipsea/view/button/SwitchButton;->nowX:F

    goto :goto_69

    .line 132
    :cond_15
    iput-boolean v0, p0, Lcom/chipsea/view/button/SwitchButton;->onSlip:Z

    .line 133
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget-object p2, p0, Lcom/chipsea/view/button/SwitchButton;->bg_on:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    div-int/2addr p2, v2

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-ltz p1, :cond_3a

    .line 134
    iput-boolean v1, p0, Lcom/chipsea/view/button/SwitchButton;->nowStatus:Z

    .line 135
    iget-object p1, p0, Lcom/chipsea/view/button/SwitchButton;->bg_on:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    iget-object p2, p0, Lcom/chipsea/view/button/SwitchButton;->slipper_btn:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    sub-int/2addr p1, p2

    int-to-float p1, p1

    iput p1, p0, Lcom/chipsea/view/button/SwitchButton;->nowX:F

    goto :goto_69

    .line 137
    :cond_3a
    iput-boolean v0, p0, Lcom/chipsea/view/button/SwitchButton;->nowStatus:Z

    const/4 p1, 0x0

    .line 138
    iput p1, p0, Lcom/chipsea/view/button/SwitchButton;->nowX:F

    goto :goto_69

    .line 117
    :cond_40
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget-object v2, p0, Lcom/chipsea/view/button/SwitchButton;->bg_off:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    cmpl-float p1, p1, v2

    if-gtz p1, :cond_6d

    .line 118
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget-object v2, p0, Lcom/chipsea/view/button/SwitchButton;->bg_off:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    cmpl-float p1, p1, v2

    if-lez p1, :cond_5f

    goto :goto_6d

    .line 121
    :cond_5f
    iput-boolean v1, p0, Lcom/chipsea/view/button/SwitchButton;->onSlip:Z

    .line 122
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/chipsea/view/button/SwitchButton;->downX:F

    .line 123
    iput p1, p0, Lcom/chipsea/view/button/SwitchButton;->nowX:F

    .line 148
    :goto_69
    invoke-virtual {p0}, Lcom/chipsea/view/button/SwitchButton;->invalidate()V

    return v1

    :cond_6d
    :goto_6d
    return v0
.end method

.method public setChecked(Z)V
    .registers 3

    if-eqz p1, :cond_c

    .line 168
    iget-object v0, p0, Lcom/chipsea/view/button/SwitchButton;->bg_off:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/chipsea/view/button/SwitchButton;->nowX:F

    goto :goto_f

    :cond_c
    const/4 v0, 0x0

    .line 170
    iput v0, p0, Lcom/chipsea/view/button/SwitchButton;->nowX:F

    .line 172
    :goto_f
    iput-boolean p1, p0, Lcom/chipsea/view/button/SwitchButton;->nowStatus:Z

    .line 173
    invoke-virtual {p0}, Lcom/chipsea/view/button/SwitchButton;->invalidate()V

    return-void
.end method

.method public setOnChangedListener(Lcom/chipsea/view/button/SwitchButton$OnChangedListener;)V
    .registers 2

    .line 158
    iput-object p1, p0, Lcom/chipsea/view/button/SwitchButton;->listener:Lcom/chipsea/view/button/SwitchButton$OnChangedListener;

    return-void
.end method
