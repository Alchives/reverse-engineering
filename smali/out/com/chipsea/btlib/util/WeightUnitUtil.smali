.class public Lcom/chipsea/btlib/util/WeightUnitUtil;
.super Ljava/lang/Object;
.source "WeightUnitUtil.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static JIN2KG(F)F
    .registers 2

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float p0, p0, v0

    return p0
.end method

.method public static KG2JIN(F)F
    .registers 2

    const/high16 v0, 0x40000000    # 2.0f

    mul-float p0, p0, v0

    return p0
.end method

.method public static KG2LB(F)F
    .registers 1

    .line 54
    invoke-static {p0}, Lcom/chipsea/btlib/util/WeightUnitUtil;->KG2LB_WSK(F)F

    move-result p0

    return p0
.end method

.method public static KG2LB_WSK(F)F
    .registers 3

    const/high16 v0, 0x41200000    # 10.0f

    mul-float p0, p0, v0

    const v1, 0x462c3c00    # 11023.0f

    mul-float p0, p0, v1

    const v1, 0x459c4000    # 5000.0f

    div-float/2addr p0, v1

    float-to-int p0, p0

    add-int/lit8 p0, p0, 0x1

    .line 47
    div-int/lit8 p0, p0, 0x2

    mul-int/lit8 p0, p0, 0x2

    int-to-float p0, p0

    div-float/2addr p0, v0

    return p0
.end method

.method public static KG2ST(F)Ljava/lang/String;
    .registers 5

    .line 22
    invoke-static {p0}, Lcom/chipsea/btlib/util/WeightUnitUtil;->KG2LB(F)F

    move-result p0

    const/high16 v0, 0x41600000    # 14.0f

    div-float v1, p0, v0

    float-to-int v1, v1

    rem-float/2addr p0, v0

    .line 25
    new-instance v0, Ljava/math/BigDecimal;

    float-to-double v2, p0

    invoke-direct {v0, v2, v3}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 p0, 0x1

    const/4 v2, 0x4

    .line 26
    invoke-virtual {v0, p0, v2}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object p0

    invoke-virtual {p0}, Ljava/math/BigDecimal;->floatValue()F

    move-result p0

    .line 27
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static LB2KG(F)F
    .registers 2

    const v0, 0x3ee83d43

    mul-float p0, p0, v0

    return p0
.end method

.method public static LB2ST(F)Ljava/lang/String;
    .registers 5

    const/high16 v0, 0x41600000    # 14.0f

    div-float v1, p0, v0

    float-to-int v1, v1

    rem-float/2addr p0, v0

    .line 34
    new-instance v0, Ljava/math/BigDecimal;

    float-to-double v2, p0

    invoke-direct {v0, v2, v3}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 p0, 0x1

    const/4 v2, 0x4

    .line 35
    invoke-virtual {v0, p0, v2}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object p0

    invoke-virtual {p0}, Ljava/math/BigDecimal;->floatValue()F

    move-result p0

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static Parser(BBBZ)Lcom/chipsea/btlib/model/WeightParserReturn;
    .registers 13

    .line 85
    invoke-static {p2}, Lcom/chipsea/btlib/util/BytesUtil;->getUnit(B)Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    move-result-object v0

    if-eqz p3, :cond_b

    .line 88
    invoke-static {p2}, Lcom/chipsea/btlib/util/BytesUtil;->getCloudDigit(B)Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    move-result-object p2

    goto :goto_f

    .line 90
    :cond_b
    invoke-static {p2}, Lcom/chipsea/btlib/util/BytesUtil;->getDigit(B)Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    move-result-object p2

    .line 93
    :goto_f
    new-instance p3, Lcom/chipsea/btlib/model/WeightParserReturn;

    invoke-direct {p3}, Lcom/chipsea/btlib/model/WeightParserReturn;-><init>()V

    const/4 v1, 0x2

    new-array v2, v1, [B

    const/4 v3, 0x0

    aput-byte p0, v2, v3

    const/4 v4, 0x1

    aput-byte p1, v2, v4

    .line 101
    sget-object v5, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;->ONE:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    const/high16 v6, 0x41200000    # 10.0f

    if-ne p2, v5, :cond_2b

    .line 102
    invoke-static {v2}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p2

    int-to-float p2, p2

    div-float/2addr p2, v6

    const/4 v3, 0x1

    goto :goto_3e

    .line 104
    :cond_2b
    sget-object v5, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;->TWO:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    if-ne p2, v5, :cond_39

    .line 105
    invoke-static {v2}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p2

    int-to-float p2, p2

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr p2, v2

    const/4 v3, 0x2

    goto :goto_3e

    .line 108
    :cond_39
    invoke-static {v2}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p2

    int-to-float p2, p2

    .line 110
    :goto_3e
    new-instance v2, Ljava/text/DecimalFormatSymbols;

    invoke-direct {v2}, Ljava/text/DecimalFormatSymbols;-><init>()V

    const/16 v5, 0x2e

    .line 111
    invoke-virtual {v2, v5}, Ljava/text/DecimalFormatSymbols;->setDecimalSeparator(C)V

    .line 113
    new-instance v5, Ljava/math/BigDecimal;

    float-to-double v7, p2

    invoke-direct {v5, v7, v8}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 p2, 0x4

    .line 114
    invoke-virtual {v5, v3, p2}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object v5

    invoke-virtual {v5}, Ljava/math/BigDecimal;->floatValue()F

    move-result v5

    .line 115
    sget-object v7, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->ST:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    if-ne v0, v7, :cond_7b

    .line 116
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    and-int/lit16 p0, p0, 0xff

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    and-int/lit16 p1, p1, 0xff

    int-to-float p1, p1

    div-float/2addr p1, v6

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, p3, Lcom/chipsea/btlib/model/WeightParserReturn;->scaleWeight:Ljava/lang/String;

    goto :goto_b5

    :cond_7b
    if-nez v3, :cond_94

    .line 119
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, ""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    float-to-int p1, v5

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, p3, Lcom/chipsea/btlib/model/WeightParserReturn;->scaleWeight:Ljava/lang/String;

    goto :goto_b5

    :cond_94
    if-ne v3, v4, :cond_a5

    .line 122
    new-instance p0, Ljava/text/DecimalFormat;

    const-string p1, "#0.0"

    invoke-direct {p0, p1, v2}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    float-to-double v1, v5

    .line 123
    invoke-virtual {p0, v1, v2}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    iput-object p0, p3, Lcom/chipsea/btlib/model/WeightParserReturn;->scaleWeight:Ljava/lang/String;

    goto :goto_b5

    :cond_a5
    if-ne v3, v1, :cond_b5

    .line 126
    new-instance p0, Ljava/text/DecimalFormat;

    const-string p1, "#0.00"

    invoke-direct {p0, p1, v2}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    float-to-double v1, v5

    .line 127
    invoke-virtual {p0, v1, v2}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    iput-object p0, p3, Lcom/chipsea/btlib/model/WeightParserReturn;->scaleWeight:Ljava/lang/String;

    .line 133
    :cond_b5
    :goto_b5
    sget-object p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->JIN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    if-ne v0, p0, :cond_c1

    .line 134
    invoke-static {v5}, Lcom/chipsea/btlib/util/WeightUnitUtil;->JIN2KG(F)F

    move-result p0

    float-to-double p0, p0

    iput-wide p0, p3, Lcom/chipsea/btlib/model/WeightParserReturn;->kgWeight:D

    goto :goto_de

    .line 135
    :cond_c1
    sget-object p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->LB:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    if-ne v0, p0, :cond_cd

    .line 136
    invoke-static {v5}, Lcom/chipsea/btlib/util/WeightUnitUtil;->LB2KG(F)F

    move-result p0

    float-to-double p0, p0

    iput-wide p0, p3, Lcom/chipsea/btlib/model/WeightParserReturn;->kgWeight:D

    goto :goto_de

    .line 137
    :cond_cd
    sget-object p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->ST:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    if-ne v0, p0, :cond_db

    .line 138
    iget-object p0, p3, Lcom/chipsea/btlib/model/WeightParserReturn;->scaleWeight:Ljava/lang/String;

    invoke-static {p0}, Lcom/chipsea/btlib/util/WeightUnitUtil;->ST2KG(Ljava/lang/String;)F

    move-result p0

    float-to-double p0, p0

    iput-wide p0, p3, Lcom/chipsea/btlib/model/WeightParserReturn;->kgWeight:D

    goto :goto_de

    :cond_db
    float-to-double p0, v5

    .line 141
    iput-wide p0, p3, Lcom/chipsea/btlib/model/WeightParserReturn;->kgWeight:D

    .line 144
    :goto_de
    new-instance p0, Ljava/math/BigDecimal;

    iget-wide v0, p3, Lcom/chipsea/btlib/model/WeightParserReturn;->kgWeight:D

    invoke-direct {p0, v0, v1}, Ljava/math/BigDecimal;-><init>(D)V

    .line 145
    invoke-virtual {p0, v3, p2}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object p0

    invoke-virtual {p0}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide p0

    iput-wide p0, p3, Lcom/chipsea/btlib/model/WeightParserReturn;->kgWeight:D

    return-object p3
.end method

.method public static ST2KG(Ljava/lang/String;)F
    .registers 3

    const-string v0, ":"

    .line 74
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 75
    array-length v0, p0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_21

    const/4 v0, 0x0

    .line 76
    aget-object v0, p0, v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    mul-int/lit8 v0, v0, 0xe

    int-to-float v0, v0

    const/4 v1, 0x1

    aget-object p0, p0, v1

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    add-float/2addr v0, p0

    .line 77
    invoke-static {v0}, Lcom/chipsea/btlib/util/WeightUnitUtil;->LB2KG(F)F

    move-result p0

    goto :goto_22

    :cond_21
    const/4 p0, 0x0

    :goto_22
    return p0
.end method

.method public static ST2LB(Ljava/lang/String;)F
    .registers 3

    const-string v0, ":"

    .line 65
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 66
    array-length v0, p0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1d

    const/4 v0, 0x0

    .line 67
    aget-object v0, p0, v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    mul-int/lit8 v0, v0, 0xe

    int-to-float v0, v0

    const/4 v1, 0x1

    aget-object p0, p0, v1

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    add-float/2addr v0, p0

    goto :goto_1e

    :cond_1d
    const/4 v0, 0x0

    :goto_1e
    return v0
.end method
