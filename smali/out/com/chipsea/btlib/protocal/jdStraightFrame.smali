.class public Lcom/chipsea/btlib/protocal/jdStraightFrame;
.super Ljava/lang/Object;
.source "jdStraightFrame.java"

# interfaces
.implements Lcom/chipsea/btlib/protocal/iStraightFrame;


# instance fields
.field private bDataCache:[B

.field private fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 11
    iput-object v0, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    return-void
.end method


# virtual methods
.method public getFatScale()Lcom/chipsea/btlib/model/device/CsFatScale;
    .registers 2

    .line 120
    iget-object v0, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    return-object v0
.end method

.method public process([BLjava/lang/String;I)Lcom/chipsea/btlib/protocal/enumProcessResult;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;
        }
    .end annotation

    .line 15
    sget-object p2, Lcom/chipsea/btlib/protocal/enumProcessResult;->Wait_Scale_Data:Lcom/chipsea/btlib/protocal/enumProcessResult;

    if-eqz p1, :cond_11c

    .line 21
    array-length p3, p1

    const/16 v0, 0x14

    if-ne p3, v0, :cond_114

    const/4 p3, 0x0

    .line 25
    aget-byte v1, p1, p3

    const/16 v2, 0x11

    const/4 v3, 0x4

    const/4 v4, 0x1

    if-nez v1, :cond_2c

    .line 27
    aget-byte v0, p1, v4

    if-ne v0, v3, :cond_25

    const/16 p2, 0x1c

    new-array p2, p2, [B

    .line 32
    iput-object p2, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->bDataCache:[B

    const/4 v0, 0x3

    .line 33
    invoke-static {p1, v0, p2, p3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 34
    sget-object p1, Lcom/chipsea/btlib/protocal/enumProcessResult;->Wait_Scale_Data:Lcom/chipsea/btlib/protocal/enumProcessResult;

    :goto_22
    move-object p2, p1

    goto/16 :goto_113

    :cond_25
    const/16 p1, -0xf

    if-ne v0, p1, :cond_113

    .line 36
    sget-object p1, Lcom/chipsea/btlib/protocal/enumProcessResult;->Sync_JDRole_Resp:Lcom/chipsea/btlib/protocal/enumProcessResult;

    goto :goto_22

    :cond_2c
    if-ne v1, v4, :cond_113

    .line 40
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->bDataCache:[B

    if-nez p2, :cond_35

    sget-object p1, Lcom/chipsea/btlib/protocal/enumProcessResult;->Wait_Scale_Data:Lcom/chipsea/btlib/protocal/enumProcessResult;

    return-object p1

    :cond_35
    const/16 v1, 0xb

    .line 42
    invoke-static {p1, v4, p2, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 43
    new-instance p1, Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-direct {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;-><init>()V

    iput-object p1, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    .line 44
    invoke-virtual {p1, p3}, Lcom/chipsea/btlib/model/device/CsFatScale;->setHistoryData(Z)V

    const/4 p1, 0x6

    .line 47
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->bDataCache:[B

    const/4 p3, 0x2

    invoke-static {p2, p1, p3}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object p1

    .line 49
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {p1}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p1

    int-to-double v1, p1

    invoke-virtual {p2, v1, v2}, Lcom/chipsea/btlib/model/device/CsFatScale;->setWeight(D)V

    const/16 p1, 0x8

    .line 53
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->bDataCache:[B

    invoke-static {p2, p1, p3}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    const/16 p1, 0xa

    .line 58
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->bDataCache:[B

    invoke-static {p2, p1, p3}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object p1

    .line 60
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {p1}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p1

    int-to-double v1, p1

    invoke-virtual {p2, v1, v2}, Lcom/chipsea/btlib/model/device/CsFatScale;->setAxunge(D)V

    const/16 p1, 0xc

    .line 64
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->bDataCache:[B

    invoke-static {p2, p1, p3}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    const/16 p1, 0xe

    .line 70
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->bDataCache:[B

    invoke-static {p2, p1, p3}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object p1

    .line 72
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {p1}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p1

    int-to-double v1, p1

    invoke-virtual {p2, v1, v2}, Lcom/chipsea/btlib/model/device/CsFatScale;->setVisceral_fat(D)V

    const/16 p1, 0x10

    .line 76
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->bDataCache:[B

    invoke-static {p2, p1, p3}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object p1

    .line 78
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {p1}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p1

    int-to-double v1, p1

    invoke-virtual {p2, v1, v2}, Lcom/chipsea/btlib/model/device/CsFatScale;->setMuscle(D)V

    const/16 p1, 0x12

    .line 82
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->bDataCache:[B

    invoke-static {p2, p1, p3}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object p1

    .line 84
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {p1}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p1

    int-to-double v1, p1

    invoke-virtual {p2, v1, v2}, Lcom/chipsea/btlib/model/device/CsFatScale;->setBmr(D)V

    .line 88
    iget-object p1, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->bDataCache:[B

    invoke-static {p1, v0, p3}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object p1

    .line 90
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {p1}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p1

    int-to-double v0, p1

    invoke-virtual {p2, v0, v1}, Lcom/chipsea/btlib/model/device/CsFatScale;->setBone(D)V

    const/16 p1, 0x16

    .line 94
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->bDataCache:[B

    invoke-static {p2, p1, p3}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object p1

    .line 96
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {p1}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p1

    int-to-double v0, p1

    invoke-virtual {p2, v0, v1}, Lcom/chipsea/btlib/model/device/CsFatScale;->setWater(D)V

    const/16 p1, 0x18

    .line 100
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->bDataCache:[B

    invoke-static {p2, p1, v4}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    const/16 p1, 0x19

    .line 105
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->bDataCache:[B

    invoke-static {p2, p1, p3}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    .line 108
    iget-object p1, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {p1, v4}, Lcom/chipsea/btlib/model/device/CsFatScale;->setLockFlag(B)V

    .line 109
    iget-object p1, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {p1, v4}, Lcom/chipsea/btlib/model/device/CsFatScale;->setScaleProperty(B)V

    .line 110
    new-instance p1, Ljava/math/BigDecimal;

    iget-object p2, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {p2}, Lcom/chipsea/btlib/model/device/CsFatScale;->getWeight()D

    move-result-wide p2

    invoke-direct {p1, p2, p3}, Ljava/math/BigDecimal;-><init>(D)V

    .line 111
    iget-object p2, p0, Lcom/chipsea/btlib/protocal/jdStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, ""

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p1, v4, v3}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object p1

    invoke-virtual {p1}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p3, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->setScaleWeight(Ljava/lang/String;)V

    .line 112
    sget-object p2, Lcom/chipsea/btlib/protocal/enumProcessResult;->Received_Scale_Data:Lcom/chipsea/btlib/protocal/enumProcessResult;

    :cond_113
    :goto_113
    return-object p2

    .line 22
    :cond_114
    new-instance p1, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;

    const-string p2, "\u5e27\u683c\u5f0f\u9519\u8bef -- \u5305\u957f\u5ea6\u4e0d\u5bf9"

    invoke-direct {p1, p2}, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 18
    :cond_11c
    new-instance p1, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;

    const-string p2, "\u5e27\u683c\u5f0f\u9519\u8bef -- \u5e27\u4e3a\u7a7a"

    invoke-direct {p1, p2}, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
