.class public Lcom/chipsea/btlib/protocal/aliStraightFrame;
.super Ljava/lang/Object;
.source "aliStraightFrame.java"

# interfaces
.implements Lcom/chipsea/btlib/protocal/iStraightFrame;


# instance fields
.field private fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 19
    iput-object v0, p0, Lcom/chipsea/btlib/protocal/aliStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    return-void
.end method


# virtual methods
.method public getFatScale()Lcom/chipsea/btlib/model/device/CsFatScale;
    .registers 2

    .line 87
    iget-object v0, p0, Lcom/chipsea/btlib/protocal/aliStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    return-object v0
.end method

.method public process([BLjava/lang/String;I)Lcom/chipsea/btlib/protocal/enumProcessResult;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;
        }
    .end annotation

    .line 23
    sget-object p3, Lcom/chipsea/btlib/protocal/enumProcessResult;->Wait_Scale_Data:Lcom/chipsea/btlib/protocal/enumProcessResult;

    if-eqz p1, :cond_130

    .line 31
    array-length p3, p1

    const/16 v0, 0xe

    if-lt p3, v0, :cond_128

    const/4 p3, 0x0

    .line 35
    aget-byte v0, p1, p3

    const/4 v1, 0x3

    const/4 v2, 0x6

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne v0, v3, :cond_18

    aget-byte v0, p1, v4

    if-nez v0, :cond_18

    const/4 v0, 0x1

    goto :goto_2d

    .line 37
    :cond_18
    aget-byte v0, p1, p3

    if-ne v0, v2, :cond_22

    aget-byte v0, p1, v4

    if-ne v0, v1, :cond_22

    :goto_20
    const/4 v0, 0x0

    goto :goto_2d

    .line 39
    :cond_22
    aget-byte v0, p1, p3

    if-ne v0, v2, :cond_120

    aget-byte v0, p1, v4

    const/16 v5, 0x23

    if-ne v0, v5, :cond_120

    goto :goto_20

    .line 45
    :goto_2d
    new-instance v5, Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-direct {v5}, Lcom/chipsea/btlib/model/device/CsFatScale;-><init>()V

    iput-object v5, p0, Lcom/chipsea/btlib/protocal/aliStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    .line 46
    invoke-virtual {v5, v4}, Lcom/chipsea/btlib/model/device/CsFatScale;->setLockFlag(B)V

    .line 47
    iget-object v5, p0, Lcom/chipsea/btlib/protocal/aliStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {v5, v0}, Lcom/chipsea/btlib/model/device/CsFatScale;->setDeviceType(I)V

    new-array v5, v3, [B

    .line 48
    aget-byte v1, p1, v1

    aput-byte v1, v5, p3

    aget-byte v1, p1, v3

    aput-byte v1, v5, v4

    invoke-static {v5}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v1

    .line 51
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "-"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v6, 0x4

    aget-byte v7, p1, v6

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v5, 0x5

    aget-byte v7, p1, v5

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, " "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-byte v2, p1, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v7, 0x7

    aget-byte v7, p1, v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x8

    aget-byte v2, p1, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 53
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v7, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v2, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 54
    new-instance v7, Ljava/util/Date;

    invoke-direct {v7}, Ljava/util/Date;-><init>()V

    .line 56
    :try_start_a0
    invoke-virtual {v2, v1}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v7
    :try_end_a4
    .catch Ljava/text/ParseException; {:try_start_a0 .. :try_end_a4} :catch_a5

    goto :goto_a9

    :catch_a5
    move-exception v1

    .line 58
    invoke-virtual {v1}, Ljava/text/ParseException;->printStackTrace()V

    .line 60
    :goto_a9
    iget-object v1, p0, Lcom/chipsea/btlib/protocal/aliStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {v1, v7}, Lcom/chipsea/btlib/model/device/CsFatScale;->setWeighingDate(Ljava/util/Date;)V

    .line 62
    iget-object v1, p0, Lcom/chipsea/btlib/protocal/aliStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {v1, p3}, Lcom/chipsea/btlib/model/device/CsFatScale;->setHistoryData(Z)V

    .line 63
    sget-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->BODY_COMPOSITION_HISTORY:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p2

    if-nez p2, :cond_c0

    .line 64
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/aliStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {p2, v4}, Lcom/chipsea/btlib/model/device/CsFatScale;->setHistoryData(Z)V

    :cond_c0
    if-nez v0, :cond_df

    new-array p2, v3, [B

    const/16 v0, 0xa

    .line 68
    aget-byte v0, p1, v0

    aput-byte v0, p2, p3

    const/16 v0, 0x9

    aget-byte v0, p1, v0

    aput-byte v0, p2, v4

    invoke-static {p2}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p2

    int-to-float p2, p2

    const v0, 0x3dcccccd    # 0.1f

    mul-float p2, p2, v0

    .line 70
    iget-object v0, p0, Lcom/chipsea/btlib/protocal/aliStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {v0, p2}, Lcom/chipsea/btlib/model/device/CsFatScale;->setImpedance(F)V

    :cond_df
    new-array p2, v3, [B

    const/16 v0, 0xc

    .line 72
    aget-byte v0, p1, v0

    aput-byte v0, p2, p3

    const/16 p3, 0xb

    aget-byte p1, p1, p3

    aput-byte p1, p2, v4

    invoke-static {p2}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p1

    int-to-float p1, p1

    const p2, 0x3c23d70a    # 0.01f

    mul-float p1, p1, p2

    .line 74
    new-instance p2, Ljava/math/BigDecimal;

    float-to-double v0, p1

    invoke-direct {p2, v0, v1}, Ljava/math/BigDecimal;-><init>(D)V

    .line 75
    invoke-virtual {p2, v3, v6}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object p1

    invoke-virtual {p1}, Ljava/math/BigDecimal;->floatValue()F

    move-result p1

    .line 77
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/aliStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {p1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/chipsea/btlib/model/device/CsFatScale;->setScaleWeight(Ljava/lang/String;)V

    .line 78
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/aliStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    const/high16 p3, 0x41200000    # 10.0f

    mul-float p1, p1, p3

    float-to-double v0, p1

    invoke-virtual {p2, v0, v1}, Lcom/chipsea/btlib/model/device/CsFatScale;->setWeight(D)V

    .line 79
    iget-object p1, p0, Lcom/chipsea/btlib/protocal/aliStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {p1, v5}, Lcom/chipsea/btlib/model/device/CsFatScale;->setScaleProperty(B)V

    .line 80
    sget-object p1, Lcom/chipsea/btlib/protocal/enumProcessResult;->Received_Scale_Data:Lcom/chipsea/btlib/protocal/enumProcessResult;

    return-object p1

    .line 42
    :cond_120
    new-instance p1, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;

    const-string p2, "\u5e27\u683c\u5f0f\u9519\u8bef -- \u7c7b\u578b\u4e0d\u5bf9"

    invoke-direct {p1, p2}, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 32
    :cond_128
    new-instance p1, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;

    const-string p2, "\u5e27\u683c\u5f0f\u9519\u8bef -- \u5e27\u957f\u5ea6\u4e0d\u5bf9"

    invoke-direct {p1, p2}, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 28
    :cond_130
    new-instance p1, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;

    const-string p2, "\u5e27\u683c\u5f0f\u9519\u8bef -- \u5e27\u4e3a\u7a7a"

    invoke-direct {p1, p2}, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
