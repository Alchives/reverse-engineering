.class public Lcom/chipsea/btlib/protocal/chipseaStraightFrame;
.super Ljava/lang/Object;
.source "chipseaStraightFrame.java"

# interfaces
.implements Lcom/chipsea/btlib/protocal/iStraightFrame;


# instance fields
.field private fatConfirm:Lcom/chipsea/btlib/model/device/CsFatConfirm;

.field private fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

.field private lstBuffer:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Byte;",
            "[B>;"
        }
    .end annotation
.end field

.field private lstHistoryBuffer:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Byte;",
            "[B>;"
        }
    .end annotation
.end field

.field private lstRoleBuffer:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 15
    iput-object v0, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    .line 16
    iput-object v0, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatConfirm:Lcom/chipsea/btlib/model/device/CsFatConfirm;

    .line 19
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstBuffer:Ljava/util/HashMap;

    .line 22
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstHistoryBuffer:Ljava/util/HashMap;

    .line 24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstRoleBuffer:Ljava/util/ArrayList;

    return-void
.end method

.method private ConverList2ByteArray(Ljava/util/ArrayList;)[B
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;)[B"
        }
    .end annotation

    .line 44
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v0, :cond_18

    .line 47
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Byte;

    invoke-virtual {v3}, Ljava/lang/Byte;->byteValue()B

    move-result v3

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_18
    return-object v1
.end method

.method private ConvertMap2ByteArray(Z)[B
    .registers 5

    const/4 v0, 0x0

    new-array v1, v0, [B

    if-eqz p1, :cond_21

    .line 63
    :goto_5
    iget-object p1, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstHistoryBuffer:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->size()I

    move-result p1

    if-ge v0, p1, :cond_3d

    .line 64
    iget-object p1, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstHistoryBuffer:Ljava/util/HashMap;

    add-int/lit8 v0, v0, 0x1

    int-to-byte v2, v0

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    invoke-direct {p0, v1, p1}, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->concat([B[B)[B

    move-result-object v1

    goto :goto_5

    .line 67
    :cond_21
    :goto_21
    iget-object p1, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstBuffer:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->size()I

    move-result p1

    if-ge v0, p1, :cond_3d

    .line 68
    iget-object p1, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstBuffer:Ljava/util/HashMap;

    add-int/lit8 v0, v0, 0x1

    int-to-byte v2, v0

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    invoke-direct {p0, v1, p1}, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->concat([B[B)[B

    move-result-object v1

    goto :goto_21

    :cond_3d
    return-object v1
.end method

.method private concat([B[B)[B
    .registers 6

    .line 54
    array-length v0, p1

    array-length v1, p2

    add-int/2addr v0, v1

    new-array v0, v0, [B

    .line 55
    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 56
    array-length p1, p1

    array-length v1, p2

    invoke-static {p2, v2, v0, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method private packageProcess([B)Z
    .registers 9

    const/4 v0, 0x2

    .line 304
    aget-byte v1, p1, v0

    const/4 v2, 0x3

    .line 306
    aget-byte v2, p1, v2

    sub-int/2addr v1, v0

    const/4 v0, 0x4

    .line 309
    aget-byte v0, p1, v0

    invoke-direct {p0, v0}, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->splitPackInfo(B)[B

    move-result-object v0

    .line 310
    new-array v3, v1, [B

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_12
    if-ge v5, v1, :cond_1d

    add-int/lit8 v6, v5, 0x5

    .line 313
    aget-byte v6, p1, v6

    aput-byte v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_12

    :cond_1d
    const/16 p1, 0x12

    const/4 v1, 0x1

    if-ne v2, p1, :cond_6f

    .line 317
    aget-byte p1, v0, v1

    if-ne p1, v1, :cond_35

    .line 318
    iget-object p1, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstBuffer:Ljava/util/HashMap;

    if-eqz p1, :cond_2e

    .line 319
    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    goto :goto_35

    .line 321
    :cond_2e
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstBuffer:Ljava/util/HashMap;

    .line 325
    :cond_35
    :goto_35
    iget-object p1, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstBuffer:Ljava/util/HashMap;

    aget-byte v2, v0, v1

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4e

    .line 326
    iget-object p1, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstBuffer:Ljava/util/HashMap;

    aget-byte v2, v0, v1

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 328
    :cond_4e
    iget-object p1, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstBuffer:Ljava/util/HashMap;

    aget-byte v2, v0, v1

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {p1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 330
    aget-byte p1, v0, v4

    aget-byte v2, v0, v1

    if-ne p1, v2, :cond_bd

    .line 331
    iget-object p1, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstBuffer:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->size()I

    move-result p1

    aget-byte v0, v0, v4

    if-eq p1, v0, :cond_bc

    .line 332
    iget-object p1, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstBuffer:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    goto :goto_bd

    .line 338
    :cond_6f
    aget-byte p1, v0, v1

    if-ne p1, v1, :cond_82

    .line 339
    iget-object p1, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstHistoryBuffer:Ljava/util/HashMap;

    if-eqz p1, :cond_7b

    .line 340
    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    goto :goto_82

    .line 342
    :cond_7b
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstHistoryBuffer:Ljava/util/HashMap;

    .line 346
    :cond_82
    :goto_82
    iget-object p1, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstHistoryBuffer:Ljava/util/HashMap;

    aget-byte v2, v0, v1

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9b

    .line 347
    iget-object p1, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstHistoryBuffer:Ljava/util/HashMap;

    aget-byte v2, v0, v1

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 349
    :cond_9b
    iget-object p1, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstHistoryBuffer:Ljava/util/HashMap;

    aget-byte v2, v0, v1

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {p1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 351
    aget-byte p1, v0, v4

    aget-byte v2, v0, v1

    if-ne p1, v2, :cond_bd

    .line 352
    iget-object p1, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstHistoryBuffer:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->size()I

    move-result p1

    aget-byte v0, v0, v4

    if-eq p1, v0, :cond_bc

    .line 353
    iget-object p1, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstHistoryBuffer:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    goto :goto_bd

    :cond_bc
    const/4 v4, 0x1

    :cond_bd
    :goto_bd
    return v4
.end method

.method private splitPackInfo(B)[B
    .registers 5

    const/4 v0, 0x2

    new-array v0, v0, [B

    shl-int/lit8 v1, p1, 0x4

    int-to-byte v1, v1

    shr-int/lit8 v1, v1, 0x4

    int-to-byte v1, v1

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    shr-int/lit8 p1, p1, 0x4

    int-to-byte p1, p1

    const/4 v1, 0x1

    aput-byte p1, v0, v1

    return-object v0
.end method


# virtual methods
.method public getFatConfirm()Lcom/chipsea/btlib/model/device/CsFatConfirm;
    .registers 2

    .line 292
    iget-object v0, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatConfirm:Lcom/chipsea/btlib/model/device/CsFatConfirm;

    return-object v0
.end method

.method public getFatScale()Lcom/chipsea/btlib/model/device/CsFatScale;
    .registers 2

    .line 298
    iget-object v0, p0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    return-object v0
.end method

.method public process([BLjava/lang/String;I)Lcom/chipsea/btlib/protocal/enumProcessResult;
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 76
    sget-object v2, Lcom/chipsea/btlib/protocal/enumProcessResult;->Wait_Scale_Data:Lcom/chipsea/btlib/protocal/enumProcessResult;

    if-eqz v1, :cond_2af

    const/4 v3, 0x0

    .line 81
    aget-byte v4, v1, v3

    const/16 v5, -0x36

    if-ne v4, v5, :cond_2a7

    const/4 v4, 0x1

    .line 88
    aget-byte v5, v1, v4

    const/4 v6, 0x2

    .line 89
    aget-byte v7, v1, v6

    const/4 v8, 0x6

    const/16 v9, 0xb

    const/16 v10, 0x11

    const/16 v11, 0x10

    const/4 v12, 0x5

    const-wide/high16 v13, 0x4024000000000000L    # 10.0

    const/4 v15, 0x4

    if-ne v5, v11, :cond_ba

    .line 95
    aget-byte v2, v1, v15

    .line 96
    invoke-static {v1, v12, v6}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    const/4 v5, 0x7

    .line 98
    invoke-static {v1, v5, v6}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v5

    const/16 v7, 0x9

    .line 100
    invoke-static {v1, v7, v6}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v7

    .line 102
    invoke-static {v1, v9, v6}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v9

    const/16 v11, 0xd

    .line 104
    invoke-static {v1, v11, v6}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v11

    const/16 v15, 0xf

    .line 106
    invoke-static {v1, v15, v6}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v6

    .line 108
    invoke-static {v1, v10, v4}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v4

    .line 110
    new-instance v10, Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-direct {v10}, Lcom/chipsea/btlib/model/device/CsFatScale;-><init>()V

    iput-object v10, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    .line 111
    invoke-virtual {v10, v3}, Lcom/chipsea/btlib/model/device/CsFatScale;->setHistoryData(Z)V

    .line 112
    invoke-static {v2}, Lcom/chipsea/btlib/util/BytesUtil;->getCmdId(B)B

    move-result v10

    .line 113
    iget-object v15, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {v15, v10}, Lcom/chipsea/btlib/model/device/CsFatScale;->setLockFlag(B)V

    .line 114
    aget-byte v12, v1, v12

    aget-byte v1, v1, v8

    invoke-static {v12, v1, v2, v3}, Lcom/chipsea/btlib/util/WeightUnitUtil;->Parser(BBBZ)Lcom/chipsea/btlib/model/WeightParserReturn;

    move-result-object v1

    .line 115
    iget-object v3, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    move-object/from16 p2, v11

    iget-wide v11, v1, Lcom/chipsea/btlib/model/WeightParserReturn;->kgWeight:D

    mul-double v11, v11, v13

    invoke-virtual {v3, v11, v12}, Lcom/chipsea/btlib/model/device/CsFatScale;->setWeight(D)V

    .line 116
    iget-object v3, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    iget-object v1, v1, Lcom/chipsea/btlib/model/WeightParserReturn;->scaleWeight:Ljava/lang/String;

    invoke-virtual {v3, v1}, Lcom/chipsea/btlib/model/device/CsFatScale;->setScaleWeight(Ljava/lang/String;)V

    .line 118
    iget-object v1, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {v1, v2}, Lcom/chipsea/btlib/model/device/CsFatScale;->setScaleProperty(B)V

    if-lez v10, :cond_b6

    .line 120
    iget-object v1, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {v5}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v2

    int-to-double v2, v2

    invoke-virtual {v1, v2, v3}, Lcom/chipsea/btlib/model/device/CsFatScale;->setAxunge(D)V

    .line 121
    iget-object v1, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {v7}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v2

    int-to-double v2, v2

    invoke-virtual {v1, v2, v3}, Lcom/chipsea/btlib/model/device/CsFatScale;->setWater(D)V

    .line 122
    iget-object v1, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {v9}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v2

    int-to-double v2, v2

    invoke-virtual {v1, v2, v3}, Lcom/chipsea/btlib/model/device/CsFatScale;->setMuscle(D)V

    .line 123
    iget-object v1, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static/range {p2 .. p2}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v2

    int-to-double v2, v2

    invoke-virtual {v1, v2, v3}, Lcom/chipsea/btlib/model/device/CsFatScale;->setBmr(D)V

    .line 124
    iget-object v1, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {v6}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v2

    int-to-double v2, v2

    invoke-virtual {v1, v2, v3}, Lcom/chipsea/btlib/model/device/CsFatScale;->setVisceral_fat(D)V

    .line 125
    iget-object v1, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {v4}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v2

    int-to-double v2, v2

    invoke-virtual {v1, v2, v3}, Lcom/chipsea/btlib/model/device/CsFatScale;->setBone(D)V

    .line 128
    :cond_b6
    sget-object v2, Lcom/chipsea/btlib/protocal/enumProcessResult;->Received_Scale_Data:Lcom/chipsea/btlib/protocal/enumProcessResult;

    goto/16 :goto_2a6

    :cond_ba
    if-ne v5, v10, :cond_2a6

    const/4 v5, 0x3

    .line 130
    aget-byte v10, v1, v5

    if-eqz v10, :cond_26b

    if-eq v10, v4, :cond_26b

    const/4 v9, 0x0

    packed-switch v10, :pswitch_data_2b8

    goto/16 :goto_2a6

    .line 244
    :pswitch_c9
    aget-byte v2, v1, v15

    invoke-direct {v0, v2}, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->splitPackInfo(B)[B

    move-result-object v2

    sub-int/2addr v7, v6

    .line 246
    iget-object v8, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstRoleBuffer:Ljava/util/ArrayList;

    if-nez v8, :cond_db

    .line 247
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iput-object v8, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstRoleBuffer:Ljava/util/ArrayList;

    :cond_db
    const/4 v8, 0x0

    :goto_dc
    if-ge v8, v7, :cond_ee

    .line 250
    iget-object v10, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstRoleBuffer:Ljava/util/ArrayList;

    add-int/lit8 v11, v8, 0x5

    aget-byte v11, v1, v11

    invoke-static {v11}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_dc

    .line 252
    :cond_ee
    aget-byte v1, v2, v3

    aget-byte v2, v2, v4

    if-ne v1, v2, :cond_14e

    .line 253
    iget-object v1, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstRoleBuffer:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->ConverList2ByteArray(Ljava/util/ArrayList;)[B

    move-result-object v1

    .line 254
    new-instance v2, Lcom/chipsea/btlib/model/device/CsFatConfirm;

    invoke-direct {v2}, Lcom/chipsea/btlib/model/device/CsFatConfirm;-><init>()V

    iput-object v2, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatConfirm:Lcom/chipsea/btlib/model/device/CsFatConfirm;

    .line 257
    invoke-static {v1, v3, v6}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v2

    .line 260
    aget-byte v6, v1, v6

    .line 261
    aget-byte v7, v2, v3

    aget-byte v2, v2, v4

    invoke-static {v7, v2, v6, v3}, Lcom/chipsea/btlib/util/WeightUnitUtil;->Parser(BBBZ)Lcom/chipsea/btlib/model/WeightParserReturn;

    move-result-object v2

    .line 262
    iget-object v3, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatConfirm:Lcom/chipsea/btlib/model/device/CsFatConfirm;

    invoke-virtual {v3, v6}, Lcom/chipsea/btlib/model/device/CsFatConfirm;->setScaleProperty(B)V

    .line 263
    iget-object v3, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatConfirm:Lcom/chipsea/btlib/model/device/CsFatConfirm;

    iget-wide v6, v2, Lcom/chipsea/btlib/model/WeightParserReturn;->kgWeight:D

    mul-double v6, v6, v13

    invoke-virtual {v3, v6, v7}, Lcom/chipsea/btlib/model/device/CsFatConfirm;->setWeight(D)V

    .line 264
    iget-object v3, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatConfirm:Lcom/chipsea/btlib/model/device/CsFatConfirm;

    iget-object v2, v2, Lcom/chipsea/btlib/model/WeightParserReturn;->scaleWeight:Ljava/lang/String;

    invoke-virtual {v3, v2}, Lcom/chipsea/btlib/model/device/CsFatConfirm;->setScaleWeight(Ljava/lang/String;)V

    .line 268
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 269
    :goto_129
    array-length v3, v1

    if-ge v5, v3, :cond_13e

    .line 270
    invoke-static {v1, v5, v15}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v3

    .line 272
    invoke-static {v3}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x4

    goto :goto_129

    .line 274
    :cond_13e
    iget-object v1, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatConfirm:Lcom/chipsea/btlib/model/device/CsFatConfirm;

    invoke-virtual {v1, v2}, Lcom/chipsea/btlib/model/device/CsFatConfirm;->setMatchedRoleList(Ljava/util/ArrayList;)V

    .line 275
    iget-object v1, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstRoleBuffer:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 276
    iput-object v9, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstRoleBuffer:Ljava/util/ArrayList;

    .line 277
    sget-object v2, Lcom/chipsea/btlib/protocal/enumProcessResult;->Match_User_Msg:Lcom/chipsea/btlib/protocal/enumProcessResult;

    goto/16 :goto_2a6

    .line 280
    :cond_14e
    sget-object v2, Lcom/chipsea/btlib/protocal/enumProcessResult;->Wait_Scale_Data:Lcom/chipsea/btlib/protocal/enumProcessResult;

    goto/16 :goto_2a6

    .line 151
    :pswitch_152
    invoke-direct/range {p0 .. p1}, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->packageProcess([B)Z

    move-result v1

    if-eqz v1, :cond_268

    const/16 v1, 0x12

    if-ne v10, v1, :cond_161

    .line 155
    invoke-direct {v0, v3}, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->ConvertMap2ByteArray(Z)[B

    move-result-object v2

    goto :goto_165

    .line 157
    :cond_161
    invoke-direct {v0, v4}, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->ConvertMap2ByteArray(Z)[B

    move-result-object v2

    .line 160
    :goto_165
    new-instance v5, Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-direct {v5}, Lcom/chipsea/btlib/model/device/CsFatScale;-><init>()V

    iput-object v5, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    if-ne v10, v1, :cond_174

    .line 162
    invoke-virtual {v5, v3}, Lcom/chipsea/btlib/model/device/CsFatScale;->setHistoryData(Z)V

    move/from16 p2, v10

    goto :goto_192

    .line 164
    :cond_174
    invoke-static {v2, v3, v15}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v5

    .line 165
    invoke-static {v5}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v5

    move/from16 p2, v10

    int-to-long v9, v5

    const-wide/16 v16, 0x3e8

    mul-long v9, v9, v16

    .line 166
    new-instance v5, Ljava/util/Date;

    invoke-direct {v5, v9, v10}, Ljava/util/Date;-><init>(J)V

    .line 168
    iget-object v7, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {v7, v5}, Lcom/chipsea/btlib/model/device/CsFatScale;->setWeighingDate(Ljava/util/Date;)V

    .line 169
    iget-object v5, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {v5, v4}, Lcom/chipsea/btlib/model/device/CsFatScale;->setHistoryData(Z)V

    .line 171
    :goto_192
    aget-byte v5, v2, v15

    .line 173
    invoke-static {v2, v8, v15}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v7

    .line 175
    iget-object v8, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {v7}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v7

    invoke-virtual {v8, v7}, Lcom/chipsea/btlib/model/device/CsFatScale;->setRoleId(I)V

    const/16 v7, 0xa

    .line 178
    invoke-static {v2, v7, v6}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v7

    .line 180
    iget-object v8, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {v8, v5}, Lcom/chipsea/btlib/model/device/CsFatScale;->setScaleProperty(B)V

    .line 182
    aget-byte v8, v7, v3

    aget-byte v7, v7, v4

    invoke-static {v8, v7, v5, v3}, Lcom/chipsea/btlib/util/WeightUnitUtil;->Parser(BBBZ)Lcom/chipsea/btlib/model/WeightParserReturn;

    move-result-object v3

    .line 183
    iget-object v5, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    iget-wide v7, v3, Lcom/chipsea/btlib/model/WeightParserReturn;->kgWeight:D

    mul-double v7, v7, v13

    invoke-virtual {v5, v7, v8}, Lcom/chipsea/btlib/model/device/CsFatScale;->setWeight(D)V

    .line 184
    iget-object v5, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    iget-object v3, v3, Lcom/chipsea/btlib/model/WeightParserReturn;->scaleWeight:Ljava/lang/String;

    invoke-virtual {v5, v3}, Lcom/chipsea/btlib/model/device/CsFatScale;->setScaleWeight(Ljava/lang/String;)V

    const/16 v3, 0xc

    .line 187
    invoke-static {v2, v3, v6}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v3

    .line 189
    iget-object v5, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {v3}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v3

    int-to-double v7, v3

    invoke-virtual {v5, v7, v8}, Lcom/chipsea/btlib/model/device/CsFatScale;->setAxunge(D)V

    const/16 v3, 0xe

    .line 192
    invoke-static {v2, v3, v6}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v3

    .line 194
    iget-object v5, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {v3}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v3

    int-to-double v7, v3

    invoke-virtual {v5, v7, v8}, Lcom/chipsea/btlib/model/device/CsFatScale;->setWater(D)V

    .line 197
    invoke-static {v2, v11, v6}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v3

    .line 199
    iget-object v5, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {v3}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v3

    int-to-double v7, v3

    invoke-virtual {v5, v7, v8}, Lcom/chipsea/btlib/model/device/CsFatScale;->setMuscle(D)V

    .line 202
    invoke-static {v2, v1, v6}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v3

    .line 204
    iget-object v5, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {v3}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v3

    int-to-double v7, v3

    invoke-virtual {v5, v7, v8}, Lcom/chipsea/btlib/model/device/CsFatScale;->setBmr(D)V

    const/16 v3, 0x14

    .line 207
    invoke-static {v2, v3, v6}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v3

    .line 209
    iget-object v5, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {v3}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v3

    int-to-double v6, v3

    invoke-virtual {v5, v6, v7}, Lcom/chipsea/btlib/model/device/CsFatScale;->setVisceral_fat(D)V

    const/16 v3, 0x16

    .line 212
    invoke-static {v2, v3, v4}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v2

    .line 214
    iget-object v3, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {v2}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v2

    int-to-double v5, v2

    invoke-virtual {v3, v5, v6}, Lcom/chipsea/btlib/model/device/CsFatScale;->setBone(D)V

    .line 219
    iget-object v2, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {v2}, Lcom/chipsea/btlib/model/device/CsFatScale;->getMuscle()D

    move-result-wide v2

    iget-object v5, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {v5}, Lcom/chipsea/btlib/model/device/CsFatScale;->getWeight()D

    move-result-wide v5

    div-double/2addr v2, v5

    const-wide/high16 v5, 0x4059000000000000L    # 100.0

    mul-double v2, v2, v5

    const-wide/high16 v5, 0x4049000000000000L    # 50.0

    cmpl-double v7, v2, v5

    if-ltz v7, :cond_242

    .line 222
    iget-object v2, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {v2}, Lcom/chipsea/btlib/model/device/CsFatScale;->getMuscle()D

    move-result-wide v2

    cmpl-double v7, v2, v5

    if-ltz v7, :cond_242

    move-wide v2, v5

    .line 227
    :cond_242
    iget-object v5, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    mul-double v2, v2, v13

    double-to-int v2, v2

    int-to-double v2, v2

    invoke-virtual {v5, v2, v3}, Lcom/chipsea/btlib/model/device/CsFatScale;->setMuscle(D)V

    .line 229
    iget-object v2, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {v2, v4}, Lcom/chipsea/btlib/model/device/CsFatScale;->setLockFlag(B)V

    move/from16 v2, p2

    if-ne v2, v1, :cond_25d

    .line 231
    iget-object v1, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstBuffer:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    const/4 v1, 0x0

    .line 232
    iput-object v1, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstBuffer:Ljava/util/HashMap;

    goto :goto_265

    :cond_25d
    const/4 v1, 0x0

    .line 234
    iget-object v2, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstHistoryBuffer:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->clear()V

    .line 235
    iput-object v1, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->lstHistoryBuffer:Ljava/util/HashMap;

    .line 237
    :goto_265
    sget-object v2, Lcom/chipsea/btlib/protocal/enumProcessResult;->Received_Scale_Data:Lcom/chipsea/btlib/protocal/enumProcessResult;

    goto :goto_2a6

    .line 239
    :cond_268
    sget-object v2, Lcom/chipsea/btlib/protocal/enumProcessResult;->Wait_Scale_Data:Lcom/chipsea/btlib/protocal/enumProcessResult;

    goto :goto_2a6

    :cond_26b
    move v2, v10

    .line 135
    invoke-static {v1, v12, v6}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v5

    .line 138
    new-instance v6, Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-direct {v6}, Lcom/chipsea/btlib/model/device/CsFatScale;-><init>()V

    iput-object v6, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    .line 139
    invoke-virtual {v6, v3}, Lcom/chipsea/btlib/model/device/CsFatScale;->setHistoryData(Z)V

    .line 141
    iget-object v6, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {v6, v2}, Lcom/chipsea/btlib/model/device/CsFatScale;->setLockFlag(B)V

    .line 142
    iget-object v2, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    aget-byte v1, v1, v9

    invoke-virtual {v2, v1}, Lcom/chipsea/btlib/model/device/CsFatScale;->setScaleProperty(B)V

    .line 143
    aget-byte v1, v5, v3

    aget-byte v2, v5, v4

    iget-object v4, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {v4}, Lcom/chipsea/btlib/model/device/CsFatScale;->getScaleProperty()B

    move-result v4

    invoke-static {v1, v2, v4, v3}, Lcom/chipsea/btlib/util/WeightUnitUtil;->Parser(BBBZ)Lcom/chipsea/btlib/model/WeightParserReturn;

    move-result-object v1

    .line 144
    iget-object v2, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    iget-wide v3, v1, Lcom/chipsea/btlib/model/WeightParserReturn;->kgWeight:D

    mul-double v3, v3, v13

    invoke-virtual {v2, v3, v4}, Lcom/chipsea/btlib/model/device/CsFatScale;->setWeight(D)V

    .line 145
    iget-object v2, v0, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    iget-object v1, v1, Lcom/chipsea/btlib/model/WeightParserReturn;->scaleWeight:Ljava/lang/String;

    invoke-virtual {v2, v1}, Lcom/chipsea/btlib/model/device/CsFatScale;->setScaleWeight(Ljava/lang/String;)V

    .line 147
    sget-object v2, Lcom/chipsea/btlib/protocal/enumProcessResult;->Received_Scale_Data:Lcom/chipsea/btlib/protocal/enumProcessResult;

    :cond_2a6
    :goto_2a6
    return-object v2

    .line 82
    :cond_2a7
    new-instance v1, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;

    const-string v2, "\u5e27\u683c\u5f0f\u9519\u8bef -- \u4e0d\u662f\u6b63\u786e\u7684\u5e27\u5934"

    invoke-direct {v1, v2}, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 79
    :cond_2af
    new-instance v1, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;

    const-string v2, "\u5e27\u683c\u5f0f\u9519\u8bef -- \u5e27\u4e3a\u7a7a"

    invoke-direct {v1, v2}, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;-><init>(Ljava/lang/String;)V

    throw v1

    nop

    :pswitch_data_2b8
    .packed-switch 0x12
        :pswitch_152
        :pswitch_152
        :pswitch_c9
    .end packed-switch
.end method
