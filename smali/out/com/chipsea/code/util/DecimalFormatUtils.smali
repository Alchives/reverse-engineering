.class public Lcom/chipsea/code/util/DecimalFormatUtils;
.super Ljava/lang/Object;
.source "DecimalFormatUtils.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDecimalNumber(DI)Ljava/lang/String;
    .registers 4

    if-eqz p2, :cond_1d

    const/4 v0, 0x1

    if-eq p2, v0, :cond_18

    const/4 v0, 0x2

    if-eq p2, v0, :cond_13

    const/4 v0, 0x3

    if-eq p2, v0, :cond_e

    const-string p0, ""

    goto :goto_21

    .line 25
    :cond_e
    invoke-static {p0, p1}, Lcom/chipsea/code/util/DecimalFormatUtils;->getThree(D)Ljava/lang/String;

    move-result-object p0

    goto :goto_21

    .line 22
    :cond_13
    invoke-static {p0, p1}, Lcom/chipsea/code/util/DecimalFormatUtils;->getTwo(D)Ljava/lang/String;

    move-result-object p0

    goto :goto_21

    .line 19
    :cond_18
    invoke-static {p0, p1}, Lcom/chipsea/code/util/DecimalFormatUtils;->getOne(D)Ljava/lang/String;

    move-result-object p0

    goto :goto_21

    .line 16
    :cond_1d
    invoke-static {p0, p1}, Lcom/chipsea/code/util/DecimalFormatUtils;->getZero(D)Ljava/lang/String;

    move-result-object p0

    :goto_21
    return-object p0
.end method

.method public static getOne(D)Ljava/lang/String;
    .registers 5

    .line 36
    new-instance v0, Ljava/text/DecimalFormatSymbols;

    invoke-direct {v0}, Ljava/text/DecimalFormatSymbols;-><init>()V

    const/16 v1, 0x2e

    .line 37
    invoke-virtual {v0, v1}, Ljava/text/DecimalFormatSymbols;->setDecimalSeparator(C)V

    .line 38
    new-instance v1, Ljava/text/DecimalFormat;

    const-string v2, "#0.0"

    invoke-direct {v1, v2, v0}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    invoke-virtual {v1, p0, p1}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getOneFloat(F)F
    .registers 4

    .line 51
    new-instance v0, Ljava/math/BigDecimal;

    float-to-double v1, p0

    invoke-direct {v0, v1, v2}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 p0, 0x1

    const/4 v1, 0x4

    .line 52
    invoke-virtual {v0, p0, v1}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object p0

    invoke-virtual {p0}, Ljava/math/BigDecimal;->floatValue()F

    move-result p0

    return p0
.end method

.method public static getThree(D)Ljava/lang/String;
    .registers 5

    .line 46
    new-instance v0, Ljava/text/DecimalFormatSymbols;

    invoke-direct {v0}, Ljava/text/DecimalFormatSymbols;-><init>()V

    const/16 v1, 0x2e

    .line 47
    invoke-virtual {v0, v1}, Ljava/text/DecimalFormatSymbols;->setDecimalSeparator(C)V

    .line 48
    new-instance v1, Ljava/text/DecimalFormat;

    const-string v2, "#0.000"

    invoke-direct {v1, v2, v0}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    invoke-virtual {v1, p0, p1}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getTwo(D)Ljava/lang/String;
    .registers 5

    .line 41
    new-instance v0, Ljava/text/DecimalFormatSymbols;

    invoke-direct {v0}, Ljava/text/DecimalFormatSymbols;-><init>()V

    const/16 v1, 0x2e

    .line 42
    invoke-virtual {v0, v1}, Ljava/text/DecimalFormatSymbols;->setDecimalSeparator(C)V

    .line 43
    new-instance v1, Ljava/text/DecimalFormat;

    const-string v2, "#0.00"

    invoke-direct {v1, v2, v0}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    invoke-virtual {v1, p0, p1}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getZero(D)Ljava/lang/String;
    .registers 4

    .line 31
    new-instance v0, Ljava/text/DecimalFormatSymbols;

    invoke-direct {v0}, Ljava/text/DecimalFormatSymbols;-><init>()V

    const/16 v1, 0x2e

    .line 32
    invoke-virtual {v0, v1}, Ljava/text/DecimalFormatSymbols;->setDecimalSeparator(C)V

    .line 33
    new-instance v0, Ljava/text/DecimalFormat;

    const-string v1, "#0"

    invoke-direct {v0, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0, p1}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
