.class public abstract Lcom/github/mikephil/charting/renderer/Renderer;
.super Ljava/lang/Object;
.source "Renderer.java"


# instance fields
.field protected mMaxX:I

.field protected mMinX:I

.field protected mViewPortHandler:Lcom/github/mikephil/charting/utils/ViewPortHandler;


# direct methods
.method public constructor <init>(Lcom/github/mikephil/charting/utils/ViewPortHandler;)V
    .registers 3

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput v0, p0, Lcom/github/mikephil/charting/renderer/Renderer;->mMinX:I

    .line 23
    iput v0, p0, Lcom/github/mikephil/charting/renderer/Renderer;->mMaxX:I

    .line 26
    iput-object p1, p0, Lcom/github/mikephil/charting/renderer/Renderer;->mViewPortHandler:Lcom/github/mikephil/charting/utils/ViewPortHandler;

    return-void
.end method


# virtual methods
.method public calcXBounds(Lcom/github/mikephil/charting/interfaces/BarLineScatterCandleBubbleDataProvider;I)V
    .registers 7

    .line 55
    invoke-interface {p1}, Lcom/github/mikephil/charting/interfaces/BarLineScatterCandleBubbleDataProvider;->getLowestVisibleXIndex()I

    move-result v0

    .line 56
    invoke-interface {p1}, Lcom/github/mikephil/charting/interfaces/BarLineScatterCandleBubbleDataProvider;->getHighestVisibleXIndex()I

    move-result v1

    .line 58
    rem-int v2, v0, p2

    const/4 v3, 0x0

    if-nez v2, :cond_f

    move v2, p2

    goto :goto_10

    :cond_f
    const/4 v2, 0x0

    .line 60
    :goto_10
    div-int/2addr v0, p2

    mul-int v0, v0, p2

    sub-int/2addr v0, v2

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/github/mikephil/charting/renderer/Renderer;->mMinX:I

    .line 61
    div-int/2addr v1, p2

    mul-int v1, v1, p2

    add-int/2addr v1, p2

    invoke-interface {p1}, Lcom/github/mikephil/charting/interfaces/BarLineScatterCandleBubbleDataProvider;->getXChartMax()F

    move-result p1

    float-to-int p1, p1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/github/mikephil/charting/renderer/Renderer;->mMaxX:I

    return-void
.end method

.method protected fitsBounds(FFF)Z
    .registers 4

    cmpg-float p2, p1, p2

    if-ltz p2, :cond_b

    cmpl-float p1, p1, p3

    if-lez p1, :cond_9

    goto :goto_b

    :cond_9
    const/4 p1, 0x1

    return p1

    :cond_b
    :goto_b
    const/4 p1, 0x0

    return p1
.end method
