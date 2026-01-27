.class public Lcom/chipsea/view/text/SwitchTextView;
.super Landroid/widget/ImageView;
.source "SwitchTextView.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field private context:Landroid/content/Context;

.field private listener:Lcom/chipsea/code/listener/OnChangedListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 31
    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 32
    iput-object p1, p0, Lcom/chipsea/view/text/SwitchTextView;->context:Landroid/content/Context;

    .line 33
    invoke-virtual {p0}, Lcom/chipsea/view/text/SwitchTextView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 37
    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 38
    iput-object p1, p0, Lcom/chipsea/view/text/SwitchTextView;->context:Landroid/content/Context;

    .line 39
    invoke-virtual {p0}, Lcom/chipsea/view/text/SwitchTextView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 43
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 44
    iput-object p1, p0, Lcom/chipsea/view/text/SwitchTextView;->context:Landroid/content/Context;

    .line 45
    invoke-virtual {p0}, Lcom/chipsea/view/text/SwitchTextView;->init()V

    return-void
.end method


# virtual methods
.method public init()V
    .registers 1

    .line 49
    invoke-virtual {p0, p0}, Lcom/chipsea/view/text/SwitchTextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method protected onMeasure(II)V
    .registers 3

    .line 54
    invoke-virtual {p0}, Lcom/chipsea/view/text/SwitchTextView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/leaone/btcontrol/view_library/R$mipmap;->sex_frame_m:I

    invoke-static {p1, p2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 56
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    .line 57
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    .line 58
    invoke-virtual {p0, p2, p1}, Lcom/chipsea/view/text/SwitchTextView;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 6

    .line 64
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_40

    if-eq p1, v1, :cond_b

    goto :goto_5b

    .line 76
    :cond_b
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-virtual {p0}, Lcom/chipsea/view/text/SwitchTextView;->getWidth()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_2d

    .line 78
    iget-object p1, p0, Lcom/chipsea/view/text/SwitchTextView;->context:Landroid/content/Context;

    sget p2, Lcom/leaone/btcontrol/view_library/R$mipmap;->sex_frame_m:I

    invoke-static {p1, p2}, Lcom/chipsea/code/util/ImageUtil;->createBitmapDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chipsea/view/text/SwitchTextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 81
    iget-object p1, p0, Lcom/chipsea/view/text/SwitchTextView;->listener:Lcom/chipsea/code/listener/OnChangedListener;

    if-eqz p1, :cond_5b

    .line 82
    invoke-interface {p1, p0, v1}, Lcom/chipsea/code/listener/OnChangedListener;->OnChanged(Landroid/view/View;I)V

    goto :goto_5b

    .line 86
    :cond_2d
    iget-object p1, p0, Lcom/chipsea/view/text/SwitchTextView;->context:Landroid/content/Context;

    sget p2, Lcom/leaone/btcontrol/view_library/R$mipmap;->sex_frame_f:I

    invoke-static {p1, p2}, Lcom/chipsea/code/util/ImageUtil;->createBitmapDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chipsea/view/text/SwitchTextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 87
    iget-object p1, p0, Lcom/chipsea/view/text/SwitchTextView;->listener:Lcom/chipsea/code/listener/OnChangedListener;

    if-eqz p1, :cond_5b

    .line 88
    invoke-interface {p1, p0, v0}, Lcom/chipsea/code/listener/OnChangedListener;->OnChanged(Landroid/view/View;I)V

    goto :goto_5b

    .line 66
    :cond_40
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-virtual {p0}, Lcom/chipsea/view/text/SwitchTextView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    cmpl-float p1, p1, v2

    if-gtz p1, :cond_5c

    .line 67
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0}, Lcom/chipsea/view/text/SwitchTextView;->getHeight()I

    move-result p2

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_5b

    goto :goto_5c

    :cond_5b
    :goto_5b
    return v1

    :cond_5c
    :goto_5c
    return v0
.end method

.method public setChecked(Z)V
    .registers 3

    if-eqz p1, :cond_e

    .line 116
    iget-object p1, p0, Lcom/chipsea/view/text/SwitchTextView;->context:Landroid/content/Context;

    sget v0, Lcom/leaone/btcontrol/view_library/R$mipmap;->sex_frame_m:I

    invoke-static {p1, v0}, Lcom/chipsea/code/util/ImageUtil;->createBitmapDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chipsea/view/text/SwitchTextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_19

    .line 120
    :cond_e
    iget-object p1, p0, Lcom/chipsea/view/text/SwitchTextView;->context:Landroid/content/Context;

    sget v0, Lcom/leaone/btcontrol/view_library/R$mipmap;->sex_frame_f:I

    invoke-static {p1, v0}, Lcom/chipsea/code/util/ImageUtil;->createBitmapDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chipsea/view/text/SwitchTextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_19
    return-void
.end method

.method public setOnChangedListener(Lcom/chipsea/code/listener/OnChangedListener;)V
    .registers 2

    .line 103
    iput-object p1, p0, Lcom/chipsea/view/text/SwitchTextView;->listener:Lcom/chipsea/code/listener/OnChangedListener;

    return-void
.end method
