.class public Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;
.super Ljava/lang/Object;
.source "chipseaBroadcastFrame.java"


# instance fields
.field public cmdId:B

.field public dataLength:B

.field public deviceType:B

.field public mac:Ljava/lang/String;

.field public measureSeqNo:I

.field public procotalType:Ljava/lang/String;

.field public productId:I

.field public r1:F

.field public scaleProperty:B

.field public scaleWeight:Ljava/lang/String;

.field public version:B

.field public weight:D


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 5

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 55
    iput-byte v0, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->version:B

    const/4 v1, 0x1

    .line 56
    iput-byte v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->deviceType:B

    .line 57
    iput-byte v0, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->cmdId:B

    const-wide/16 v1, 0x0

    .line 58
    iput-wide v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->weight:D

    .line 59
    iput v0, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->productId:I

    .line 60
    iput-object p1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->mac:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>([BLjava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;
        }
    .end annotation

    .line 205
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_36

    const/4 v0, 0x0

    .line 211
    aget-byte v1, p1, v0

    const/16 v2, -0x36

    if-ne v1, v2, :cond_1b

    const/4 v0, 0x1

    .line 212
    aget-byte v0, p1, v0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_17

    .line 214
    invoke-direct {p0, p1, p2}, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->okokBroadcastParser([BLjava/lang/String;)V

    goto :goto_2d

    .line 216
    :cond_17
    invoke-direct {p0, p1, p2}, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->okokParser([BLjava/lang/String;)V

    goto :goto_2d

    .line 218
    :cond_1b
    aget-byte v1, p1, v0

    const/4 v2, -0x1

    if-ne v1, v2, :cond_24

    .line 219
    invoke-direct {p0, p1, p2}, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->okokCloudParser([BLjava/lang/String;)V

    goto :goto_2d

    .line 220
    :cond_24
    aget-byte v0, p1, v0

    const/16 v1, -0x40

    if-ne v0, v1, :cond_2e

    .line 221
    invoke-direct {p0, p1, p2}, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->okokBroadcasetV2Parser([BLjava/lang/String;)V

    :goto_2d
    return-void

    .line 223
    :cond_2e
    new-instance p1, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;

    const-string p2, "\u5e27\u683c\u5f0f\u9519\u8bef -- \u5e27\u5934\u9519\u8bef"

    invoke-direct {p1, p2}, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 208
    :cond_36
    new-instance p1, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;

    const-string p2, "\u5e27\u683c\u5f0f\u9519\u8bef -- \u5e27\u4e3a\u7a7a"

    invoke-direct {p1, p2}, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private okokBroadcasetV2Parser([BLjava/lang/String;)V
    .registers 8

    .line 174
    iput-object p2, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->mac:Ljava/lang/String;

    const/4 p2, 0x1

    .line 175
    iput-byte p2, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->version:B

    const/16 v0, 0x8

    .line 176
    iput-byte v0, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->dataLength:B

    .line 178
    aget-byte v0, p1, v0

    iput-byte v0, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleProperty:B

    .line 179
    invoke-static {v0}, Lcom/chipsea/btlib/util/BytesUtil;->getCmdId(B)B

    move-result v0

    iput-byte v0, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->cmdId:B

    const/4 v0, 0x6

    const/4 v1, 0x2

    .line 180
    invoke-static {p1, v0, v1}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v0

    .line 181
    invoke-static {v0}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v0

    iput v0, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->productId:I

    .line 182
    iget-byte v0, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->cmdId:B

    const/4 v2, 0x0

    if-nez v0, :cond_32

    .line 183
    iput v2, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->measureSeqNo:I

    const-wide/16 p1, 0x0

    .line 184
    iput-wide p1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->weight:D

    const-string p1, ""

    .line 185
    iput-object p1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleWeight:Ljava/lang/String;

    const/4 p1, 0x0

    .line 186
    iput p1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->r1:F

    goto :goto_5a

    .line 188
    :cond_32
    aget-byte p2, p1, p2

    and-int/lit16 p2, p2, 0xff

    iput p2, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->measureSeqNo:I

    .line 189
    aget-byte p2, p1, v1

    const/4 v0, 0x3

    aget-byte v0, p1, v0

    iget-byte v3, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleProperty:B

    invoke-static {p2, v0, v3, v2}, Lcom/chipsea/btlib/util/WeightUnitUtil;->Parser(BBBZ)Lcom/chipsea/btlib/model/WeightParserReturn;

    move-result-object p2

    .line 190
    iget-wide v3, p2, Lcom/chipsea/btlib/model/WeightParserReturn;->kgWeight:D

    iput-wide v3, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->weight:D

    .line 191
    iget-object p2, p2, Lcom/chipsea/btlib/model/WeightParserReturn;->scaleWeight:Ljava/lang/String;

    iput-object p2, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleWeight:Ljava/lang/String;

    const/4 p2, 0x4

    .line 193
    invoke-static {p1, p2, v1}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object p1

    .line 194
    invoke-static {p1}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x41200000    # 10.0f

    div-float/2addr p1, p2

    iput p1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->r1:F

    .line 196
    :goto_5a
    iget-byte p1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleProperty:B

    invoke-static {p1}, Lcom/chipsea/btlib/util/BytesUtil;->getDeviceTpe4BV2(B)B

    move-result p1

    if-nez p1, :cond_65

    .line 197
    iput-byte v2, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->deviceType:B

    goto :goto_67

    .line 199
    :cond_65
    iput-byte v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->deviceType:B

    :goto_67
    return-void
.end method

.method private okokBroadcastParser([BLjava/lang/String;)V
    .registers 7

    .line 117
    iput-object p2, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->mac:Ljava/lang/String;

    const/4 p2, 0x1

    .line 118
    aget-byte p2, p1, p2

    iput-byte p2, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->version:B

    const/4 p2, 0x2

    .line 119
    aget-byte v0, p1, p2

    iput-byte v0, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->dataLength:B

    const/4 v0, 0x3

    const/4 v1, 0x4

    .line 121
    invoke-static {p1, v0, v1}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v0

    .line 122
    invoke-static {v0}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v0

    iput v0, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->productId:I

    const/4 v0, 0x7

    .line 123
    aget-byte v0, p1, v0

    const/4 v1, 0x0

    if-nez v0, :cond_21

    .line 124
    iput-byte v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->deviceType:B

    goto :goto_23

    .line 126
    :cond_21
    iput-byte p2, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->deviceType:B

    :goto_23
    const/16 v0, 0x8

    .line 128
    aget-byte v0, p1, v0

    iput-byte v0, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleProperty:B

    .line 129
    invoke-static {v0}, Lcom/chipsea/btlib/util/BytesUtil;->getCmdId(B)B

    move-result v0

    iput-byte v0, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->cmdId:B

    if-lez v0, :cond_60

    const/16 v0, 0x9

    .line 131
    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->measureSeqNo:I

    const/16 v0, 0xa

    .line 133
    aget-byte v0, p1, v0

    const/16 v2, 0xb

    aget-byte v2, p1, v2

    iget-byte v3, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleProperty:B

    invoke-static {v0, v2, v3, v1}, Lcom/chipsea/btlib/util/WeightUnitUtil;->Parser(BBBZ)Lcom/chipsea/btlib/model/WeightParserReturn;

    move-result-object v0

    .line 134
    iget-wide v1, v0, Lcom/chipsea/btlib/model/WeightParserReturn;->kgWeight:D

    iput-wide v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->weight:D

    .line 135
    iget-object v0, v0, Lcom/chipsea/btlib/model/WeightParserReturn;->scaleWeight:Ljava/lang/String;

    iput-object v0, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleWeight:Ljava/lang/String;

    const/16 v0, 0xc

    .line 137
    invoke-static {p1, v0, p2}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object p1

    .line 138
    invoke-static {p1}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x41200000    # 10.0f

    div-float/2addr p1, p2

    iput p1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->r1:F

    goto :goto_6d

    .line 140
    :cond_60
    iput v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->measureSeqNo:I

    const-wide/16 p1, 0x0

    .line 141
    iput-wide p1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->weight:D

    const-string p1, ""

    .line 142
    iput-object p1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleWeight:Ljava/lang/String;

    const/4 p1, 0x0

    .line 143
    iput p1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->r1:F

    :goto_6d
    return-void
.end method

.method private okokCloudParser([BLjava/lang/String;)V
    .registers 9

    .line 151
    iput-object p2, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->mac:Ljava/lang/String;

    const/4 p2, 0x1

    .line 152
    iput-byte p2, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->deviceType:B

    const/4 v0, 0x2

    .line 153
    aget-byte v1, p1, v0

    iput-byte v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->version:B

    const/4 v1, 0x3

    .line 154
    aget-byte v2, p1, v1

    iput-byte v2, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleProperty:B

    const/4 v2, 0x0

    .line 155
    iput-byte v2, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->cmdId:B

    const/4 v3, 0x6

    const/4 v4, 0x4

    .line 157
    invoke-static {p1, v3, v4}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v3

    .line 158
    aget-byte v2, v3, v2

    const/4 v5, -0x6

    if-ne v2, v5, :cond_34

    aget-byte v2, v3, p2

    const/4 v5, -0x5

    if-ne v2, v5, :cond_34

    aget-byte v0, v3, v0

    const/4 v2, -0x4

    if-ne v0, v2, :cond_34

    aget-byte v0, v3, v1

    const/4 v1, -0x3

    if-ne v0, v1, :cond_34

    const v0, 0x3b710da0

    .line 160
    iput v0, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->productId:I

    .line 161
    iput-byte v4, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleProperty:B

    goto :goto_41

    .line 163
    :cond_34
    invoke-static {v3}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v0

    iput v0, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->productId:I

    const v1, 0x41cdb401

    if-ne v0, v1, :cond_41

    .line 164
    iput-byte v4, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleProperty:B

    :cond_41
    :goto_41
    const/4 v0, 0x5

    .line 167
    aget-byte v0, p1, v0

    aget-byte p1, p1, v4

    iget-byte v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleProperty:B

    invoke-static {v0, p1, v1, p2}, Lcom/chipsea/btlib/util/WeightUnitUtil;->Parser(BBBZ)Lcom/chipsea/btlib/model/WeightParserReturn;

    move-result-object p1

    .line 168
    iget-wide v0, p1, Lcom/chipsea/btlib/model/WeightParserReturn;->kgWeight:D

    iput-wide v0, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->weight:D

    .line 169
    iget-object p1, p1, Lcom/chipsea/btlib/model/WeightParserReturn;->scaleWeight:Ljava/lang/String;

    iput-object p1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleWeight:Ljava/lang/String;

    .line 170
    iget-byte p1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleProperty:B

    invoke-static {p1}, Lcom/chipsea/btlib/util/BytesUtil;->changeCloudProperty2Standard(B)B

    move-result p1

    iput-byte p1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleProperty:B

    return-void
.end method

.method private okokParser([BLjava/lang/String;)V
    .registers 12

    .line 64
    iput-object p2, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->mac:Ljava/lang/String;

    const/4 p2, 0x1

    .line 65
    aget-byte p2, p1, p2

    iput-byte p2, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->version:B

    const/4 v0, 0x2

    .line 66
    aget-byte v1, p1, v0

    iput-byte v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->dataLength:B

    const/4 v1, 0x3

    const/16 v2, 0x11

    const/16 v3, 0x10

    const/4 v4, 0x4

    if-eq p2, v3, :cond_20

    if-eq p2, v2, :cond_17

    goto :goto_2a

    .line 75
    :cond_17
    aget-byte v1, p1, v1

    iput-byte v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleProperty:B

    .line 76
    aget-byte v1, p1, v4

    iput-byte v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->deviceType:B

    goto :goto_2a

    .line 69
    :cond_20
    aget-byte v1, p1, v1

    iput-byte v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->deviceType:B

    .line 70
    aget-byte v1, p1, v4

    iput-byte v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->cmdId:B

    .line 71
    iput-byte v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleProperty:B

    .line 80
    :goto_2a
    iget-byte v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->deviceType:B

    const/4 v5, 0x7

    const/4 v6, 0x0

    const/4 v7, 0x6

    const/4 v8, 0x5

    if-nez v1, :cond_6e

    if-eq p2, v3, :cond_5c

    if-eq p2, v2, :cond_37

    goto :goto_95

    .line 89
    :cond_37
    iget-byte p2, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleProperty:B

    invoke-static {p2}, Lcom/chipsea/btlib/util/BytesUtil;->getCmdId(B)B

    move-result p2

    iput-byte p2, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->cmdId:B

    .line 90
    aget-byte p2, p1, v8

    aget-byte v0, p1, v7

    iget-byte v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleProperty:B

    invoke-static {p2, v0, v1, v6}, Lcom/chipsea/btlib/util/WeightUnitUtil;->Parser(BBBZ)Lcom/chipsea/btlib/model/WeightParserReturn;

    move-result-object p2

    .line 91
    iget-wide v0, p2, Lcom/chipsea/btlib/model/WeightParserReturn;->kgWeight:D

    iput-wide v0, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->weight:D

    .line 92
    iget-object p2, p2, Lcom/chipsea/btlib/model/WeightParserReturn;->scaleWeight:Ljava/lang/String;

    iput-object p2, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleWeight:Ljava/lang/String;

    .line 94
    invoke-static {p1, v5, v4}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object p1

    .line 96
    invoke-static {p1}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p1

    iput p1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->productId:I

    goto :goto_95

    :cond_5c
    const/16 p2, 0x8

    .line 84
    invoke-static {p1, p2, v0}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object p1

    .line 86
    invoke-static {p1}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x41200000    # 10.0f

    div-float/2addr p1, p2

    float-to-double p1, p1

    iput-wide p1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->weight:D

    goto :goto_95

    .line 101
    :cond_6e
    invoke-static {p1, v8, v0}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    .line 105
    iget-byte p2, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleProperty:B

    invoke-static {p2}, Lcom/chipsea/btlib/util/BytesUtil;->getCmdId(B)B

    move-result p2

    iput-byte p2, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->cmdId:B

    .line 106
    aget-byte p2, p1, v8

    aget-byte v0, p1, v7

    iget-byte v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleProperty:B

    invoke-static {p2, v0, v1, v6}, Lcom/chipsea/btlib/util/WeightUnitUtil;->Parser(BBBZ)Lcom/chipsea/btlib/model/WeightParserReturn;

    move-result-object p2

    .line 107
    iget-wide v0, p2, Lcom/chipsea/btlib/model/WeightParserReturn;->kgWeight:D

    iput-wide v0, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->weight:D

    .line 108
    iget-object p2, p2, Lcom/chipsea/btlib/model/WeightParserReturn;->scaleWeight:Ljava/lang/String;

    iput-object p2, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleWeight:Ljava/lang/String;

    .line 110
    invoke-static {p1, v5, v4}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object p1

    .line 111
    invoke-static {p1}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p1

    iput p1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->productId:I

    :goto_95
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 4

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "chipseaBroadcastFrame{deviceType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-byte v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->deviceType:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", cmdId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-byte v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->cmdId:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", weight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->weight:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", productId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->productId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", procotalType=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->procotalType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", scaleWeight=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleWeight:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", scaleProperty="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-byte v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleProperty:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", measureSeqNo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->measureSeqNo:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", version="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-byte v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->version:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", r1="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->r1:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
