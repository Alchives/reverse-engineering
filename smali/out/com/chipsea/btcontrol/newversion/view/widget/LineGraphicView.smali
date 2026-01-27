.class public Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;
.super Landroid/view/View;
.source "LineGraphicView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;
    }
.end annotation


# static fields
.field private static final CIRCLE_SIZE:I = 0xa


# instance fields
.field private averageValue:I

.field private bheight:I

.field private blwidh:I

.field private canvasHeight:I

.field private canvasWidth:I

.field private dm:Landroid/util/DisplayMetrics;

.field private isMeasure:Z

.field private mContext:Landroid/content/Context;

.field private mPaint:Landroid/graphics/Paint;

.field private mPoints:[Landroid/graphics/Point;

.field private mStyle:Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;

.field private marginBottom:I

.field private marginTop:I

.field private maxValue:I

.field private res:Landroid/content/res/Resources;

.field private spacingHeight:I

.field private xList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private xRawDatas:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private yRawData:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 77
    invoke-direct {p0, p1, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 82
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 42
    sget-object p2, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;->Curve:Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;

    iput-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->mStyle:Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;

    const/4 p2, 0x0

    .line 46
    iput p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->bheight:I

    const/4 p2, 0x1

    .line 48
    iput-boolean p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->isMeasure:Z

    const/16 p2, 0x14

    .line 57
    iput p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->marginTop:I

    const/16 p2, 0x28

    .line 58
    iput p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->marginBottom:I

    .line 72
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->xList:Ljava/util/ArrayList;

    .line 83
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->mContext:Landroid/content/Context;

    .line 84
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->initView()V

    return-void
.end method

.method private dip2px(F)I
    .registers 3

    .line 270
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->dm:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private drawAllXLine(Landroid/graphics/Canvas;)V
    .registers 11

    const/4 v0, 0x0

    .line 145
    :goto_1
    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->spacingHeight:I

    add-int/lit8 v2, v1, 0x1

    if-ge v0, v2, :cond_46

    .line 147
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->blwidh:I

    int-to-float v4, v2

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->bheight:I

    div-int v5, v3, v1

    mul-int v5, v5, v0

    sub-int v5, v3, v5

    iget v6, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->marginTop:I

    add-int/2addr v5, v6

    int-to-float v5, v5

    iget v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->canvasWidth:I

    sub-int/2addr v7, v2

    int-to-float v2, v7

    div-int v1, v3, v1

    mul-int v1, v1, v0

    sub-int/2addr v3, v1

    add-int/2addr v3, v6

    int-to-float v7, v3

    iget-object v8, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->mPaint:Landroid/graphics/Paint;

    move-object v3, p1

    move v6, v2

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 149
    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->averageValue:I

    mul-int v1, v1, v0

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->blwidh:I

    div-int/lit8 v2, v2, 0x2

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->bheight:I

    iget v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->spacingHeight:I

    div-int v4, v3, v4

    mul-int v4, v4, v0

    sub-int/2addr v3, v4

    iget v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->marginTop:I

    add-int/2addr v3, v4

    invoke-direct {p0, v1, v2, v3, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->drawText(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_46
    return-void
.end method

.method private drawAllYLine(Landroid/graphics/Canvas;)V
    .registers 10

    const/4 v0, 0x0

    .line 159
    :goto_1
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->yRawData:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_76

    .line 161
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->xList:Ljava/util/ArrayList;

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->blwidh:I

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->canvasWidth:I

    sub-int/2addr v3, v2

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->yRawData:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    div-int/2addr v3, v4

    mul-int v3, v3, v0

    add-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 162
    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->blwidh:I

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->canvasWidth:I

    sub-int/2addr v2, v1

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->yRawData:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    div-int/2addr v2, v3

    mul-int v2, v2, v0

    add-int/2addr v1, v2

    int-to-float v3, v1

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->marginTop:I

    int-to-float v4, v1

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->blwidh:I

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->canvasWidth:I

    sub-int/2addr v2, v1

    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->yRawData:Ljava/util/ArrayList;

    .line 163
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    div-int/2addr v2, v5

    mul-int v2, v2, v0

    add-int/2addr v1, v2

    int-to-float v5, v1

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->bheight:I

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->marginTop:I

    add-int/2addr v1, v2

    int-to-float v6, v1

    iget-object v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->mPaint:Landroid/graphics/Paint;

    move-object v2, p1

    .line 162
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 164
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->xRawDatas:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->blwidh:I

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->canvasWidth:I

    sub-int/2addr v3, v2

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->yRawData:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    div-int/2addr v3, v4

    mul-int v3, v3, v0

    add-int/2addr v2, v3

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->bheight:I

    const/high16 v4, 0x41d00000    # 26.0f

    invoke-direct {p0, v4}, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->dip2px(F)I

    move-result v4

    add-int/2addr v3, v4

    invoke-direct {p0, v1, v2, v3, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->drawText(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_76
    return-void
.end method

.method private drawLine(Landroid/graphics/Canvas;)V
    .registers 12

    .line 194
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 195
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    const/4 v0, 0x0

    .line 196
    :goto_b
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->mPoints:[Landroid/graphics/Point;

    array-length v2, v1

    add-int/lit8 v2, v2, -0x1

    if-ge v0, v2, :cond_2b

    .line 198
    aget-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    .line 199
    aget-object v1, v1, v0

    .line 200
    iget v3, v2, Landroid/graphics/Point;->x:I

    int-to-float v5, v3

    iget v2, v2, Landroid/graphics/Point;->y:I

    int-to-float v6, v2

    iget v2, v1, Landroid/graphics/Point;->x:I

    int-to-float v7, v2

    iget v1, v1, Landroid/graphics/Point;->y:I

    int-to-float v8, v1

    iget-object v9, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->mPaint:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_b

    :cond_2b
    return-void
.end method

.method private drawScrollLine(Landroid/graphics/Canvas;)V
    .registers 16

    .line 171
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 172
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    const/4 v0, 0x0

    .line 173
    :goto_b
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->mPoints:[Landroid/graphics/Point;

    array-length v2, v1

    add-int/lit8 v2, v2, -0x1

    if-ge v0, v2, :cond_5f

    .line 175
    aget-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    .line 176
    aget-object v1, v1, v0

    .line 177
    iget v3, v2, Landroid/graphics/Point;->x:I

    iget v4, v1, Landroid/graphics/Point;->x:I

    add-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    .line 178
    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4}, Landroid/graphics/Point;-><init>()V

    .line 179
    new-instance v5, Landroid/graphics/Point;

    invoke-direct {v5}, Landroid/graphics/Point;-><init>()V

    .line 180
    iget v6, v2, Landroid/graphics/Point;->y:I

    iput v6, v4, Landroid/graphics/Point;->y:I

    .line 181
    iput v3, v4, Landroid/graphics/Point;->x:I

    .line 182
    iget v6, v1, Landroid/graphics/Point;->y:I

    iput v6, v5, Landroid/graphics/Point;->y:I

    .line 183
    iput v3, v5, Landroid/graphics/Point;->x:I

    .line 185
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    .line 186
    iget v6, v2, Landroid/graphics/Point;->x:I

    int-to-float v6, v6

    iget v2, v2, Landroid/graphics/Point;->y:I

    int-to-float v2, v2

    invoke-virtual {v3, v6, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 187
    iget v2, v4, Landroid/graphics/Point;->x:I

    int-to-float v8, v2

    iget v2, v4, Landroid/graphics/Point;->y:I

    int-to-float v9, v2

    iget v2, v5, Landroid/graphics/Point;->x:I

    int-to-float v10, v2

    iget v2, v5, Landroid/graphics/Point;->y:I

    int-to-float v11, v2

    iget v2, v1, Landroid/graphics/Point;->x:I

    int-to-float v12, v2

    iget v1, v1, Landroid/graphics/Point;->y:I

    int-to-float v13, v1

    move-object v7, v3

    invoke-virtual/range {v7 .. v13}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 188
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_b

    :cond_5f
    return-void
.end method

.method private drawText(Ljava/lang/String;IILandroid/graphics/Canvas;)V
    .registers 8

    .line 206
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 207
    invoke-direct {p0, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->dip2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 208
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->res:Landroid/content/res/Resources;

    sget v2, Lcom/leaone/btcontrol/main/R$color;->activityBackground:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 209
    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    int-to-float p2, p2

    int-to-float p3, p3

    .line 210
    invoke-virtual {p4, p1, p2, p3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private getPoints()[Landroid/graphics/Point;
    .registers 10

    .line 215
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->yRawData:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Landroid/graphics/Point;

    const/4 v1, 0x0

    .line 216
    :goto_9
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->yRawData:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_41

    .line 218
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->bheight:I

    int-to-double v3, v2

    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->yRawData:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Double;

    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v5

    iget v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->maxValue:I

    int-to-double v7, v7

    div-double/2addr v5, v7

    mul-double v3, v3, v5

    double-to-int v3, v3

    sub-int/2addr v2, v3

    .line 220
    new-instance v3, Landroid/graphics/Point;

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->xList:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget v5, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->marginTop:I

    add-int/2addr v2, v5

    invoke-direct {v3, v4, v2}, Landroid/graphics/Point;-><init>(II)V

    aput-object v3, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_41
    return-object v0
.end method

.method private initView()V
    .registers 3

    .line 89
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->res:Landroid/content/res/Resources;

    .line 90
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->mPaint:Landroid/graphics/Paint;

    .line 91
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->dm:Landroid/util/DisplayMetrics;

    .line 92
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->mContext:Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 93
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->dm:Landroid/util/DisplayMetrics;

    invoke-virtual {v0, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 7

    .line 113
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->mPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->res:Landroid/content/res/Resources;

    sget v2, Lcom/leaone/btcontrol/main/R$color;->activityBackground:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 115
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->drawAllXLine(Landroid/graphics/Canvas;)V

    .line 117
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->drawAllYLine(Landroid/graphics/Canvas;)V

    .line 119
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->getPoints()[Landroid/graphics/Point;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->mPoints:[Landroid/graphics/Point;

    .line 121
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->mPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->res:Landroid/content/res/Resources;

    sget v2, Lcom/leaone/btcontrol/main/R$color;->activityBackground:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 122
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->mPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x40200000    # 2.5f

    invoke-direct {p0, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->dip2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 123
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 124
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->mStyle:Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;

    sget-object v1, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;->Curve:Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;

    if-ne v0, v1, :cond_43

    .line 126
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->drawScrollLine(Landroid/graphics/Canvas;)V

    goto :goto_46

    .line 130
    :cond_43
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->drawLine(Landroid/graphics/Canvas;)V

    .line 133
    :goto_46
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v0, 0x0

    .line 134
    :goto_4e
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->mPoints:[Landroid/graphics/Point;

    array-length v2, v1

    if-ge v0, v2, :cond_69

    .line 136
    aget-object v1, v1, v0

    iget v1, v1, Landroid/graphics/Point;->x:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->mPoints:[Landroid/graphics/Point;

    aget-object v2, v2, v0

    iget v2, v2, Landroid/graphics/Point;->y:I

    int-to-float v2, v2

    const/high16 v3, 0x40a00000    # 5.0f

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_4e

    :cond_69
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 99
    iget-boolean p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->isMeasure:Z

    if-eqz p1, :cond_26

    .line 101
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->getHeight()I

    move-result p1

    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->canvasHeight:I

    .line 102
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->getWidth()I

    move-result p1

    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->canvasWidth:I

    .line 103
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->bheight:I

    if-nez p1, :cond_1b

    .line 104
    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->canvasHeight:I

    iget p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->marginBottom:I

    sub-int/2addr p1, p2

    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->bheight:I

    :cond_1b
    const/high16 p1, 0x41f00000    # 30.0f

    .line 105
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->dip2px(F)I

    move-result p1

    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->blwidh:I

    const/4 p1, 0x0

    .line 106
    iput-boolean p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->isMeasure:Z

    :cond_26
    return-void
.end method

.method public setBheight(I)V
    .registers 2

    .line 262
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->bheight:I

    return-void
.end method

.method public setData(Ljava/util/ArrayList;Ljava/util/ArrayList;II)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Double;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;II)V"
        }
    .end annotation

    .line 227
    iput p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->maxValue:I

    .line 228
    iput p4, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->averageValue:I

    .line 229
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Landroid/graphics/Point;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->mPoints:[Landroid/graphics/Point;

    .line 230
    iput-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->xRawDatas:Ljava/util/ArrayList;

    .line 231
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->yRawData:Ljava/util/ArrayList;

    .line 232
    div-int/2addr p3, p4

    iput p3, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->spacingHeight:I

    return-void
.end method

.method public setMarginb(I)V
    .registers 2

    .line 252
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->marginBottom:I

    return-void
.end method

.method public setMargint(I)V
    .registers 2

    .line 247
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->marginTop:I

    return-void
.end method

.method public setMstyle(Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;)V
    .registers 2

    .line 257
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->mStyle:Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView$Linestyle;

    return-void
.end method

.method public setPjvalue(I)V
    .registers 2

    .line 242
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->averageValue:I

    return-void
.end method

.method public setTotalvalue(I)V
    .registers 2

    .line 237
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/LineGraphicView;->maxValue:I

    return-void
.end method
