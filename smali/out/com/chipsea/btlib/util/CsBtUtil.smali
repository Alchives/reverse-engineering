.class public Lcom/chipsea/btlib/util/CsBtUtil;
.super Ljava/lang/Object;
.source "CsBtUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;,
        Lcom/chipsea/btlib/util/CsBtUtil$CHIPSEA;
    }
.end annotation


# static fields
.field public static final ACTION_GATT_CONNECTED:I = 0xc8

.field public static final ACTION_GATT_DISCONNECTED:I = -0x1

.field public static final ACTION_GATT_TRY_CONNECT:I = 0xc9

.field public static final STATE_BROADCAST:I = 0x3

.field public static final STATE_CLOSE:I = 0x2

.field public static final STATE_CONNECTING:I = 0x4

.field public static final STATE_OPENED:I = 0x1

.field public static final STATE_READING:I = 0x6

.field public static final STATE_WRITTING:I = 0x5

.field private static final TAG:Ljava/lang/String; = "CsBtUtil"

.field public static final UUID_HEART_RATE_MEASUREMENT:Ljava/util/UUID;

.field public static final UUID_ISSC_RX:Ljava/util/UUID;

.field private static bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;

.field private static isAllowedBroadcast:Z


# instance fields
.field private context:Landroid/content/Context;

.field private currentConnectState:I

.field private fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

.field private mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private mBtGatt:Landroid/bluetooth/BluetoothGatt;

.field private mGattCallback:Landroid/bluetooth/BluetoothGattCallback;

.field private mLeScanCallback:Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

.field private mNotifyCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

.field private mWriteCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

.field private weigher:Lcom/chipsea/btlib/model/device/CsWeigher;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 45
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->HEART_RATE_MEASUREMENT:Ljava/lang/String;

    .line 46
    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/chipsea/btlib/util/CsBtUtil;->UUID_HEART_RATE_MEASUREMENT:Ljava/util/UUID;

    .line 49
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->ISSC_CHAR_RX_UUID:Ljava/lang/String;

    .line 50
    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/chipsea/btlib/util/CsBtUtil;->UUID_ISSC_RX:Ljava/util/UUID;

    const/4 v0, 0x0

    .line 67
    sput-boolean v0, Lcom/chipsea/btlib/util/CsBtUtil;->isAllowedBroadcast:Z

    const/4 v0, 0x0

    .line 75
    sput-object v0, Lcom/chipsea/btlib/util/CsBtUtil;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 191
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 70
    iput-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    const/4 v1, -0x1

    .line 77
    iput v1, p0, Lcom/chipsea/btlib/util/CsBtUtil;->currentConnectState:I

    .line 80
    iput-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->weigher:Lcom/chipsea/btlib/model/device/CsWeigher;

    .line 81
    iput-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    .line 87
    new-instance v0, Lcom/chipsea/btlib/util/CsBtUtil$1;

    invoke-direct {v0, p0}, Lcom/chipsea/btlib/util/CsBtUtil$1;-><init>(Lcom/chipsea/btlib/util/CsBtUtil;)V

    iput-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mLeScanCallback:Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    .line 115
    new-instance v0, Lcom/chipsea/btlib/util/CsBtUtil$2;

    invoke-direct {v0, p0}, Lcom/chipsea/btlib/util/CsBtUtil$2;-><init>(Lcom/chipsea/btlib/util/CsBtUtil;)V

    iput-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mGattCallback:Landroid/bluetooth/BluetoothGattCallback;

    .line 192
    iput-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil;->context:Landroid/content/Context;

    .line 193
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    return-void
.end method

.method static synthetic access$000()Z
    .registers 1

    .line 31
    sget-boolean v0, Lcom/chipsea/btlib/util/CsBtUtil;->isAllowedBroadcast:Z

    return v0
.end method

.method static synthetic access$100(Lcom/chipsea/btlib/util/CsBtUtil;Landroid/bluetooth/BluetoothDevice;I[B)V
    .registers 4

    .line 31
    invoke-direct {p0, p1, p2, p3}, Lcom/chipsea/btlib/util/CsBtUtil;->handleBroadcastInfo(Landroid/bluetooth/BluetoothDevice;I[B)V

    return-void
.end method

.method static synthetic access$200(Lcom/chipsea/btlib/util/CsBtUtil;)Landroid/bluetooth/BluetoothGatt;
    .registers 1

    .line 31
    iget-object p0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    return-object p0
.end method

.method static synthetic access$302(Lcom/chipsea/btlib/util/CsBtUtil;I)I
    .registers 2

    .line 31
    iput p1, p0, Lcom/chipsea/btlib/util/CsBtUtil;->currentConnectState:I

    return p1
.end method

.method static synthetic access$400()Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;
    .registers 1

    .line 31
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;

    return-object v0
.end method

.method static synthetic access$500(Lcom/chipsea/btlib/util/CsBtUtil;Ljava/util/List;)V
    .registers 2

    .line 31
    invoke-direct {p0, p1}, Lcom/chipsea/btlib/util/CsBtUtil;->displayGattServices(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$600(Lcom/chipsea/btlib/util/CsBtUtil;Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .registers 2

    .line 31
    invoke-direct {p0, p1}, Lcom/chipsea/btlib/util/CsBtUtil;->handleConnectedInfo(Landroid/bluetooth/BluetoothGattCharacteristic;)V

    return-void
.end method

.method private displayGattServices(Ljava/util/List;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/bluetooth/BluetoothGattService;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_3

    return-void

    .line 448
    :cond_3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 449
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 452
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_11
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_fa

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/bluetooth/BluetoothGattService;

    .line 454
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 455
    invoke-virtual {v2}, Landroid/bluetooth/BluetoothGattService;->getUuid()Ljava/util/UUID;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "Unknown Devices"

    .line 457
    invoke-static {v4, v5}, Lcom/chipsea/btlib/model/BtGattAttr;->lookup(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "LIST_NAME"

    .line 456
    invoke-virtual {v3, v6, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v5, "LIST_UUID"

    .line 458
    invoke-virtual {v3, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 459
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 461
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 463
    invoke-virtual {v2}, Landroid/bluetooth/BluetoothGattService;->getCharacteristics()Ljava/util/List;

    move-result-object v2

    .line 464
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 467
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4f
    :goto_4f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_f5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 468
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 469
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    .line 470
    invoke-virtual {v7}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "Unknown characteristic"

    .line 472
    invoke-static {v9, v10}, Lcom/chipsea/btlib/model/BtGattAttr;->lookup(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 471
    invoke-virtual {v8, v6, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 473
    invoke-virtual {v8, v5, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 474
    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 477
    invoke-virtual {v7}, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I

    move-result v8

    .line 479
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "===UUID:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 480
    invoke-virtual {v7}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, ""

    .line 479
    invoke-static {v10, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    or-int/lit8 v9, v8, 0x10

    if-lez v9, :cond_c1

    .line 485
    invoke-virtual {v7}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v9

    sget-object v11, Lcom/chipsea/btlib/model/BtGattAttr;->ISSC_CHAR_RX_UUID:Ljava/lang/String;

    .line 486
    invoke-virtual {v9, v11}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v9

    if-nez v9, :cond_c1

    const-string v9, "got NOTIFY characteristic ---- "

    .line 487
    invoke-static {v10, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 488
    iput-object v7, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mNotifyCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    const/4 v9, 0x1

    .line 489
    invoke-direct {p0, v7, v9}, Lcom/chipsea/btlib/util/CsBtUtil;->setCharacteristicNotification(Landroid/bluetooth/BluetoothGattCharacteristic;Z)V

    :cond_c1
    or-int/lit8 v9, v8, 0x8

    if-gtz v9, :cond_c9

    or-int/lit8 v8, v8, 0x4

    if-lez v8, :cond_4f

    .line 497
    :cond_c9
    invoke-virtual {v7}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Lcom/chipsea/btlib/model/BtGattAttr;->ISSC_CHAR_TX_UUID:Ljava/lang/String;

    .line 498
    invoke-virtual {v8, v9}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v8

    if-nez v8, :cond_4f

    .line 499
    iput-object v7, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mWriteCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    const-string v7, "got WRITE characteristic !!!!!---- "

    .line 500
    invoke-static {v10, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v7, 0xc8

    .line 501
    iput v7, p0, Lcom/chipsea/btlib/util/CsBtUtil;->currentConnectState:I

    .line 502
    sget-object v7, Lcom/chipsea/btlib/util/CsBtUtil;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;

    if-eqz v7, :cond_4f

    iget-object v8, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mNotifyCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-eqz v8, :cond_4f

    iget-object v9, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mWriteCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-eqz v9, :cond_4f

    .line 506
    invoke-interface {v7, v8, v9}, Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;->didConnectedGetWriteNotifyCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;Landroid/bluetooth/BluetoothGattCharacteristic;)V

    goto/16 :goto_4f

    .line 513
    :cond_f5
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_11

    :cond_fa
    return-void
.end method

.method private handleBroadcastInfo(Landroid/bluetooth/BluetoothDevice;I[B)V
    .registers 15

    .line 559
    invoke-virtual {p0}, Lcom/chipsea/btlib/util/CsBtUtil;->stopSearching2()V

    .line 560
    new-instance p2, Lcom/chipsea/btlib/model/device/CsDevice;

    invoke-direct {p2}, Lcom/chipsea/btlib/model/device/CsDevice;-><init>()V

    if-eqz p1, :cond_1da

    .line 563
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1da

    .line 564
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1da

    .line 565
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/chipsea/btlib/model/device/CsDevice;->setBtMac(Ljava/lang/String;)V

    .line 566
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/chipsea/btlib/model/device/CsDevice;->setBtName(Ljava/lang/String;)V

    .line 567
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "current device MAC:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "CsBtUtil"

    invoke-static {v2, v0}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 568
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "current device Name:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 572
    sget-object p1, Lcom/chipsea/btlib/util/CsBtUtil;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;

    if-eqz p1, :cond_74

    const/4 v0, 0x3

    .line 573
    invoke-interface {p1, v0}, Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;->bluetoothStateChange(I)V

    .line 576
    :cond_74
    invoke-virtual {p2}, Lcom/chipsea/btlib/model/device/CsDevice;->getBtName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Chipsea-BLE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1d7

    const/4 p1, 0x7

    .line 580
    aget-byte v0, p3, p1

    const/4 v1, 0x4

    add-int/2addr v0, v1

    const/4 v2, 0x5

    .line 582
    invoke-static {p3, v2, v0}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object p3

    .line 585
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;

    if-eqz v0, :cond_95

    .line 586
    invoke-virtual {p2}, Lcom/chipsea/btlib/model/device/CsDevice;->getBtMac()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3, p3}, Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;->broadcastData(Ljava/lang/String;[B)V

    :cond_95
    if-eqz p3, :cond_1d7

    .line 591
    :try_start_97
    new-instance v0, Lcom/chipsea/btlib/model/Frame;

    invoke-direct {v0, p3}, Lcom/chipsea/btlib/model/Frame;-><init>([B)V

    .line 592
    invoke-virtual {v0}, Lcom/chipsea/btlib/model/Frame;->getDatasArea()Lcom/chipsea/btlib/model/FrameData;

    move-result-object v0

    const/4 v3, 0x0

    new-array v4, v3, [B

    const/4 v5, 0x1

    .line 594
    aget-byte v6, p3, v5

    const/16 v7, 0x10

    if-ne v6, v7, :cond_ae

    .line 595
    invoke-static {p3, p1, v1}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v4

    .line 602
    :cond_ae
    invoke-virtual {v0}, Lcom/chipsea/btlib/model/FrameData;->getDeviceType()B

    move-result p1

    const/4 p3, 0x2

    if-nez p1, :cond_10d

    .line 603
    new-instance p1, Lcom/chipsea/btlib/model/device/CsWeigher;

    invoke-direct {p1}, Lcom/chipsea/btlib/model/device/CsWeigher;-><init>()V

    iput-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil;->weigher:Lcom/chipsea/btlib/model/device/CsWeigher;

    .line 607
    invoke-virtual {v0}, Lcom/chipsea/btlib/model/FrameData;->getFull()[B

    move-result-object p1

    invoke-static {p1, v2, p3}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object p1

    .line 609
    invoke-virtual {v0}, Lcom/chipsea/btlib/model/FrameData;->getFull()[B

    move-result-object p3

    aget-byte p3, p3, v5

    if-eqz p1, :cond_1d7

    .line 610
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;

    if-eqz v0, :cond_1d7

    and-int/2addr p3, v5

    int-to-byte p3, p3

    .line 620
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->weigher:Lcom/chipsea/btlib/model/device/CsWeigher;

    invoke-static {v4}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/btlib/model/device/CsWeigher;->setProduct_id(I)V

    .line 621
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->weigher:Lcom/chipsea/btlib/model/device/CsWeigher;

    invoke-static {p1}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p1

    int-to-double v1, p1

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/btlib/model/device/CsWeigher;->setWeight(D)V

    .line 622
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil;->weigher:Lcom/chipsea/btlib/model/device/CsWeigher;

    invoke-virtual {p2}, Lcom/chipsea/btlib/model/device/CsDevice;->getBtMac()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/chipsea/btlib/model/device/CsWeigher;->setBtMac(Ljava/lang/String;)V

    .line 623
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil;->weigher:Lcom/chipsea/btlib/model/device/CsWeigher;

    invoke-virtual {p2}, Lcom/chipsea/btlib/model/device/CsDevice;->getBtName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/chipsea/btlib/model/device/CsWeigher;->setBtName(Ljava/lang/String;)V

    if-nez p3, :cond_102

    .line 625
    sget-object p1, Lcom/chipsea/btlib/util/CsBtUtil;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;

    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil;->weigher:Lcom/chipsea/btlib/model/device/CsWeigher;

    invoke-interface {p1, p2, v3}, Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;->broadcastWeigherInfo(Lcom/chipsea/btlib/model/device/CsWeigher;Z)V

    goto/16 :goto_1d7

    :cond_102
    if-ne p3, v5, :cond_1d7

    .line 628
    sget-object p1, Lcom/chipsea/btlib/util/CsBtUtil;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;

    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil;->weigher:Lcom/chipsea/btlib/model/device/CsWeigher;

    invoke-interface {p1, p2, v5}, Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;->broadcastWeigherInfo(Lcom/chipsea/btlib/model/device/CsWeigher;Z)V

    goto/16 :goto_1d7

    .line 636
    :cond_10d
    invoke-virtual {v0}, Lcom/chipsea/btlib/model/FrameData;->getDeviceType()B

    move-result p1

    if-ne p1, v5, :cond_1d7

    .line 637
    new-instance p1, Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-direct {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;-><init>()V

    iput-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    .line 638
    invoke-virtual {v0}, Lcom/chipsea/btlib/model/FrameData;->getFull()[B

    move-result-object p1

    invoke-static {p1, p3, p3}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object p1

    .line 640
    invoke-virtual {v0}, Lcom/chipsea/btlib/model/FrameData;->getFull()[B

    move-result-object v2

    invoke-static {v2, v1, p3}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v1

    .line 642
    invoke-virtual {v0}, Lcom/chipsea/btlib/model/FrameData;->getFull()[B

    move-result-object v2

    const/4 v6, 0x6

    invoke-static {v2, v6, p3}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v2

    .line 644
    invoke-virtual {v0}, Lcom/chipsea/btlib/model/FrameData;->getFull()[B

    move-result-object v6

    const/16 v7, 0x8

    invoke-static {v6, v7, p3}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v6

    .line 646
    invoke-virtual {v0}, Lcom/chipsea/btlib/model/FrameData;->getFull()[B

    move-result-object v7

    const/16 v8, 0xa

    invoke-static {v7, v8, p3}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v7

    .line 649
    invoke-virtual {v0}, Lcom/chipsea/btlib/model/FrameData;->getFull()[B

    move-result-object v8

    const/16 v9, 0xc

    .line 648
    invoke-static {v8, v9, p3}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object p3

    .line 650
    invoke-virtual {v0}, Lcom/chipsea/btlib/model/FrameData;->getFull()[B

    move-result-object v8

    const/16 v9, 0xe

    invoke-static {v8, v9, v5}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v8

    .line 653
    invoke-virtual {v0}, Lcom/chipsea/btlib/model/FrameData;->getFull()[B

    move-result-object v0

    aget-byte v0, v0, v5

    .line 655
    iget-object v9, p0, Lcom/chipsea/btlib/util/CsBtUtil;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    if-eqz v9, :cond_1d7

    .line 656
    invoke-static {v4}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v4

    invoke-virtual {v9, v4}, Lcom/chipsea/btlib/model/device/CsFatScale;->setProduct_id(I)V

    .line 657
    iget-object v4, p0, Lcom/chipsea/btlib/util/CsBtUtil;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {p2}, Lcom/chipsea/btlib/model/device/CsDevice;->getBtMac()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Lcom/chipsea/btlib/model/device/CsFatScale;->setBtMac(Ljava/lang/String;)V

    .line 658
    iget-object v4, p0, Lcom/chipsea/btlib/util/CsBtUtil;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-virtual {p2}, Lcom/chipsea/btlib/model/device/CsDevice;->getBtName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, p2}, Lcom/chipsea/btlib/model/device/CsFatScale;->setBtName(Ljava/lang/String;)V

    .line 659
    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {p1}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p1

    int-to-double v9, p1

    invoke-virtual {p2, v9, v10}, Lcom/chipsea/btlib/model/device/CsFatScale;->setWeight(D)V

    .line 660
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {v1}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p2

    int-to-double v9, p2

    invoke-virtual {p1, v9, v10}, Lcom/chipsea/btlib/model/device/CsFatScale;->setAxunge(D)V

    .line 661
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {v2}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p2

    int-to-double v1, p2

    invoke-virtual {p1, v1, v2}, Lcom/chipsea/btlib/model/device/CsFatScale;->setWater(D)V

    .line 662
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {v6}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p2

    int-to-double v1, p2

    invoke-virtual {p1, v1, v2}, Lcom/chipsea/btlib/model/device/CsFatScale;->setMuscle(D)V

    .line 663
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {v7}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p2

    int-to-double v1, p2

    invoke-virtual {p1, v1, v2}, Lcom/chipsea/btlib/model/device/CsFatScale;->setBmr(D)V

    .line 664
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    .line 665
    invoke-static {p3}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p2

    int-to-double p2, p2

    .line 664
    invoke-virtual {p1, p2, p3}, Lcom/chipsea/btlib/model/device/CsFatScale;->setVisceral_fat(D)V

    .line 666
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {v8}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result p2

    int-to-double p2, p2

    invoke-virtual {p1, p2, p3}, Lcom/chipsea/btlib/model/device/CsFatScale;->setBone(D)V

    .line 667
    sget-object p1, Lcom/chipsea/btlib/util/CsBtUtil;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;

    if-eqz p1, :cond_1d7

    if-nez v0, :cond_1d0

    .line 669
    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-interface {p1, p2, v3}, Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;->broadcastFatScaleInfo(Lcom/chipsea/btlib/model/device/CsFatScale;Z)V

    goto :goto_1d7

    :cond_1d0
    if-ne v0, v5, :cond_1d7

    .line 672
    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-interface {p1, p2, v5}, Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;->broadcastFatScaleInfo(Lcom/chipsea/btlib/model/device/CsFatScale;Z)V
    :try_end_1d7
    .catch Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException; {:try_start_97 .. :try_end_1d7} :catch_1d7

    .line 684
    :catch_1d7
    :cond_1d7
    :goto_1d7
    invoke-virtual {p0}, Lcom/chipsea/btlib/util/CsBtUtil;->startSearching2()Z

    :cond_1da
    return-void
.end method

.method private handleConnectedInfo(Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .registers 14

    .line 693
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGattCharacteristic;->getValue()[B

    move-result-object p1

    if-eqz p1, :cond_c3

    .line 695
    array-length v0, p1

    if-lez v0, :cond_c3

    .line 698
    :try_start_9
    new-instance v0, Lcom/chipsea/btlib/model/Frame;

    invoke-direct {v0, p1}, Lcom/chipsea/btlib/model/Frame;-><init>([B)V

    .line 699
    invoke-virtual {v0}, Lcom/chipsea/btlib/model/Frame;->getDatasArea()Lcom/chipsea/btlib/model/FrameData;

    move-result-object p1

    .line 704
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/FrameData;->getDeviceType()B

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c3

    .line 707
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/FrameData;->getFull()[B

    move-result-object v0

    const/4 v2, 0x2

    invoke-static {v0, v2, v2}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v0

    .line 709
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/FrameData;->getFull()[B

    move-result-object v3

    const/4 v4, 0x4

    invoke-static {v3, v4, v2}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v3

    .line 711
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/FrameData;->getFull()[B

    move-result-object v4

    const/4 v5, 0x6

    invoke-static {v4, v5, v2}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v4

    .line 713
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/FrameData;->getFull()[B

    move-result-object v6

    const/16 v7, 0x8

    invoke-static {v6, v7, v2}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v6

    .line 715
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/FrameData;->getFull()[B

    move-result-object v7

    const/16 v8, 0xa

    invoke-static {v7, v8, v2}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v7

    .line 718
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/FrameData;->getFull()[B

    move-result-object v8

    const/16 v9, 0xc

    .line 717
    invoke-static {v8, v9, v2}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v2

    .line 719
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/FrameData;->getFull()[B

    move-result-object v8

    const/16 v9, 0xe

    invoke-static {v8, v9, v1}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v8

    .line 722
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/FrameData;->getFull()[B

    move-result-object p1

    aget-byte p1, p1, v1

    .line 724
    iget-object v9, p0, Lcom/chipsea/btlib/util/CsBtUtil;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    if-eqz v9, :cond_ac

    .line 725
    invoke-static {v0}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v0

    int-to-double v10, v0

    invoke-virtual {v9, v10, v11}, Lcom/chipsea/btlib/model/device/CsFatScale;->setWeight(D)V

    if-lez p1, :cond_ac

    .line 727
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {v3}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v3

    int-to-double v9, v3

    invoke-virtual {v0, v9, v10}, Lcom/chipsea/btlib/model/device/CsFatScale;->setAxunge(D)V

    .line 728
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {v4}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v3

    int-to-double v3, v3

    invoke-virtual {v0, v3, v4}, Lcom/chipsea/btlib/model/device/CsFatScale;->setWater(D)V

    .line 729
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {v6}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v3

    int-to-double v3, v3

    invoke-virtual {v0, v3, v4}, Lcom/chipsea/btlib/model/device/CsFatScale;->setMuscle(D)V

    .line 730
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {v7}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v3

    int-to-double v3, v3

    invoke-virtual {v0, v3, v4}, Lcom/chipsea/btlib/model/device/CsFatScale;->setBmr(D)V

    .line 731
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    .line 732
    invoke-static {v2}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v2

    int-to-double v2, v2

    .line 731
    invoke-virtual {v0, v2, v3}, Lcom/chipsea/btlib/model/device/CsFatScale;->setVisceral_fat(D)V

    .line 733
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-static {v8}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToInt([B)I

    move-result v2

    int-to-double v2, v2

    invoke-virtual {v0, v2, v3}, Lcom/chipsea/btlib/model/device/CsFatScale;->setBone(D)V

    .line 737
    :cond_ac
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;

    if-eqz v0, :cond_c3

    if-nez p1, :cond_b9

    .line 739
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;->specialFatScaleInfo(Lcom/chipsea/btlib/model/device/CsFatScale;Z)V

    goto :goto_be

    .line 742
    :cond_b9
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil;->fatScale:Lcom/chipsea/btlib/model/device/CsFatScale;

    invoke-interface {v0, p1, v1}, Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;->specialFatScaleInfo(Lcom/chipsea/btlib/model/device/CsFatScale;Z)V

    .line 745
    :goto_be
    sget-object p1, Lcom/chipsea/btlib/util/CsBtUtil;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;

    invoke-interface {p1, v5}, Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;->bluetoothStateChange(I)V
    :try_end_c3
    .catch Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException; {:try_start_9 .. :try_end_c3} :catch_c3

    :catch_c3
    :cond_c3
    return-void
.end method

.method private setCharacteristicNotification(Landroid/bluetooth/BluetoothGattCharacteristic;Z)V
    .registers 4

    .line 522
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_4f

    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    if-nez v0, :cond_9

    goto :goto_4f

    .line 526
    :cond_9
    invoke-virtual {v0, p1, p2}, Landroid/bluetooth/BluetoothGatt;->setCharacteristicNotification(Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z

    .line 530
    sget-object p2, Lcom/chipsea/btlib/util/CsBtUtil;->UUID_HEART_RATE_MEASUREMENT:Ljava/util/UUID;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2c

    .line 531
    sget-object p2, Lcom/chipsea/btlib/model/BtGattAttr;->CLIENT_CHARACTERISTIC_CONFIG:Ljava/lang/String;

    .line 533
    invoke-static {p2}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object p2

    .line 532
    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getDescriptor(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattDescriptor;

    move-result-object p2

    .line 534
    sget-object v0, Landroid/bluetooth/BluetoothGattDescriptor;->ENABLE_NOTIFICATION_VALUE:[B

    .line 535
    invoke-virtual {p2, v0}, Landroid/bluetooth/BluetoothGattDescriptor;->setValue([B)Z

    .line 537
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {v0, p2}, Landroid/bluetooth/BluetoothGatt;->writeDescriptor(Landroid/bluetooth/BluetoothGattDescriptor;)Z

    .line 540
    :cond_2c
    sget-object p2, Lcom/chipsea/btlib/util/CsBtUtil;->UUID_ISSC_RX:Ljava/util/UUID;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4e

    .line 541
    sget-object p2, Lcom/chipsea/btlib/model/BtGattAttr;->CLIENT_CHARACTERISTIC_CONFIG:Ljava/lang/String;

    .line 543
    invoke-static {p2}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object p2

    .line 542
    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getDescriptor(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattDescriptor;

    move-result-object p1

    if-eqz p1, :cond_4e

    .line 545
    sget-object p2, Landroid/bluetooth/BluetoothGattDescriptor;->ENABLE_NOTIFICATION_VALUE:[B

    .line 546
    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothGattDescriptor;->setValue([B)Z

    .line 547
    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {p2, p1}, Landroid/bluetooth/BluetoothGatt;->writeDescriptor(Landroid/bluetooth/BluetoothGattDescriptor;)Z

    :cond_4e
    return-void

    :cond_4f
    :goto_4f
    const-string p1, "CsBtUtil"

    const-string p2, "BluetoothAdapter not initialized"

    .line 523
    invoke-static {p1, p2}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public closeBluetooth()V
    .registers 2

    .line 231
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_7

    .line 232
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->disable()Z

    :cond_7
    return-void
.end method

.method public closeBluetoothGatt()V
    .registers 2

    .line 383
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    if-nez v0, :cond_5

    return-void

    .line 386
    :cond_5
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGatt;->close()V

    const/4 v0, 0x0

    .line 387
    iput-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    return-void
.end method

.method public connectBTDevice(Ljava/lang/String;)Z
    .registers 7

    .line 332
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    const/4 v1, 0x0

    const-string v2, "CsBtUtil"

    if-eqz v0, :cond_48

    if-nez p1, :cond_a

    goto :goto_48

    :cond_a
    const/4 v3, 0x1

    if-eqz p1, :cond_1e

    .line 337
    iget-object v4, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    if-eqz v4, :cond_1e

    .line 338
    invoke-virtual {v4}, Landroid/bluetooth/BluetoothGatt;->connect()Z

    move-result p1

    if-eqz p1, :cond_1d

    const-string p1, " connectBTDevice sucess  "

    .line 339
    invoke-static {v2, p1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    return v3

    :cond_1d
    return v1

    .line 347
    :cond_1e
    invoke-virtual {v0, p1}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p1

    if-nez p1, :cond_2a

    const-string p1, "Device not found. Unable to connect."

    .line 349
    invoke-static {v2, p1}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    .line 356
    :cond_2a
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->context:Landroid/content/Context;

    iget-object v4, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mGattCallback:Landroid/bluetooth/BluetoothGattCallback;

    invoke-virtual {p1, v0, v1, v4}, Landroid/bluetooth/BluetoothDevice;->connectGatt(Landroid/content/Context;ZLandroid/bluetooth/BluetoothGattCallback;)Landroid/bluetooth/BluetoothGatt;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    if-eqz p1, :cond_47

    const-string p1, "! Already got BluetoothGatt !"

    .line 358
    invoke-static {v2, p1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0xc9

    .line 359
    iput p1, p0, Lcom/chipsea/btlib/util/CsBtUtil;->currentConnectState:I

    .line 360
    sget-object p1, Lcom/chipsea/btlib/util/CsBtUtil;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;

    if-eqz p1, :cond_47

    const/4 v0, 0x4

    .line 361
    invoke-interface {p1, v0}, Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;->bluetoothStateChange(I)V

    :cond_47
    return v3

    :cond_48
    :goto_48
    const-string p1, "connectBTDevice param error"

    .line 333
    invoke-static {v2, p1}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method public disconnectBTDevice()V
    .registers 3

    .line 372
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    if-nez v0, :cond_9

    goto :goto_15

    :cond_9
    const-string v0, "CsBtUtil"

    const-string v1, "disconnectBluetoothGatt"

    .line 375
    invoke-static {v0, v1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 376
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGatt;->disconnect()V

    :cond_15
    :goto_15
    return-void
.end method

.method public isBluetoothEnable()Z
    .registers 2

    .line 240
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_9

    .line 241
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public isConnected()Z
    .registers 4

    .line 252
    iget v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->currentConnectState:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_c

    :cond_c
    return v2
.end method

.method public isTryConnected()Z
    .registers 4

    .line 266
    iget v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->currentConnectState:I

    const/16 v1, 0xc9

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_c

    :cond_c
    return v2
.end method

.method public openBluetooth(Z)V
    .registers 3

    .line 215
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_1c

    if-nez p1, :cond_17

    .line 218
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.bluetooth.adapter.action.REQUEST_ENABLE"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 220
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->context:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_1c

    .line 222
    :cond_17
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothAdapter;->enable()Z

    :cond_1c
    :goto_1c
    return-void
.end method

.method public readCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .registers 3

    .line 395
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    if-eqz v0, :cond_f

    if-nez p1, :cond_b

    goto :goto_f

    .line 399
    :cond_b
    invoke-virtual {v0, p1}, Landroid/bluetooth/BluetoothGatt;->readCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;)Z

    return-void

    :cond_f
    :goto_f
    const-string p1, "CsBtUtil"

    const-string v0, " readCharacteristic : error "

    .line 396
    invoke-static {p1, v0}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setBluetoothListener(Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;)V
    .registers 2

    .line 204
    sput-object p1, Lcom/chipsea/btlib/util/CsBtUtil;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;

    const/4 p1, 0x1

    .line 205
    sput-boolean p1, Lcom/chipsea/btlib/util/CsBtUtil;->isAllowedBroadcast:Z

    return-void
.end method

.method public startSearching()Z
    .registers 3

    const/4 v0, 0x1

    .line 303
    sput-boolean v0, Lcom/chipsea/btlib/util/CsBtUtil;->isAllowedBroadcast:Z

    .line 304
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_16

    .line 305
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 306
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    iget-object v1, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mLeScanCallback:Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothAdapter;->startLeScan(Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)Z

    move-result v0

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    return v0
.end method

.method public startSearching2()Z
    .registers 3

    .line 279
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_13

    .line 280
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 281
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    iget-object v1, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mLeScanCallback:Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothAdapter;->startLeScan(Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)Z

    move-result v0

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    return v0
.end method

.method public stopSearching()V
    .registers 3

    .line 316
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_16

    const/4 v1, 0x0

    .line 317
    sput-boolean v1, Lcom/chipsea/btlib/util/CsBtUtil;->isAllowedBroadcast:Z

    .line 318
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mLeScanCallback:Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    if-eqz v0, :cond_16

    .line 319
    iget-object v1, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v1, v0}, Landroid/bluetooth/BluetoothAdapter;->stopLeScan(Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)V

    :cond_16
    return-void
.end method

.method public stopSearching2()V
    .registers 3

    .line 291
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_13

    .line 292
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mLeScanCallback:Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    if-eqz v0, :cond_13

    .line 293
    iget-object v1, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v1, v0}, Landroid/bluetooth/BluetoothAdapter;->stopLeScan(Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)V

    :cond_13
    return-void
.end method

.method public writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;[B)V
    .registers 6

    .line 411
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    const-string v1, "CsBtUtil"

    if-nez v0, :cond_c

    const-string p1, "mBtGatt error"

    .line 412
    invoke-static {v1, p1}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 415
    :cond_c
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-nez v0, :cond_16

    const-string p1, "mBtAdapter error"

    .line 416
    invoke-static {v1, p1}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_16
    if-nez p1, :cond_1e

    const-string p1, "WriteCharacteristic error"

    .line 420
    invoke-static {v1, p1}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 430
    :cond_1e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "writeCharacteristic --> "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 431
    invoke-static {p2}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 430
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 432
    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->setValue([B)Z

    .line 433
    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {p2, p1}, Landroid/bluetooth/BluetoothGatt;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;)Z

    .line 434
    sget-object p1, Lcom/chipsea/btlib/util/CsBtUtil;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;

    if-eqz p1, :cond_48

    const/4 p2, 0x5

    .line 435
    invoke-interface {p1, p2}, Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;->bluetoothStateChange(I)V

    :cond_48
    return-void
.end method

.method public writeCharacteristic([B)V
    .registers 3

    .line 406
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil;->mWriteCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-virtual {p0, v0, p1}, Lcom/chipsea/btlib/util/CsBtUtil;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;[B)V

    return-void
.end method
