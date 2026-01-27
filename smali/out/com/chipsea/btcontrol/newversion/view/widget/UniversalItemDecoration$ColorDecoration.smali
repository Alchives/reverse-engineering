.class public Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$ColorDecoration;
.super Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;
.source "UniversalItemDecoration.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ColorDecoration"
.end annotation


# instance fields
.field public decorationColor:I

.field private mPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 118
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;-><init>()V

    const/high16 v0, -0x1000000

    .line 116
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$ColorDecoration;->decorationColor:I

    .line 119
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$ColorDecoration;->mPaint:Landroid/graphics/Paint;

    .line 120
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method


# virtual methods
.method public drawItemOffsets(Landroid/graphics/Canvas;IIII)V
    .registers 14

    .line 126
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$ColorDecoration;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$ColorDecoration;->decorationColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v3, p2

    int-to-float v4, p3

    int-to-float v5, p4

    int-to-float v6, p5

    .line 127
    iget-object v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$ColorDecoration;->mPaint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method
