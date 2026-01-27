.class public Lcom/chipsea/view/ChartMarkerView;
.super Lcom/github/mikephil/charting/components/MarkerView;
.source "ChartMarkerView.java"


# instance fields
.field private _context:Landroid/content/Context;

.field private item:I

.field private tvContent:Landroid/widget/TextView;

.field private unit:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;ILjava/lang/String;)V
    .registers 4

    .line 32
    invoke-direct {p0, p1, p2}, Lcom/github/mikephil/charting/components/MarkerView;-><init>(Landroid/content/Context;I)V

    const-string p2, ""

    .line 26
    iput-object p2, p0, Lcom/chipsea/view/ChartMarkerView;->unit:Ljava/lang/String;

    .line 33
    iput-object p3, p0, Lcom/chipsea/view/ChartMarkerView;->unit:Ljava/lang/String;

    .line 34
    iput-object p1, p0, Lcom/chipsea/view/ChartMarkerView;->_context:Landroid/content/Context;

    .line 35
    sget p1, Lcom/leaone/btcontrol/view_library/R$id;->tvContent:I

    invoke-virtual {p0, p1}, Lcom/chipsea/view/ChartMarkerView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/chipsea/view/ChartMarkerView;->tvContent:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public getXOffset()I
    .registers 2

    .line 70
    invoke-virtual {p0}, Lcom/chipsea/view/ChartMarkerView;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    neg-int v0, v0

    return v0
.end method

.method public getYOffset()I
    .registers 2

    .line 76
    invoke-virtual {p0}, Lcom/chipsea/view/ChartMarkerView;->getHeight()I

    move-result v0

    neg-int v0, v0

    return v0
.end method

.method public refreshContent(Lcom/github/mikephil/charting/data/Entry;Lcom/github/mikephil/charting/highlight/Highlight;)V
    .registers 7

    .line 47
    new-instance p2, Ljava/text/DecimalFormatSymbols;

    invoke-direct {p2}, Ljava/text/DecimalFormatSymbols;-><init>()V

    const/16 v0, 0x2e

    .line 48
    invoke-virtual {p2, v0}, Ljava/text/DecimalFormatSymbols;->setDecimalSeparator(C)V

    .line 49
    instance-of v0, p1, Lcom/github/mikephil/charting/data/CandleEntry;

    const/4 v1, 0x1

    const-string v2, ""

    if-eqz v0, :cond_33

    .line 51
    check-cast p1, Lcom/github/mikephil/charting/data/CandleEntry;

    .line 53
    iget-object p2, p0, Lcom/chipsea/view/ChartMarkerView;->tvContent:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/github/mikephil/charting/data/CandleEntry;->getHigh()F

    move-result p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v1}, Lcom/github/mikephil/charting/utils/Utils;->formatNumber(FIZ)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_64

    .line 55
    :cond_33
    iget v0, p0, Lcom/chipsea/view/ChartMarkerView;->item:I

    if-eqz v0, :cond_51

    const/4 v3, 0x5

    if-ne v0, v3, :cond_3b

    goto :goto_51

    .line 58
    :cond_3b
    iget-object v0, p0, Lcom/chipsea/view/ChartMarkerView;->tvContent:Landroid/widget/TextView;

    new-instance v1, Ljava/text/DecimalFormat;

    const-string v2, "##0.0"

    invoke-direct {v1, v2, p2}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    invoke-virtual {p1}, Lcom/github/mikephil/charting/data/Entry;->getVal()F

    move-result p1

    float-to-double p1, p1

    invoke-virtual {v1, p1, p2}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_64

    .line 56
    :cond_51
    :goto_51
    iget-object p2, p0, Lcom/chipsea/view/ChartMarkerView;->tvContent:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/chipsea/view/ChartMarkerView;->_context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v0

    invoke-virtual {p1}, Lcom/github/mikephil/charting/data/Entry;->getVal()F

    move-result p1

    invoke-virtual {v0, p1, v2, v1}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_64
    return-void
.end method

.method public setCurItem(I)V
    .registers 2

    .line 39
    iput p1, p0, Lcom/chipsea/view/ChartMarkerView;->item:I

    return-void
.end method

.method public setUnit(Ljava/lang/String;)V
    .registers 2

    .line 64
    iput-object p1, p0, Lcom/chipsea/view/ChartMarkerView;->unit:Ljava/lang/String;

    return-void
.end method
