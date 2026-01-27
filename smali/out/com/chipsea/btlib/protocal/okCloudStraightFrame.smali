.class public Lcom/chipsea/btlib/protocal/okCloudStraightFrame;
.super Ljava/lang/Object;
.source "okCloudStraightFrame.java"

# interfaces
.implements Lcom/chipsea/btlib/protocal/iStraightFrame;


# instance fields
.field private fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput-object v0, p0, Lcom/chipsea/btlib/protocal/okCloudStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    return-void
.end method

.method private changeCloudProperty2Standard(B)B
    .registers 5

    .line 102
    invoke-static {p1}, Lcom/chipsea/btlib/util/BytesUtil;->getUnit(B)Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    move-result-object v0

    .line 103
    invoke-static {p1}, Lcom/chipsea/btlib/util/BytesUtil;->getCloudDigit(B)Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    move-result-object p1

    .line 105
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->JIN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    const-string v2, "000"

    if-ne v0, v1, :cond_22

    .line 106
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

    .line 107
    :cond_22
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->LB:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    if-ne v0, v1, :cond_3a

    .line 108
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

    .line 109
    :cond_3a
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->ST:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    if-ne v0, v1, :cond_52

    .line 110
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

    .line 112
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

    .line 115
    :goto_65
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;->ONE:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    if-ne p1, v1, :cond_7d

    .line 116
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "001"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_a8

    .line 117
    :cond_7d
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;->TWO:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    if-ne p1, v1, :cond_95

    .line 118
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "101"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_a8

    .line 120
    :cond_95
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "011"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_a8
    const/4 v0, 0x2

    .line 123
    invoke-static {p1, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p1

    int-to-byte p1, p1

    return p1
.end method


# virtual methods
.method public getFatScale()Lcom/chipsea/btlib/model/device/CsFatScale;
    .registers 2

    .line 128
    iget-object v0, p0, Lcom/chipsea/btlib/protocal/okCloudStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    return-object v0
.end method

.method public process([BLjava/lang/String;I)Lcom/chipsea/btlib/protocal/enumProcessResult;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;
        }
    .end annotation

    .line 24
    sget-object v0, Lcom/chipsea/btlib/protocal/enumProcessResult;->Wait_Scale_Data:Lcom/chipsea/btlib/protocal/enumProcessResult;

    if-eqz p1, :cond_141

    .line 32
    array-length v0, p1

    const/16 v1, 0xe

    if-lt v0, v1, :cond_139

    const/4 v0, 0x0

    .line 36
    aget-byte v1, p1, v0

    const/4 v2, 0x3

    const/4 v3, 0x6

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-ne v1, v4, :cond_18

    aget-byte v1, p1, v5

    if-nez v1, :cond_18

    const/4 v1, 0x1

    goto :goto_2d

    .line 38
    :cond_18
    aget-byte v1, p1, v0

    if-ne v1, v3, :cond_22

    aget-byte v1, p1, v5

    if-ne v1, v2, :cond_22

    :goto_20
    const/4 v1, 0x0

    goto :goto_2d

    .line 40
    :cond_22
    aget-byte v1, p1, v0

    if-ne v1, v3, :cond_131

    aget-byte v1, p1, v5

    const/16 v6, 0x23

    if-ne v1, v6, :cond_131

    goto :goto_20

    .line 46
    :goto_2d
    new-instance v6, Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-direct {v6}, Lcom/chipsea/btlib/model/device/CsFatScale;-><init>()V

    iput-object v6, p0, Lcom/chipsea/btlib/protocal/okCloudStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    .line 47
    invoke-virtual {v6, v1}, Lcom/chipsea/btlib/model/device/CsFatScale;->setDeviceType(I)V

    .line 48
    sget-object v6, Lcom/chipsea/btlib/model/BtGattAttr;->CHIPSEA_CHAR_RX_UUID:Ljava/lang/String;

    invoke-virtual {p2, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    const/4 v7, 0x4

    if-eqz v6, :cond_50

    .line 49
    iget-object v2, p0, Lcom/chipsea/btlib/protocal/okCloudStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {v2, v0}, Lcom/chipsea/btlib/model/device/CsFatScale;->setLockFlag(B)V

    .line 50
    iget-object v2, p0, Lcom/chipsea/btlib/protocal/okCloudStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v3}, Lcom/chipsea/btlib/model/device/CsFatScale;->setWeighingDate(Ljava/util/Date;)V

    goto :goto_c6

    .line 52
    :cond_50
    iget-object v6, p0, Lcom/chipsea/btlib/protocal/okCloudStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {v6, v5}, Lcom/chipsea/btlib/model/device/CsFatScale;->setLockFlag(B)V

    new-array v6, v4, [B

    .line 53
    aget-byte v2, p1, v2

    aput-byte v2, v6, v0

    aget-byte v2, p1, v4

    aput-byte v2, v6, v5

    invoke-static {v6}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v2

    .line 56
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "-"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-byte v8, p1, v7

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v6, 0x5

    aget-byte v6, p1, v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-byte v3, p1, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v6, 0x7

    aget-byte v6, p1, v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x8

    aget-byte v3, p1, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 58
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v6, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v3, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 59
    new-instance v6, Ljava/util/Date;

    invoke-direct {v6}, Ljava/util/Date;-><init>()V

    .line 61
    :try_start_b8
    invoke-virtual {v3, v2}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v6
    :try_end_bc
    .catch Ljava/text/ParseException; {:try_start_b8 .. :try_end_bc} :catch_bd

    goto :goto_c1

    :catch_bd
    move-exception v2

    .line 63
    invoke-virtual {v2}, Ljava/text/ParseException;->printStackTrace()V

    .line 65
    :goto_c1
    iget-object v2, p0, Lcom/chipsea/btlib/protocal/okCloudStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {v2, v6}, Lcom/chipsea/btlib/model/device/CsFatScale;->setWeighingDate(Ljava/util/Date;)V

    .line 68
    :goto_c6
    iget-object v2, p0, Lcom/chipsea/btlib/protocal/okCloudStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {v2, v0}, Lcom/chipsea/btlib/model/device/CsFatScale;->setHistoryData(Z)V

    .line 69
    sget-object v2, Lcom/chipsea/btlib/model/BtGattAttr;->BODY_COMPOSITION_HISTORY:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p2

    if-nez p2, :cond_d8

    .line 70
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/okCloudStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {p2, v5}, Lcom/chipsea/btlib/model/device/CsFatScale;->setHistoryData(Z)V

    :cond_d8
    if-nez v1, :cond_f7

    new-array p2, v4, [B

    const/16 v1, 0xa

    .line 74
    aget-byte v1, p1, v1

    aput-byte v1, p2, v0

    const/16 v0, 0x9

    aget-byte v0, p1, v0

    aput-byte v0, p2, v5

    invoke-static {p2}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p2

    int-to-float p2, p2

    const v0, 0x3dcccccd    # 0.1f

    mul-float p2, p2, v0

    .line 76
    iget-object v0, p0, Lcom/chipsea/btlib/protocal/okCloudStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {v0, p2}, Lcom/chipsea/btlib/model/device/CsFatScale;->setImpedance(F)V

    :cond_f7
    const/16 p2, 0xf

    .line 86
    aget-byte p2, p1, p2

    const v0, 0x3b710da0

    if-eq p3, v0, :cond_107

    const v0, 0x41cdb401

    if-ne p3, v0, :cond_106

    goto :goto_107

    :cond_106
    move v7, p2

    :cond_107
    :goto_107
    const/16 p2, 0xc

    .line 92
    aget-byte p2, p1, p2

    const/16 p3, 0xb

    aget-byte p1, p1, p3

    invoke-static {p2, p1, v7, v5}, Lcom/chipsea/btlib/util/WeightUnitUtil;->Parser(BBBZ)Lcom/chipsea/btlib/model/WeightParserReturn;

    move-result-object p1

    .line 93
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/okCloudStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    iget-wide v0, p1, Lcom/chipsea/btlib/model/WeightParserReturn;->kgWeight:D

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    mul-double v0, v0, v2

    invoke-virtual {p2, v0, v1}, Lcom/chipsea/btlib/model/device/CsFatScale;->setWeight(D)V

    .line 94
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/okCloudStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    iget-object p1, p1, Lcom/chipsea/btlib/model/WeightParserReturn;->scaleWeight:Ljava/lang/String;

    invoke-virtual {p2, p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->setScaleWeight(Ljava/lang/String;)V

    .line 95
    iget-object p1, p0, Lcom/chipsea/btlib/protocal/okCloudStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-direct {p0, v7}, Lcom/chipsea/btlib/protocal/okCloudStraightFrame;->changeCloudProperty2Standard(B)B

    move-result p2

    invoke-virtual {p1, p2}, Lcom/chipsea/btlib/model/device/CsFatScale;->setScaleProperty(B)V

    .line 97
    sget-object p1, Lcom/chipsea/btlib/protocal/enumProcessResult;->Received_Scale_Data:Lcom/chipsea/btlib/protocal/enumProcessResult;

    return-object p1

    .line 43
    :cond_131
    new-instance p1, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;

    const-string p2, "\u5e27\u683c\u5f0f\u9519\u8bef -- \u7c7b\u578b\u4e0d\u5bf9"

    invoke-direct {p1, p2}, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 33
    :cond_139
    new-instance p1, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;

    const-string p2, "\u5e27\u683c\u5f0f\u9519\u8bef -- \u5e27\u957f\u5ea6\u4e0d\u5bf9"

    invoke-direct {p1, p2}, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 29
    :cond_141
    new-instance p1, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;

    const-string p2, "\u5e27\u683c\u5f0f\u9519\u8bef -- \u5e27\u4e3a\u7a7a"

    invoke-direct {p1, p2}, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
