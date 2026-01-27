.class public Lcom/chipsea/view/CustomBarChart;
.super Lcom/github/mikephil/charting/charts/LineChart;
.source "CustomBarChart.java"


# instance fields
.field private count:I

.field private lasAverage:F

.field private lastYMMax:F

.field private lastYMMin:F

.field protected mMonths:[Ljava/lang/String;

.field private mWeeks:[Ljava/lang/String;

.field private validCount:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 14

    .line 25
    invoke-direct {p0, p1}, Lcom/github/mikephil/charting/charts/LineChart;-><init>(Landroid/content/Context;)V

    const-string v0, "Jan"

    const-string v1, "Feb"

    const-string v2, "Mar"

    const-string v3, "Apr"

    const-string v4, "May"

    const-string v5, "Jun"

    const-string v6, "Jul"

    const-string v7, "Aug"

    const-string v8, "Sep"

    const-string v9, "Okt"

    const-string v10, "Nov"

    const-string v11, "Dec"

    .line 21
    filled-new-array/range {v0 .. v11}, [Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/view/CustomBarChart;->mMonths:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 15

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/github/mikephil/charting/charts/LineChart;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string v0, "Jan"

    const-string v1, "Feb"

    const-string v2, "Mar"

    const-string v3, "Apr"

    const-string v4, "May"

    const-string v5, "Jun"

    const-string v6, "Jul"

    const-string v7, "Aug"

    const-string v8, "Sep"

    const-string v9, "Okt"

    const-string v10, "Nov"

    const-string v11, "Dec"

    .line 21
    filled-new-array/range {v0 .. v11}, [Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/chipsea/view/CustomBarChart;->mMonths:[Ljava/lang/String;

    .line 30
    invoke-direct {p0, p1}, Lcom/chipsea/view/CustomBarChart;->initChart(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 16

    .line 34
    invoke-direct {p0, p1, p2, p3}, Lcom/github/mikephil/charting/charts/LineChart;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string v0, "Jan"

    const-string v1, "Feb"

    const-string v2, "Mar"

    const-string v3, "Apr"

    const-string v4, "May"

    const-string v5, "Jun"

    const-string v6, "Jul"

    const-string v7, "Aug"

    const-string v8, "Sep"

    const-string v9, "Okt"

    const-string v10, "Nov"

    const-string v11, "Dec"

    .line 21
    filled-new-array/range {v0 .. v11}, [Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/view/CustomBarChart;->mMonths:[Ljava/lang/String;

    return-void
.end method

.method private getFontSize(Landroid/content/Context;I)I
    .registers 5

    .line 80
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    const-string v1, "window"

    .line 82
    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    .line 83
    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 84
    iget p1, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float p2, p2

    int-to-float p1, p1

    mul-float p2, p2, p1

    const/high16 p1, 0x44a00000    # 1280.0f

    div-float/2addr p2, p1

    float-to-int p1, p2

    return p1
.end method

.method private initChart(Landroid/content/Context;)V
    .registers 5

    const/4 v0, 0x0

    .line 40
    invoke-virtual {p0, v0}, Lcom/chipsea/view/CustomBarChart;->setPinchZoom(Z)V

    .line 41
    invoke-virtual {p0, v0}, Lcom/chipsea/view/CustomBarChart;->setDrawGridBackground(Z)V

    const-string v1, ""

    .line 42
    invoke-virtual {p0, v1}, Lcom/chipsea/view/CustomBarChart;->setDescription(Ljava/lang/String;)V

    .line 43
    invoke-virtual {p0, v0}, Lcom/chipsea/view/CustomBarChart;->setDrawBorders(Z)V

    const/4 v1, 0x1

    .line 44
    invoke-virtual {p0, v1}, Lcom/chipsea/view/CustomBarChart;->setTouchEnabled(Z)V

    .line 45
    invoke-virtual {p0, v1}, Lcom/chipsea/view/CustomBarChart;->setDragEnabled(Z)V

    .line 46
    invoke-virtual {p0, v0}, Lcom/chipsea/view/CustomBarChart;->setScaleEnabled(Z)V

    .line 47
    invoke-virtual {p0, v1}, Lcom/chipsea/view/CustomBarChart;->setScaleXEnabled(Z)V

    .line 49
    invoke-virtual {p0}, Lcom/chipsea/view/CustomBarChart;->getXAxis()Lcom/github/mikephil/charting/components/XAxis;

    move-result-object v1

    .line 50
    invoke-virtual {v1, v0}, Lcom/github/mikephil/charting/components/XAxis;->setDrawAxisLine(Z)V

    .line 51
    invoke-virtual {v1, v0}, Lcom/github/mikephil/charting/components/XAxis;->setDrawGridLines(Z)V

    .line 52
    sget-object v2, Lcom/github/mikephil/charting/components/XAxis$XAxisPosition;->BOTTOM:Lcom/github/mikephil/charting/components/XAxis$XAxisPosition;

    invoke-virtual {v1, v2}, Lcom/github/mikephil/charting/components/XAxis;->setPosition(Lcom/github/mikephil/charting/components/XAxis$XAxisPosition;)V

    const/4 v2, -0x1

    .line 53
    invoke-virtual {v1, v2}, Lcom/github/mikephil/charting/components/XAxis;->setTextColor(I)V

    const/16 v2, 0x8

    .line 54
    invoke-direct {p0, p1, v2}, Lcom/chipsea/view/CustomBarChart;->getFontSize(Landroid/content/Context;I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v1, p1}, Lcom/github/mikephil/charting/components/XAxis;->setTextSize(F)V

    .line 56
    invoke-virtual {p0}, Lcom/chipsea/view/CustomBarChart;->getAxisLeft()Lcom/github/mikephil/charting/components/YAxis;

    move-result-object p1

    .line 57
    invoke-virtual {p1, v0}, Lcom/github/mikephil/charting/components/YAxis;->setDrawAxisLine(Z)V

    .line 58
    invoke-virtual {p1, v0}, Lcom/github/mikephil/charting/components/YAxis;->setDrawGridLines(Z)V

    .line 59
    invoke-virtual {p1, v0}, Lcom/github/mikephil/charting/components/YAxis;->setDrawLabels(Z)V

    .line 60
    invoke-virtual {p1, v0}, Lcom/github/mikephil/charting/components/YAxis;->setStartAtZero(Z)V

    .line 62
    invoke-virtual {p0}, Lcom/chipsea/view/CustomBarChart;->getAxisRight()Lcom/github/mikephil/charting/components/YAxis;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/github/mikephil/charting/components/YAxis;->setDrawLabels(Z)V

    .line 63
    invoke-virtual {p0}, Lcom/chipsea/view/CustomBarChart;->getAxisRight()Lcom/github/mikephil/charting/components/YAxis;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/github/mikephil/charting/components/YAxis;->setDrawAxisLine(Z)V

    .line 64
    invoke-virtual {p0}, Lcom/chipsea/view/CustomBarChart;->getAxisRight()Lcom/github/mikephil/charting/components/YAxis;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/github/mikephil/charting/components/YAxis;->setDrawGridLines(Z)V

    .line 66
    invoke-virtual {p0}, Lcom/chipsea/view/CustomBarChart;->getLegend()Lcom/github/mikephil/charting/components/Legend;

    move-result-object p1

    .line 67
    sget-object v0, Lcom/github/mikephil/charting/components/Legend$LegendForm;->LINE:Lcom/github/mikephil/charting/components/Legend$LegendForm;

    invoke-virtual {p1, v0}, Lcom/github/mikephil/charting/components/Legend;->setForm(Lcom/github/mikephil/charting/components/Legend$LegendForm;)V

    const/4 v0, 0x0

    .line 68
    invoke-virtual {p1, v0}, Lcom/github/mikephil/charting/components/Legend;->setFormSize(F)V

    .line 69
    invoke-virtual {p0}, Lcom/chipsea/view/CustomBarChart;->invalidate()V

    return-void
.end method


# virtual methods
.method public getAverage()F
    .registers 2

    .line 91
    invoke-virtual {p0}, Lcom/chipsea/view/CustomBarChart;->getData()Lcom/github/mikephil/charting/data/ChartData;

    move-result-object v0

    check-cast v0, Lcom/github/mikephil/charting/data/LineData;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/data/LineData;->getAverage()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Float;->isNaN()Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x0

    goto :goto_20

    :cond_16
    invoke-virtual {p0}, Lcom/chipsea/view/CustomBarChart;->getData()Lcom/github/mikephil/charting/data/ChartData;

    move-result-object v0

    check-cast v0, Lcom/github/mikephil/charting/data/LineData;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/data/LineData;->getAverage()F

    move-result v0

    :goto_20
    return v0
.end method

.method public getLasAverage()F
    .registers 2

    .line 131
    iget v0, p0, Lcom/chipsea/view/CustomBarChart;->lasAverage:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Float;->isNaN()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x0

    goto :goto_10

    :cond_e
    iget v0, p0, Lcom/chipsea/view/CustomBarChart;->lasAverage:F

    :goto_10
    return v0
.end method

.method public getLastYMMax()F
    .registers 2

    .line 135
    iget v0, p0, Lcom/chipsea/view/CustomBarChart;->lastYMMax:F

    return v0
.end method

.method public getLastYMMin()F
    .registers 2

    .line 139
    iget v0, p0, Lcom/chipsea/view/CustomBarChart;->lastYMMin:F

    return v0
.end method

.method public getYMMax()F
    .registers 2

    .line 95
    invoke-virtual {p0}, Lcom/chipsea/view/CustomBarChart;->getData()Lcom/github/mikephil/charting/data/ChartData;

    move-result-object v0

    check-cast v0, Lcom/github/mikephil/charting/data/LineData;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/data/LineData;->getYMax()F

    move-result v0

    return v0
.end method

.method public getYMMin()F
    .registers 2

    .line 99
    invoke-virtual {p0}, Lcom/chipsea/view/CustomBarChart;->getData()Lcom/github/mikephil/charting/data/ChartData;

    move-result-object v0

    check-cast v0, Lcom/github/mikephil/charting/data/LineData;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/data/LineData;->getYMin()F

    move-result v0

    return v0
.end method

.method public setItemData([FLjava/util/ArrayList;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([F",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 155
    invoke-virtual {p0}, Lcom/chipsea/view/CustomBarChart;->clear()V

    .line 156
    array-length v0, p1

    iput v0, p0, Lcom/chipsea/view/CustomBarChart;->count:I

    const/4 v0, 0x0

    .line 157
    iput v0, p0, Lcom/chipsea/view/CustomBarChart;->validCount:I

    .line 158
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 159
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    .line 160
    :goto_14
    array-length v4, p1

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-ge v3, v4, :cond_3b

    .line 161
    aget v4, p1, v3

    cmpl-float v4, v4, v6

    if-lez v4, :cond_2e

    .line 162
    iget v4, p0, Lcom/chipsea/view/CustomBarChart;->validCount:I

    add-int/2addr v4, v5

    iput v4, p0, Lcom/chipsea/view/CustomBarChart;->validCount:I

    .line 163
    new-instance v4, Lcom/github/mikephil/charting/data/Entry;

    aget v5, p1, v3

    invoke-direct {v4, v5, v3}, Lcom/github/mikephil/charting/data/Entry;-><init>(FI)V

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 165
    :cond_2e
    new-instance v4, Lcom/github/mikephil/charting/data/Entry;

    aget v5, p1, v3

    invoke-direct {v4, v5, v3}, Lcom/github/mikephil/charting/data/Entry;-><init>(FI)V

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    .line 168
    :cond_3b
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const-string v3, ""

    if-nez p1, :cond_4f

    .line 169
    new-instance p1, Lcom/github/mikephil/charting/data/LineDataSet;

    invoke-direct {p1, v2, v3}, Lcom/github/mikephil/charting/data/LineDataSet;-><init>(Ljava/util/List;Ljava/lang/String;)V

    .line 170
    invoke-virtual {p1, v6}, Lcom/github/mikephil/charting/data/LineDataSet;->setLineWidth(F)V

    .line 171
    invoke-virtual {p1, v6}, Lcom/github/mikephil/charting/data/LineDataSet;->setCircleSize(F)V

    goto :goto_5e

    .line 173
    :cond_4f
    new-instance p1, Lcom/github/mikephil/charting/data/LineDataSet;

    invoke-direct {p1, v1, v3}, Lcom/github/mikephil/charting/data/LineDataSet;-><init>(Ljava/util/List;Ljava/lang/String;)V

    const/high16 v1, 0x40000000    # 2.0f

    .line 174
    invoke-virtual {p1, v1}, Lcom/github/mikephil/charting/data/LineDataSet;->setLineWidth(F)V

    const/high16 v1, 0x40600000    # 3.5f

    .line 175
    invoke-virtual {p1, v1}, Lcom/github/mikephil/charting/data/LineDataSet;->setCircleSize(F)V

    .line 177
    :goto_5e
    invoke-virtual {p1, v0}, Lcom/github/mikephil/charting/data/LineDataSet;->setDrawValues(Z)V

    .line 178
    invoke-virtual {p1, v5}, Lcom/github/mikephil/charting/data/LineDataSet;->setDrawCubic(Z)V

    const/4 v0, -0x1

    .line 179
    invoke-virtual {p1, v0}, Lcom/github/mikephil/charting/data/LineDataSet;->setColor(I)V

    .line 180
    invoke-virtual {p1, v0}, Lcom/github/mikephil/charting/data/LineDataSet;->setCircleColor(I)V

    const-string v0, "#129BE1"

    .line 181
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/github/mikephil/charting/data/LineDataSet;->setCircleColorHole(I)V

    .line 182
    new-instance v0, Lcom/github/mikephil/charting/data/LineData;

    invoke-direct {v0, p2, p1}, Lcom/github/mikephil/charting/data/LineData;-><init>(Ljava/util/List;Lcom/github/mikephil/charting/data/LineDataSet;)V

    .line 183
    invoke-virtual {p0, v0}, Lcom/chipsea/view/CustomBarChart;->setData(Lcom/github/mikephil/charting/data/ChartData;)V

    const/16 p1, 0x1f4

    const/16 p2, 0x3e8

    .line 184
    invoke-virtual {p0, p1, p2}, Lcom/chipsea/view/CustomBarChart;->animateXY(II)V

    .line 185
    invoke-virtual {p0}, Lcom/chipsea/view/CustomBarChart;->invalidate()V

    return-void
.end method

.method public setLastItemData([F)V
    .registers 9

    if-eqz p1, :cond_39

    .line 107
    array-length v0, p1

    if-gtz v0, :cond_6

    goto :goto_39

    :cond_6
    const/4 v0, 0x0

    .line 110
    aget v1, p1, v0

    .line 111
    aget v2, p1, v0

    .line 112
    aget v3, p1, v0

    const/4 v4, 0x0

    const/4 v5, 0x1

    cmpl-float v6, v1, v4

    if-lez v6, :cond_14

    const/4 v0, 0x1

    .line 117
    :cond_14
    :goto_14
    array-length v6, p1

    if-ge v5, v6, :cond_31

    .line 118
    aget v6, p1, v5

    cmpl-float v6, v6, v4

    if-lez v6, :cond_2e

    add-int/lit8 v0, v0, 0x1

    .line 120
    aget v6, p1, v5

    add-float/2addr v1, v6

    .line 121
    aget v6, p1, v5

    invoke-static {v2, v6}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 122
    aget v6, p1, v5

    invoke-static {v3, v6}, Ljava/lang/Math;->max(FF)F

    move-result v3

    :cond_2e
    add-int/lit8 v5, v5, 0x1

    goto :goto_14

    .line 125
    :cond_31
    iput v3, p0, Lcom/chipsea/view/CustomBarChart;->lastYMMax:F

    .line 126
    iput v2, p0, Lcom/chipsea/view/CustomBarChart;->lastYMMin:F

    int-to-float p1, v0

    div-float/2addr v1, p1

    .line 127
    iput v1, p0, Lcom/chipsea/view/CustomBarChart;->lasAverage:F

    :cond_39
    :goto_39
    return-void
.end method

.method public valid()Ljava/lang/String;
    .registers 3

    .line 143
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/chipsea/view/CustomBarChart;->validCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/view/CustomBarChart;->count:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
