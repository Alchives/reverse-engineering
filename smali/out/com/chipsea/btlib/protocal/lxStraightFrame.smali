.class public Lcom/chipsea/btlib/protocal/lxStraightFrame;
.super Ljava/lang/Object;
.source "lxStraightFrame.java"

# interfaces
.implements Lcom/chipsea/btlib/protocal/iStraightFrame;


# static fields
.field private static final LX_OVERTIME:J = 0xbb8L

.field private static final TAG:Ljava/lang/String; = "CsBtUtil_v11"


# instance fields
.field private fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

.field private mBtGatt:Landroid/bluetooth/BluetoothGatt;

.field private mSyncTask:Lcom/chipsea/btlib/util/syncTaskUtil;

.field private mTaskQueue:Lcom/chipsea/btlib/util/CharacteristicUtil;

.field private mVerCode:[B

.field private mblnHasLogin:Z

.field private mblnHasReg:Z

.field private mblnInit:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Lcom/chipsea/btlib/util/syncTaskUtil;

    invoke-direct {v0}, Lcom/chipsea/btlib/util/syncTaskUtil;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mSyncTask:Lcom/chipsea/btlib/util/syncTaskUtil;

    const/4 v0, 0x0

    .line 33
    iput-boolean v0, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mblnHasReg:Z

    .line 35
    iput-boolean v0, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mblnHasLogin:Z

    .line 37
    iput-boolean v0, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mblnInit:Z

    const/4 v0, 0x6

    new-array v0, v0, [B

    .line 41
    iput-object v0, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mVerCode:[B

    const/4 v0, 0x0

    .line 43
    iput-object v0, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btlib/protocal/lxStraightFrame;)Lcom/chipsea/btlib/util/CharacteristicUtil;
    .registers 1

    .line 24
    iget-object p0, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mTaskQueue:Lcom/chipsea/btlib/util/CharacteristicUtil;

    return-object p0
.end method

.method static synthetic access$100(Lcom/chipsea/btlib/protocal/lxStraightFrame;[BI)Z
    .registers 3

    .line 24
    invoke-direct {p0, p1, p2}, Lcom/chipsea/btlib/protocal/lxStraightFrame;->sendDataWrap([BI)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/chipsea/btlib/protocal/lxStraightFrame;)Z
    .registers 1

    .line 24
    iget-boolean p0, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mblnHasReg:Z

    return p0
.end method

.method static synthetic access$300(Lcom/chipsea/btlib/protocal/lxStraightFrame;)Z
    .registers 1

    .line 24
    iget-boolean p0, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mblnHasLogin:Z

    return p0
.end method

.method static synthetic access$400(Lcom/chipsea/btlib/protocal/lxStraightFrame;)[B
    .registers 1

    .line 24
    iget-object p0, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mVerCode:[B

    return-object p0
.end method

.method static synthetic access$500(Lcom/chipsea/btlib/protocal/lxStraightFrame;)Z
    .registers 1

    .line 24
    iget-boolean p0, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mblnInit:Z

    return p0
.end method

.method private sendDataWrap([BI)Z
    .registers 7

    const/4 p2, 0x0

    const/4 v0, 0x0

    :cond_2
    const/4 v1, 0x3

    const/4 v2, 0x1

    if-ge v0, v1, :cond_32

    .line 218
    invoke-direct {p0, p1, p2}, Lcom/chipsea/btlib/protocal/lxStraightFrame;->writeBleData([BI)V

    .line 219
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u7b2c"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\u6b21\u53d1\u9001"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "CsBtUtil_v11"

    invoke-static {v3, v1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 220
    iget-object v1, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mSyncTask:Lcom/chipsea/btlib/util/syncTaskUtil;

    invoke-virtual {v1, v2}, Lcom/chipsea/btlib/util/syncTaskUtil;->startOperation(I)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 p2, 0x1

    :cond_32
    return p2
.end method

.method private writeBleData([BI)V
    .registers 8

    .line 189
    iget-object v0, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    const-string v1, "CsBtUtil_v11"

    if-nez v0, :cond_c

    const-string p1, "mBtGatt error"

    .line 190
    invoke-static {v1, p1}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 195
    :cond_c
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->LX_SERVICE_UUID:Ljava/lang/String;

    const/4 v2, 0x1

    if-nez p2, :cond_14

    .line 197
    sget-object v3, Lcom/chipsea/btlib/model/BtGattAttr;->LX_DOWN_WI_UUID:Ljava/lang/String;

    goto :goto_1b

    :cond_14
    if-ne p2, v2, :cond_19

    .line 199
    sget-object v3, Lcom/chipsea/btlib/model/BtGattAttr;->LX_DOWN_WO_UUID:Ljava/lang/String;

    goto :goto_1b

    .line 201
    :cond_19
    sget-object v3, Lcom/chipsea/btlib/model/BtGattAttr;->LX_UP_ACK_UUID:Ljava/lang/String;

    .line 203
    :goto_1b
    iget-object v4, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/bluetooth/BluetoothGatt;->getService(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattService;

    move-result-object v0

    if-eqz v0, :cond_6b

    .line 205
    invoke-static {v3}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/bluetooth/BluetoothGattService;->getCharacteristic(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v0

    if-eqz v0, :cond_6b

    .line 207
    invoke-virtual {v0, p1}, Landroid/bluetooth/BluetoothGattCharacteristic;->setValue([B)Z

    .line 208
    invoke-virtual {v0, v2}, Landroid/bluetooth/BluetoothGattCharacteristic;->setWriteType(I)V

    .line 209
    iget-object v2, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {v2, v0}, Landroid/bluetooth/BluetoothGatt;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;)Z

    move-result v0

    .line 210
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "writeCharacteristic ret:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " type:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " Data:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p1}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToHexString([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6b
    return-void
.end method


# virtual methods
.method public Init(Ljava/lang/String;[BLandroid/bluetooth/BluetoothGatt;Lcom/chipsea/btlib/util/CharacteristicUtil;)V
    .registers 6

    const/4 v0, 0x0

    .line 230
    iput-boolean v0, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mblnHasReg:Z

    .line 231
    iput-boolean v0, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mblnHasLogin:Z

    .line 232
    iput-boolean v0, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mblnInit:Z

    .line 233
    iput-object p3, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    .line 234
    iput-object p4, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mTaskQueue:Lcom/chipsea/btlib/util/CharacteristicUtil;

    .line 236
    new-instance p3, Lcom/chipsea/btlib/protocal/lxStraightFrame$1;

    invoke-direct {p3, p0, p1, p2}, Lcom/chipsea/btlib/protocal/lxStraightFrame$1;-><init>(Lcom/chipsea/btlib/protocal/lxStraightFrame;Ljava/lang/String;[B)V

    invoke-static {p3}, Lcom/chipsea/btlib/util/ThreadUtil;->executeThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public getFatScale()Lcom/chipsea/btlib/model/device/CsFatScale;
    .registers 2

    .line 183
    iget-object v0, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    return-object v0
.end method

.method public process([BLjava/lang/String;I)Lcom/chipsea/btlib/protocal/enumProcessResult;
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 47
    sget-object v3, Lcom/chipsea/btlib/protocal/enumProcessResult;->Wait_Scale_Data:Lcom/chipsea/btlib/protocal/enumProcessResult;

    .line 49
    sget-object v4, Lcom/chipsea/btlib/model/BtGattAttr;->LX_UP_I_UUID:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    const-string v5, ""

    if-nez v4, :cond_2a

    sget-object v4, Lcom/chipsea/btlib/model/BtGattAttr;->LX_UP_N_UUID:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1b

    goto :goto_2a

    .line 173
    :cond_1b
    sget-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->LX_DOWN_ACK_UUID:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1b6

    .line 175
    iget-object v1, v0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mSyncTask:Lcom/chipsea/btlib/util/syncTaskUtil;

    invoke-virtual {v1, v5}, Lcom/chipsea/btlib/util/syncTaskUtil;->operationCompleted(Ljava/lang/Object;)V

    goto/16 :goto_1b6

    :cond_2a
    :goto_2a
    const/4 v2, 0x0

    .line 51
    aget-byte v4, v1, v2

    const/16 v6, 0x10

    if-ne v4, v6, :cond_1b6

    const/4 v4, 0x2

    .line 52
    aget-byte v6, v1, v4

    const-string v7, "CsBtUtil_v11"

    const/4 v8, 0x3

    const/4 v9, 0x1

    if-nez v6, :cond_4f

    aget-byte v6, v1, v8

    if-ne v6, v4, :cond_4f

    const-string v1, "\u6536\u5230\u6ce8\u518c\u8bbe\u5907\u5e94\u7b54"

    .line 54
    invoke-static {v7, v1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-array v1, v8, [B

    .line 55
    fill-array-data v1, :array_1b8

    invoke-direct {v0, v1, v4}, Lcom/chipsea/btlib/protocal/lxStraightFrame;->writeBleData([BI)V

    .line 56
    iput-boolean v9, v0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mblnHasReg:Z

    goto/16 :goto_1b6

    .line 57
    :cond_4f
    aget-byte v6, v1, v4

    const/4 v10, 0x7

    const/4 v11, 0x6

    const/4 v12, 0x4

    if-nez v6, :cond_73

    aget-byte v6, v1, v8

    if-ne v6, v10, :cond_73

    const-string v2, "\u6536\u5230\u767b\u9646\u8bf7\u6c42"

    .line 59
    invoke-static {v7, v2}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-array v2, v8, [B

    .line 60
    fill-array-data v2, :array_1be

    invoke-direct {v0, v2, v4}, Lcom/chipsea/btlib/protocal/lxStraightFrame;->writeBleData([BI)V

    .line 61
    iput-boolean v9, v0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mblnHasReg:Z

    .line 62
    iput-boolean v9, v0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mblnHasLogin:Z

    .line 64
    invoke-static {v1, v12, v11}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v1

    iput-object v1, v0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mVerCode:[B

    goto/16 :goto_1b6

    .line 65
    :cond_73
    aget-byte v6, v1, v4

    const/16 v13, 0x20

    if-ne v6, v13, :cond_8c

    aget-byte v6, v1, v8

    if-ne v6, v12, :cond_8c

    const-string v1, "\u6536\u5230\u8bbe\u7f6e\u5355\u4f4d\u8bf7\u6c42"

    .line 67
    invoke-static {v7, v1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-array v1, v8, [B

    .line 68
    fill-array-data v1, :array_1c4

    invoke-direct {v0, v1, v4}, Lcom/chipsea/btlib/protocal/lxStraightFrame;->writeBleData([BI)V

    goto/16 :goto_1b6

    .line 69
    :cond_8c
    aget-byte v6, v1, v4

    if-nez v6, :cond_ab

    aget-byte v6, v1, v8

    const/16 v13, 0x9

    if-ne v6, v13, :cond_ab

    const-string v1, "\u6536\u5230\u521d\u59cb\u5316\u8bf7\u6c42"

    .line 70
    invoke-static {v7, v1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-array v1, v8, [B

    .line 71
    fill-array-data v1, :array_1ca

    invoke-direct {v0, v1, v4}, Lcom/chipsea/btlib/protocal/lxStraightFrame;->writeBleData([BI)V

    .line 72
    iput-boolean v9, v0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mblnHasReg:Z

    .line 73
    iput-boolean v9, v0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mblnHasLogin:Z

    .line 74
    iput-boolean v9, v0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->mblnInit:Z

    goto/16 :goto_1b6

    .line 75
    :cond_ab
    aget-byte v6, v1, v4

    const/16 v13, 0x48

    if-ne v6, v13, :cond_1b6

    aget-byte v6, v1, v8

    if-ne v6, v4, :cond_1b6

    const-string v3, "\u6536\u5230\u6d4b\u91cf\u6570\u636e"

    .line 76
    invoke-static {v7, v3}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-array v3, v8, [B

    .line 77
    fill-array-data v3, :array_1d0

    invoke-direct {v0, v3, v4}, Lcom/chipsea/btlib/protocal/lxStraightFrame;->writeBleData([BI)V

    .line 80
    invoke-static {v1, v12, v4}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v3

    invoke-static {v3}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    .line 83
    invoke-static {v1, v11, v12}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v3

    .line 85
    aget-byte v6, v3, v8

    invoke-static {v6}, Lcom/chipsea/btlib/util/BytesUtil;->getBooleanArray(B)[B

    move-result-object v6

    .line 86
    aget-byte v7, v3, v4

    invoke-static {v7}, Lcom/chipsea/btlib/util/BytesUtil;->getBooleanArray(B)[B

    move-result-object v7

    .line 87
    aget-byte v13, v3, v9

    invoke-static {v13}, Lcom/chipsea/btlib/util/BytesUtil;->getBooleanArray(B)[B

    .line 88
    aget-byte v3, v3, v2

    invoke-static {v3}, Lcom/chipsea/btlib/util/BytesUtil;->getBooleanArray(B)[B

    const/16 v3, 0xa

    .line 91
    invoke-static {v1, v3, v4}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v3

    invoke-static {v3}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v3

    const/16 v13, 0xc

    .line 93
    new-instance v14, Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-direct {v14}, Lcom/chipsea/btlib/model/device/CsFatScale;-><init>()V

    iput-object v14, v0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    .line 94
    invoke-virtual {v14, v9}, Lcom/chipsea/btlib/model/device/CsFatScale;->setHistoryData(Z)V

    .line 95
    iget-object v14, v0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {v14, v9}, Lcom/chipsea/btlib/model/device/CsFatScale;->setLockFlag(B)V

    int-to-float v3, v3

    const/high16 v14, 0x42c80000    # 100.0f

    div-float/2addr v3, v14

    .line 99
    new-instance v14, Ljava/math/BigDecimal;

    float-to-double v2, v3

    invoke-direct {v14, v2, v3}, Ljava/math/BigDecimal;-><init>(D)V

    .line 100
    invoke-virtual {v14, v9, v12}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object v2

    invoke-virtual {v2}, Ljava/math/BigDecimal;->floatValue()F

    move-result v2

    .line 101
    iget-object v3, v0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    const/high16 v14, 0x41200000    # 10.0f

    mul-float v14, v14, v2

    float-to-double v14, v14

    invoke-virtual {v3, v14, v15}, Lcom/chipsea/btlib/model/device/CsFatScale;->setWeight(D)V

    .line 102
    iget-object v3, v0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/chipsea/btlib/model/device/CsFatScale;->setScaleWeight(Ljava/lang/String;)V

    .line 103
    iget-object v2, v0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {v2, v9}, Lcom/chipsea/btlib/model/device/CsFatScale;->setScaleProperty(B)V

    .line 105
    aget-byte v2, v6, v4

    if-ne v2, v9, :cond_13b

    const/16 v13, 0xd

    .line 110
    :cond_13b
    aget-byte v2, v6, v8

    if-ne v2, v9, :cond_158

    .line 112
    invoke-static {v1, v13, v12}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v2

    invoke-static {v2}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v2

    int-to-long v2, v2

    const-wide/16 v14, 0x3e8

    mul-long v2, v2, v14

    .line 113
    new-instance v5, Ljava/util/Date;

    invoke-direct {v5, v2, v3}, Ljava/util/Date;-><init>(J)V

    .line 114
    iget-object v2, v0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {v2, v5}, Lcom/chipsea/btlib/model/device/CsFatScale;->setWeighingDate(Ljava/util/Date;)V

    add-int/lit8 v13, v13, 0x4

    .line 118
    :cond_158
    aget-byte v2, v6, v12

    if-ne v2, v9, :cond_15e

    add-int/lit8 v13, v13, 0x1

    :cond_15e
    const/4 v2, 0x5

    .line 122
    aget-byte v3, v6, v2

    if-ne v3, v9, :cond_165

    add-int/lit8 v13, v13, 0x7

    .line 126
    :cond_165
    aget-byte v3, v6, v11

    if-ne v3, v9, :cond_16b

    add-int/lit8 v13, v13, 0x2

    .line 130
    :cond_16b
    aget-byte v3, v6, v10

    if-ne v3, v9, :cond_171

    add-int/lit8 v13, v13, 0x2

    :cond_171
    const/4 v3, 0x0

    .line 134
    aget-byte v5, v7, v3

    if-ne v5, v9, :cond_178

    add-int/lit8 v13, v13, 0x2

    .line 138
    :cond_178
    aget-byte v3, v7, v9

    if-ne v3, v9, :cond_17e

    add-int/lit8 v13, v13, 0x2

    .line 142
    :cond_17e
    aget-byte v3, v7, v4

    if-ne v3, v9, :cond_184

    add-int/lit8 v13, v13, 0x2

    .line 146
    :cond_184
    aget-byte v3, v7, v8

    if-ne v3, v9, :cond_18a

    add-int/lit8 v13, v13, 0x2

    .line 150
    :cond_18a
    aget-byte v3, v7, v12

    if-ne v3, v9, :cond_190

    add-int/lit8 v13, v13, 0x2

    .line 154
    :cond_190
    aget-byte v2, v7, v2

    if-ne v2, v9, :cond_196

    add-int/lit8 v13, v13, 0x2

    .line 158
    :cond_196
    aget-byte v2, v7, v11

    if-ne v2, v9, :cond_1af

    .line 160
    iget-object v2, v0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/chipsea/btlib/model/device/CsFatScale;->setDeviceType(I)V

    .line 161
    invoke-static {v1, v13, v4}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v1

    invoke-static {v1}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v1

    .line 162
    iget-object v2, v0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    int-to-float v1, v1

    invoke-virtual {v2, v1}, Lcom/chipsea/btlib/model/device/CsFatScale;->setImpedance(F)V

    goto :goto_1b4

    .line 165
    :cond_1af
    iget-object v1, v0, Lcom/chipsea/btlib/protocal/lxStraightFrame;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {v1, v9}, Lcom/chipsea/btlib/model/device/CsFatScale;->setDeviceType(I)V

    .line 169
    :goto_1b4
    sget-object v3, Lcom/chipsea/btlib/protocal/enumProcessResult;->Received_Scale_Data:Lcom/chipsea/btlib/protocal/enumProcessResult;

    :cond_1b6
    :goto_1b6
    return-object v3

    nop

    :array_1b8
    .array-data 1
        0x0t
        0x1t
        0x1t
    .end array-data

    :array_1be
    .array-data 1
        0x0t
        0x1t
        0x1t
    .end array-data

    :array_1c4
    .array-data 1
        0x0t
        0x1t
        0x1t
    .end array-data

    :array_1ca
    .array-data 1
        0x0t
        0x1t
        0x1t
    .end array-data

    :array_1d0
    .array-data 1
        0x0t
        0x1t
        0x1t
    .end array-data
.end method
