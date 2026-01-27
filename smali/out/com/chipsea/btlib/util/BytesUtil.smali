.class public Lcom/chipsea/btlib/util/BytesUtil;
.super Ljava/lang/Object;
.source "BytesUtil.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static byteToBit(B)Ljava/lang/String;
    .registers 3

    .line 158
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    shr-int/lit8 v1, p0, 0x7

    and-int/lit8 v1, v1, 0x1

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    shr-int/lit8 v1, p0, 0x6

    and-int/lit8 v1, v1, 0x1

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    shr-int/lit8 v1, p0, 0x5

    and-int/lit8 v1, v1, 0x1

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    shr-int/lit8 v1, p0, 0x4

    and-int/lit8 v1, v1, 0x1

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    shr-int/lit8 v1, p0, 0x3

    and-int/lit8 v1, v1, 0x1

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    shr-int/lit8 v1, p0, 0x2

    and-int/lit8 v1, v1, 0x1

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    shr-int/lit8 v1, p0, 0x1

    and-int/lit8 v1, v1, 0x1

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    shr-int/lit8 p0, p0, 0x0

    and-int/lit8 p0, p0, 0x1

    int-to-byte p0, p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static bytesToHexString([B)Ljava/lang/String;
    .registers 7

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p0, :cond_2f

    .line 45
    array-length v1, p0

    if-gtz v1, :cond_d

    goto :goto_2f

    :cond_d
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 48
    :goto_f
    array-length v3, p0

    if-ge v2, v3, :cond_2a

    .line 49
    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    .line 50
    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    .line 51
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x2

    if-ge v4, v5, :cond_24

    .line 52
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 54
    :cond_24
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 56
    :cond_2a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2f
    :goto_2f
    const/4 p0, 0x0

    return-object p0
.end method

.method public static bytesToInt([B)I
    .registers 2

    .line 83
    invoke-static {p0}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToHexString([B)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x10

    .line 86
    :try_start_6
    invoke-static {p0, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_a
    .catch Ljava/lang/NumberFormatException; {:try_start_6 .. :try_end_a} :catch_b

    goto :goto_c

    :catch_b
    const/4 p0, 0x0

    :goto_c
    return p0
.end method

.method public static bytesToPrintString([B)Ljava/lang/String;
    .registers 6

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p0, :cond_56

    .line 64
    array-length v1, p0

    if-gtz v1, :cond_d

    goto :goto_56

    :cond_d
    const/4 v1, 0x0

    .line 67
    :goto_e
    array-length v2, p0

    if-ge v1, v2, :cond_51

    .line 68
    aget-byte v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    .line 69
    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    .line 70
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x2

    if-ge v3, v4, :cond_33

    .line 71
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "0"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 73
    :cond_33
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "0x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ","

    .line 74
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 76
    :cond_51
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_56
    :goto_56
    const/4 p0, 0x0

    return-object p0
.end method

.method public static changeCloudProperty2Standard(B)B
    .registers 4

    .line 94
    invoke-static {p0}, Lcom/chipsea/btlib/util/BytesUtil;->getUnit(B)Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    move-result-object v0

    .line 95
    invoke-static {p0}, Lcom/chipsea/btlib/util/BytesUtil;->getCloudDigit(B)Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    move-result-object p0

    .line 97
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->JIN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    const-string v2, "000"

    if-ne v0, v1, :cond_22

    .line 98
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "01"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_65

    .line 99
    :cond_22
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->LB:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    if-ne v0, v1, :cond_3a

    .line 100
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "10"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_65

    .line 101
    :cond_3a
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->ST:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    if-ne v0, v1, :cond_52

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "11"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_65

    .line 104
    :cond_52
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "00"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 107
    :goto_65
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;->ONE:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    if-ne p0, v1, :cond_7d

    .line 108
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "001"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_a8

    .line 109
    :cond_7d
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;->TWO:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    if-ne p0, v1, :cond_95

    .line 110
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "101"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_a8

    .line 112
    :cond_95
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "011"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_a8
    const/4 v0, 0x2

    .line 115
    invoke-static {p0, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p0

    int-to-byte p0, p0

    return p0
.end method

.method public static getBooleanArray(B)[B
    .registers 4

    const/16 v0, 0x8

    new-array v0, v0, [B

    const/4 v1, 0x0

    :goto_5
    const/4 v2, 0x7

    if-gt v1, v2, :cond_13

    and-int/lit8 v2, p0, 0x1

    int-to-byte v2, v2

    .line 216
    aput-byte v2, v0, v1

    shr-int/lit8 p0, p0, 0x1

    int-to-byte p0, p0

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_13
    return-object v0
.end method

.method public static getCloudDigit(B)Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;
    .registers 5

    .line 195
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;->TWO:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    .line 197
    invoke-static {p0}, Lcom/chipsea/btlib/util/BytesUtil;->byteToBit(B)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x5

    const/4 v1, 0x7

    .line 198
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v3, "01"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_17

    .line 199
    sget-object p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;->ZERO:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    goto :goto_28

    .line 200
    :cond_17
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string v0, "10"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_26

    .line 201
    sget-object p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;->ONE:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    goto :goto_28

    .line 203
    :cond_26
    sget-object p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;->TWO:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    :goto_28
    return-object p0
.end method

.method public static getCmdId(B)B
    .registers 3

    .line 209
    invoke-static {p0}, Lcom/chipsea/btlib/util/BytesUtil;->byteToBit(B)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x7

    const/16 v1, 0x8

    .line 210
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Byte;->parseByte(Ljava/lang/String;)B

    move-result p0

    return p0
.end method

.method public static getDatasXor([BII)B
    .registers 5

    .line 124
    aget-byte v0, p0, p1

    :goto_2
    add-int/lit8 p1, p1, 0x1

    int-to-byte p1, p1

    if-gt p1, p2, :cond_c

    .line 126
    aget-byte v1, p0, p1

    xor-int/2addr v0, v1

    int-to-byte v0, v0

    goto :goto_2

    :cond_c
    return v0
.end method

.method public static getDeviceTpe4BV2(B)B
    .registers 3

    .line 133
    invoke-static {p0}, Lcom/chipsea/btlib/util/BytesUtil;->byteToBit(B)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x2

    const/4 v1, 0x3

    .line 134
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Byte;->parseByte(Ljava/lang/String;)B

    move-result p0

    return p0
.end method

.method public static getDigit(B)Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;
    .registers 5

    .line 181
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;->ONE:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    .line 183
    invoke-static {p0}, Lcom/chipsea/btlib/util/BytesUtil;->byteToBit(B)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x5

    const/4 v1, 0x7

    .line 184
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v3, "01"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_17

    .line 185
    sget-object p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;->ZERO:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    goto :goto_28

    .line 186
    :cond_17
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string v0, "10"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_26

    .line 187
    sget-object p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;->TWO:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    goto :goto_28

    .line 189
    :cond_26
    sget-object p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;->ONE:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    :goto_28
    return-object p0
.end method

.method public static getMacBytes(Ljava/lang/String;)[B
    .registers 5

    const/4 v0, 0x6

    new-array v0, v0, [B

    const-string v1, ":"

    .line 31
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    .line 33
    :goto_a
    array-length v2, p0

    if-ge v1, v2, :cond_1b

    .line 34
    aget-object v2, p0, v1

    const/16 v3, 0x10

    invoke-static {v2, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    int-to-byte v2, v2

    .line 35
    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_1b
    return-object v0
.end method

.method public static getUnit(B)Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;
    .registers 5

    .line 166
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->KG:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    .line 167
    invoke-static {p0}, Lcom/chipsea/btlib/util/BytesUtil;->byteToBit(B)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x3

    const/4 v1, 0x5

    .line 168
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v3, "01"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_17

    .line 169
    sget-object p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->JIN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    goto :goto_37

    .line 170
    :cond_17
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v3, "10"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_26

    .line 171
    sget-object p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->LB:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    goto :goto_37

    .line 172
    :cond_26
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string v0, "11"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_35

    .line 173
    sget-object p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->ST:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    goto :goto_37

    .line 175
    :cond_35
    sget-object p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->KG:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    :goto_37
    return-object p0
.end method

.method public static putInt([BII)V
    .registers 5

    add-int/lit8 v0, p2, 0x0

    shr-int/lit8 v1, p1, 0x18

    int-to-byte v1, v1

    .line 146
    aput-byte v1, p0, v0

    add-int/lit8 v0, p2, 0x1

    shr-int/lit8 v1, p1, 0x10

    int-to-byte v1, v1

    .line 147
    aput-byte v1, p0, v0

    add-int/lit8 v0, p2, 0x2

    shr-int/lit8 v1, p1, 0x8

    int-to-byte v1, v1

    .line 148
    aput-byte v1, p0, v0

    add-int/lit8 p2, p2, 0x3

    shr-int/lit8 p1, p1, 0x0

    int-to-byte p1, p1

    .line 149
    aput-byte p1, p0, p2

    return-void
.end method

.method public static putShort([BSI)V
    .registers 5

    add-int/lit8 v0, p2, 0x0

    shr-int/lit8 v1, p1, 0x8

    int-to-byte v1, v1

    .line 153
    aput-byte v1, p0, v0

    add-int/lit8 p2, p2, 0x1

    shr-int/lit8 p1, p1, 0x0

    int-to-byte p1, p1

    .line 154
    aput-byte p1, p0, p2

    return-void
.end method

.method public static shortToByteArray(S)[B
    .registers 4

    const/4 v0, 0x2

    new-array v0, v0, [B

    shr-int/lit8 v1, p0, 0x8

    int-to-byte v1, v1

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    shr-int/2addr p0, v2

    int-to-byte p0, p0

    const/4 v1, 0x1

    aput-byte p0, v0, v1

    return-object v0
.end method

.method public static subBytes([BII)[B
    .registers 7

    if-lez p2, :cond_16

    .line 15
    array-length v0, p0

    add-int v1, p1, p2

    if-lt v0, v1, :cond_16

    .line 16
    new-array p2, p2, [B

    move v0, p1

    :goto_a
    if-ge v0, v1, :cond_15

    sub-int v2, v0, p1

    .line 18
    aget-byte v3, p0, v0

    aput-byte v3, p2, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_15
    return-object p2

    :cond_16
    const/4 p0, 0x0

    return-object p0
.end method
