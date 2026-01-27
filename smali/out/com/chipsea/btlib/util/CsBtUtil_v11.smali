.class public Lcom/chipsea/btlib/util/CsBtUtil_v11;
.super Ljava/lang/Object;
.source "CsBtUtil_v11.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;,
        Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;,
        Lcom/chipsea/btlib/util/CsBtUtil_v11$SeachDeviceCallback;,
        Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;,
        Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;,
        Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;,
        Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;,
        Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;,
        Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;
    }
.end annotation


# static fields
.field public static final SP_DEVICE_PREFIX:Ljava/lang/String; = "device:"

.field public static final SP_NAME:Ljava/lang/String; = "chipsea_btLib"

.field public static final STATE_BLE_CLOSE:I = 0x0

.field public static final STATE_BLE_OPEN:I = 0x1

.field public static final STATE_BROADCAST:I = 0x3

.field public static final STATE_CLOSE:I = 0x2

.field public static final STATE_CONNECTED:I = 0x5

.field public static final STATE_CONNECTED_CALCULATTING:I = 0x7

.field public static final STATE_CONNECTED_WAITSCALE:I = 0x8

.field public static final STATE_CONNECTING:I = 0x4

.field public static final STATE_LOCATION_CHANGED:I = 0xa

.field public static final STATE_WAIT_CONNECT:I = 0x6

.field private static final TAG:Ljava/lang/String; = "CsBtUtil_v11"

.field private static bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;


# instance fields
.field blueStateBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private context:Landroid/content/Context;

.field private mBindedDeviceMac:Ljava/lang/String;

.field private mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private mBtDevice:Landroid/bluetooth/BluetoothDevice;

.field private mBtGatt:Landroid/bluetooth/BluetoothGatt;

.field private mCharacteristicUtil:Lcom/chipsea/btlib/util/CharacteristicUtil;

.field private mCurProtocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

.field private mCurState:I

.field private mGattCallback:Landroid/bluetooth/BluetoothGattCallback;

.field private mIsForceClose:Z

.field private mManufacturerData:[B

.field private mNotifyCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

.field private mProductId:I

.field private final mRefreshInterval:I

.field private mTaskCallback:Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;

.field private mTimerhandler:Landroid/os/Handler;

.field private mWriteCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

.field runnableReConnect:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 245
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 99
    iput-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 100
    iput-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtDevice:Landroid/bluetooth/BluetoothDevice;

    const/16 v1, 0x5dc

    .line 108
    iput v1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mRefreshInterval:I

    const/4 v1, 0x2

    .line 110
    iput v1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurState:I

    const-string v1, ""

    .line 111
    iput-object v1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBindedDeviceMac:Ljava/lang/String;

    .line 112
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->OKOK:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    iput-object v1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurProtocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    const/4 v1, 0x0

    .line 114
    iput-boolean v1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mIsForceClose:Z

    .line 116
    iput-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mTaskCallback:Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;

    .line 117
    iput-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCharacteristicUtil:Lcom/chipsea/btlib/util/CharacteristicUtil;

    .line 130
    new-instance v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$1;

    invoke-direct {v0, p0}, Lcom/chipsea/btlib/util/CsBtUtil_v11$1;-><init>(Lcom/chipsea/btlib/util/CsBtUtil_v11;)V

    iput-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mGattCallback:Landroid/bluetooth/BluetoothGattCallback;

    .line 305
    new-instance v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$2;

    invoke-direct {v0, p0}, Lcom/chipsea/btlib/util/CsBtUtil_v11$2;-><init>(Lcom/chipsea/btlib/util/CsBtUtil_v11;)V

    iput-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->blueStateBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 428
    new-instance v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$3;

    invoke-direct {v0, p0}, Lcom/chipsea/btlib/util/CsBtUtil_v11$3;-><init>(Lcom/chipsea/btlib/util/CsBtUtil_v11;)V

    iput-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->runnableReConnect:Ljava/lang/Runnable;

    .line 246
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 247
    new-instance v0, Lcom/chipsea/btlib/util/CharacteristicUtil;

    invoke-direct {v0, p0}, Lcom/chipsea/btlib/util/CharacteristicUtil;-><init>(Lcom/chipsea/btlib/util/CsBtUtil_v11;)V

    iput-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCharacteristicUtil:Lcom/chipsea/btlib/util/CharacteristicUtil;

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btlib/util/CsBtUtil_v11;)I
    .registers 1

    .line 57
    iget p0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurState:I

    return p0
.end method

.method static synthetic access$002(Lcom/chipsea/btlib/util/CsBtUtil_v11;I)I
    .registers 2

    .line 57
    iput p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurState:I

    return p1
.end method

.method static synthetic access$100()Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;
    .registers 1

    .line 57
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    return-object v0
.end method

.method static synthetic access$200(Lcom/chipsea/btlib/util/CsBtUtil_v11;)Landroid/os/Handler;
    .registers 1

    .line 57
    iget-object p0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mTimerhandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$300(Lcom/chipsea/btlib/util/CsBtUtil_v11;)Landroid/bluetooth/BluetoothGatt;
    .registers 1

    .line 57
    iget-object p0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    return-object p0
.end method

.method static synthetic access$400(Lcom/chipsea/btlib/util/CsBtUtil_v11;Ljava/util/List;)V
    .registers 2

    .line 57
    invoke-direct {p0, p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->displayGattServicesEx(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$500(Lcom/chipsea/btlib/util/CsBtUtil_v11;)Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;
    .registers 1

    .line 57
    iget-object p0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mTaskCallback:Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;

    return-object p0
.end method

.method static synthetic access$600(Lcom/chipsea/btlib/util/CsBtUtil_v11;Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .registers 2

    .line 57
    invoke-direct {p0, p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->handleConnectedInfo(Landroid/bluetooth/BluetoothGattCharacteristic;)V

    return-void
.end method

.method static synthetic access$700(Lcom/chipsea/btlib/util/CsBtUtil_v11;)Z
    .registers 1

    .line 57
    invoke-direct {p0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->connectGATT()Z

    move-result p0

    return p0
.end method

.method static synthetic access$802(Lcom/chipsea/btlib/util/CsBtUtil_v11;[B)[B
    .registers 2

    .line 57
    iput-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mManufacturerData:[B

    return-object p1
.end method

.method private connectGATT()Z
    .registers 8

    .line 360
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    .line 361
    :goto_9
    iget-object v3, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtDevice:Landroid/bluetooth/BluetoothDevice;

    if-nez v3, :cond_f

    const/4 v3, 0x1

    goto :goto_10

    :cond_f
    const/4 v3, 0x0

    .line 362
    :goto_10
    iget-object v4, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    if-nez v4, :cond_16

    const/4 v4, 0x1

    goto :goto_17

    :cond_16
    const/4 v4, 0x0

    .line 364
    :goto_17
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[connectGATT] bAdapterNull:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " bDeviceNull:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " bBtGATTNull:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " DeviceMac:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBindedDeviceMac:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "CsBtUtil_v11"

    invoke-static {v6, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v0, :cond_c6

    .line 368
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBindedDeviceMac:Ljava/lang/String;

    if-nez v0, :cond_56

    goto :goto_c6

    .line 373
    :cond_56
    invoke-virtual {p0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->isBluetoothEnable()Z

    move-result v0

    if-nez v0, :cond_62

    const-string v0, "ble closed"

    .line 374
    invoke-static {v6, v0}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_62
    if-eqz v3, :cond_6f

    .line 379
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    iget-object v3, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBindedDeviceMac:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtDevice:Landroid/bluetooth/BluetoothDevice;

    goto :goto_8c

    .line 381
    :cond_6f
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBindedDeviceMac:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8c

    .line 382
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    iget-object v3, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBindedDeviceMac:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtDevice:Landroid/bluetooth/BluetoothDevice;

    const-string v0, "Bluetooth changed, re-get device."

    .line 383
    invoke-static {v6, v0}, Lcom/chipsea/btlib/util/LogUtil;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 387
    :cond_8c
    :goto_8c
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtDevice:Landroid/bluetooth/BluetoothDevice;

    if-nez v0, :cond_96

    const-string v0, "Device not found. Unable to connect."

    .line 388
    invoke-static {v6, v0}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_96
    if-nez v4, :cond_a5

    .line 394
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGatt;->close()V

    const-string v0, "GATT has been closed manually"

    .line 395
    invoke-static {v6, v0}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 396
    iput-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    .line 398
    :cond_a5
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtDevice:Landroid/bluetooth/BluetoothDevice;

    iget-object v3, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->context:Landroid/content/Context;

    iget-object v4, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mGattCallback:Landroid/bluetooth/BluetoothGattCallback;

    invoke-virtual {v0, v3, v2, v4}, Landroid/bluetooth/BluetoothDevice;->connectGatt(Landroid/content/Context;ZLandroid/bluetooth/BluetoothGattCallback;)Landroid/bluetooth/BluetoothGatt;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    const/4 v0, 0x6

    .line 401
    iput v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurState:I

    .line 402
    sget-object v3, Lcom/chipsea/btlib/util/CsBtUtil_v11;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    if-eqz v3, :cond_bb

    .line 403
    invoke-interface {v3, v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->bluetoothStateChange(I)V

    .line 405
    :cond_bb
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    if-eqz v0, :cond_c5

    const-string v0, "got BluetoothGatt!"

    .line 406
    invoke-static {v6, v0}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_c5
    return v2

    :cond_c6
    :goto_c6
    const-string v0, "connectGATT param error"

    .line 369
    invoke-static {v6, v0}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v2
.end method

.method private displayGattServicesEx(Ljava/util/List;)V
    .registers 9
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

    .line 780
    :cond_3
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurProtocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->ALIBABA:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    const/4 v2, 0x0

    const/4 v3, 0x5

    const/4 v4, 0x1

    if-ne v0, v1, :cond_2d

    .line 782
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCharacteristicUtil:Lcom/chipsea/btlib/util/CharacteristicUtil;

    new-instance v0, Lcom/chipsea/btlib/model/TaskData;

    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->BodyMeasurement:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    invoke-direct {v0, v1, v4}, Lcom/chipsea/btlib/model/TaskData;-><init>(Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;Z)V

    invoke-virtual {p1, v0}, Lcom/chipsea/btlib/util/CharacteristicUtil;->addTask(Lcom/chipsea/btlib/model/TaskData;)V

    .line 783
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCharacteristicUtil:Lcom/chipsea/btlib/util/CharacteristicUtil;

    invoke-virtual {p1}, Lcom/chipsea/btlib/util/CharacteristicUtil;->doTask()V

    .line 785
    iput v3, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurState:I

    .line 786
    sget-object p1, Lcom/chipsea/btlib/util/CsBtUtil_v11;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    if-eqz p1, :cond_128

    .line 787
    invoke-interface {p1, v3}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->bluetoothStateChange(I)V

    .line 788
    sget-object p1, Lcom/chipsea/btlib/util/CsBtUtil_v11;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    invoke-interface {p1, v2}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->bluetoothWriteChannelDone(Landroid/bluetooth/BluetoothGattCharacteristic;)V

    goto/16 :goto_128

    .line 790
    :cond_2d
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurProtocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->OKOKCloud:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    if-ne v0, v1, :cond_60

    .line 791
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCharacteristicUtil:Lcom/chipsea/btlib/util/CharacteristicUtil;

    new-instance v0, Lcom/chipsea/btlib/model/TaskData;

    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->CSNotify:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    invoke-direct {v0, v1, v4}, Lcom/chipsea/btlib/model/TaskData;-><init>(Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;Z)V

    invoke-virtual {p1, v0}, Lcom/chipsea/btlib/util/CharacteristicUtil;->addTask(Lcom/chipsea/btlib/model/TaskData;)V

    .line 792
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCharacteristicUtil:Lcom/chipsea/btlib/util/CharacteristicUtil;

    new-instance v0, Lcom/chipsea/btlib/model/TaskData;

    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->BodyMeasurement:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    invoke-direct {v0, v1, v4}, Lcom/chipsea/btlib/model/TaskData;-><init>(Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;Z)V

    invoke-virtual {p1, v0}, Lcom/chipsea/btlib/util/CharacteristicUtil;->addTask(Lcom/chipsea/btlib/model/TaskData;)V

    .line 793
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCharacteristicUtil:Lcom/chipsea/btlib/util/CharacteristicUtil;

    invoke-virtual {p1}, Lcom/chipsea/btlib/util/CharacteristicUtil;->doTask()V

    .line 795
    iput v3, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurState:I

    .line 796
    sget-object p1, Lcom/chipsea/btlib/util/CsBtUtil_v11;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    if-eqz p1, :cond_128

    .line 797
    invoke-interface {p1, v3}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->bluetoothStateChange(I)V

    .line 798
    sget-object p1, Lcom/chipsea/btlib/util/CsBtUtil_v11;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    invoke-interface {p1, v2}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->bluetoothWriteChannelDone(Landroid/bluetooth/BluetoothGattCharacteristic;)V

    goto/16 :goto_128

    .line 800
    :cond_60
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurProtocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->LEXIN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    if-ne v0, v1, :cond_9f

    .line 801
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCharacteristicUtil:Lcom/chipsea/btlib/util/CharacteristicUtil;

    new-instance v0, Lcom/chipsea/btlib/model/TaskData;

    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->LXUPI:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    invoke-direct {v0, v1, v4}, Lcom/chipsea/btlib/model/TaskData;-><init>(Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;Z)V

    invoke-virtual {p1, v0}, Lcom/chipsea/btlib/util/CharacteristicUtil;->addTask(Lcom/chipsea/btlib/model/TaskData;)V

    .line 802
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCharacteristicUtil:Lcom/chipsea/btlib/util/CharacteristicUtil;

    new-instance v0, Lcom/chipsea/btlib/model/TaskData;

    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->LXUPN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    invoke-direct {v0, v1, v4}, Lcom/chipsea/btlib/model/TaskData;-><init>(Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;Z)V

    invoke-virtual {p1, v0}, Lcom/chipsea/btlib/util/CharacteristicUtil;->addTask(Lcom/chipsea/btlib/model/TaskData;)V

    .line 803
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCharacteristicUtil:Lcom/chipsea/btlib/util/CharacteristicUtil;

    new-instance v0, Lcom/chipsea/btlib/model/TaskData;

    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->LXDOWNN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    invoke-direct {v0, v1, v4}, Lcom/chipsea/btlib/model/TaskData;-><init>(Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;Z)V

    invoke-virtual {p1, v0}, Lcom/chipsea/btlib/util/CharacteristicUtil;->addTask(Lcom/chipsea/btlib/model/TaskData;)V

    .line 804
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCharacteristicUtil:Lcom/chipsea/btlib/util/CharacteristicUtil;

    invoke-virtual {p1}, Lcom/chipsea/btlib/util/CharacteristicUtil;->doTask()V

    .line 806
    iput v3, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurState:I

    .line 807
    sget-object p1, Lcom/chipsea/btlib/util/CsBtUtil_v11;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    if-eqz p1, :cond_128

    .line 808
    invoke-interface {p1, v3}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->bluetoothStateChange(I)V

    .line 809
    sget-object p1, Lcom/chipsea/btlib/util/CsBtUtil_v11;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    invoke-interface {p1, v2}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->bluetoothWriteChannelDone(Landroid/bluetooth/BluetoothGattCharacteristic;)V

    goto/16 :goto_128

    .line 812
    :cond_9f
    invoke-direct {p0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->getServiceUUID()Ljava/lang/String;

    move-result-object v0

    .line 813
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_a7
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_128

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothGattService;

    .line 814
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothGattService;->getUuid()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_a7

    .line 815
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothGattService;->getCharacteristics()Ljava/util/List;

    move-result-object p1

    .line 817
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_c9
    :goto_c9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_128

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 818
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I

    move-result v1

    .line 819
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    or-int/lit8 v5, v1, 0x10

    const-string v6, "CsBtUtil_v11"

    if-lez v5, :cond_fb

    .line 822
    invoke-direct {p0, v4}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->getCharacteristicUUID(Z)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v5

    if-nez v5, :cond_fb

    .line 823
    iput-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mNotifyCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 824
    invoke-direct {p0, v0, v4}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->setCharacteristicNotification(Landroid/bluetooth/BluetoothGattCharacteristic;Z)V

    const-string v5, "-------- got NOTIFY characteristic --------"

    .line 825
    invoke-static {v6, v5}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_fb
    or-int/lit8 v5, v1, 0x8

    if-gtz v5, :cond_103

    or-int/lit8 v1, v1, 0x4

    if-lez v1, :cond_c9

    :cond_103
    const/4 v1, 0x0

    .line 830
    invoke-direct {p0, v1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->getCharacteristicUUID(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_c9

    .line 831
    iput-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mWriteCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 832
    iput v3, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurState:I

    .line 833
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    if-eqz v1, :cond_122

    if-eqz v0, :cond_122

    .line 834
    invoke-interface {v1, v3}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->bluetoothStateChange(I)V

    .line 835
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    iget-object v1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mWriteCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-interface {v0, v1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->bluetoothWriteChannelDone(Landroid/bluetooth/BluetoothGattCharacteristic;)V

    :cond_122
    const-string v0, "-------- got WRITE characteristic --------"

    .line 837
    invoke-static {v6, v0}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_c9

    :cond_128
    :goto_128
    return-void
.end method

.method private enableCharacteristicNotification(Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z
    .registers 7

    .line 885
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    const/4 v1, 0x0

    const-string v2, "CsBtUtil_v11"

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    if-nez v0, :cond_c

    goto :goto_34

    :cond_c
    const/4 v3, 0x1

    .line 890
    invoke-virtual {v0, p1, v3}, Landroid/bluetooth/BluetoothGatt;->setCharacteristicNotification(Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z

    .line 891
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->CLIENT_CHARACTERISTIC_CONFIG:Ljava/lang/String;

    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/bluetooth/BluetoothGattCharacteristic;->getDescriptor(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattDescriptor;

    move-result-object p1

    if-eqz p1, :cond_33

    .line 893
    sget-object v0, Landroid/bluetooth/BluetoothGattDescriptor;->ENABLE_NOTIFICATION_VALUE:[B

    invoke-virtual {p1, v0}, Landroid/bluetooth/BluetoothGattDescriptor;->setValue([B)Z

    if-eqz p2, :cond_28

    .line 895
    sget-object p2, Landroid/bluetooth/BluetoothGattDescriptor;->ENABLE_INDICATION_VALUE:[B

    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothGattDescriptor;->setValue([B)Z

    .line 897
    :cond_28
    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {p2, p1}, Landroid/bluetooth/BluetoothGatt;->writeDescriptor(Landroid/bluetooth/BluetoothGattDescriptor;)Z

    move-result v1

    const-string p1, "enableCharacteristicNotification done!"

    .line 898
    invoke-static {v2, p1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_33
    return v1

    :cond_34
    :goto_34
    const-string p1, "BluetoothAdapter not initialized"

    .line 886
    invoke-static {v2, p1}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method private getCharacteristicUUID(Z)Ljava/lang/String;
    .registers 4

    .line 741
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$5;->$SwitchMap$com$chipsea$btlib$util$CsBtUtil_v11$Protocal_Type:[I

    iget-object v1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurProtocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {v1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1b

    const/4 v1, 0x2

    if-eq v0, v1, :cond_13

    const-string p1, ""

    goto :goto_22

    :cond_13
    if-eqz p1, :cond_18

    .line 751
    sget-object p1, Lcom/chipsea/btlib/model/BtGattAttr;->JD_CHAR_RX_UUID:Ljava/lang/String;

    goto :goto_22

    .line 753
    :cond_18
    sget-object p1, Lcom/chipsea/btlib/model/BtGattAttr;->JD_CHAR_TX_UUID:Ljava/lang/String;

    goto :goto_22

    :cond_1b
    if-eqz p1, :cond_20

    .line 744
    sget-object p1, Lcom/chipsea/btlib/model/BtGattAttr;->CHIPSEA_CHAR_RX_UUID:Ljava/lang/String;

    goto :goto_22

    .line 746
    :cond_20
    sget-object p1, Lcom/chipsea/btlib/model/BtGattAttr;->CHIPSEA_CHAR_TX_UUID:Ljava/lang/String;

    :goto_22
    return-object p1
.end method

.method private getServiceUUID()Ljava/lang/String;
    .registers 3

    .line 766
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$5;->$SwitchMap$com$chipsea$btlib$util$CsBtUtil_v11$Protocal_Type:[I

    iget-object v1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurProtocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {v1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_16

    const/4 v1, 0x2

    if-eq v0, v1, :cond_13

    const-string v0, ""

    goto :goto_18

    .line 771
    :cond_13
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->JD_SERVICE_UUID:Ljava/lang/String;

    goto :goto_18

    .line 768
    :cond_16
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->CHIPSEA_SERVICE_UUID:Ljava/lang/String;

    :goto_18
    return-object v0
.end method

.method private handleConnectedInfo(Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .registers 12

    .line 942
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGattCharacteristic;->getValue()[B

    move-result-object v0

    .line 943
    invoke-static {v0}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToPrintString([B)Ljava/lang/String;

    move-result-object v1

    .line 944
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6536\u5230\u900f\u4f20\u6570\u636e:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CsBtUtil_v11"

    invoke-static {v2, v1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_157

    .line 946
    array-length v1, v0

    if-lez v1, :cond_157

    .line 948
    :try_start_25
    iget-object v1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurProtocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-static {v1}, Lcom/chipsea/btlib/protocal/straightFrameFactory;->getInstance(Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;)Lcom/chipsea/btlib/protocal/iStraightFrame;

    move-result-object v1

    .line 949
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p1

    iget v3, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mProductId:I

    invoke-interface {v1, v0, p1, v3}, Lcom/chipsea/btlib/protocal/iStraightFrame;->process([BLjava/lang/String;I)Lcom/chipsea/btlib/protocal/enumProcessResult;

    move-result-object p1

    .line 951
    sget-object v0, Lcom/chipsea/btlib/protocal/enumProcessResult;->Received_Scale_Data:Lcom/chipsea/btlib/protocal/enumProcessResult;

    if-ne p1, v0, :cond_131

    .line 952
    sget-object p1, Lcom/chipsea/btlib/util/CsBtUtil_v11;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    if-eqz p1, :cond_157

    .line 953
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurProtocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-static {p1}, Lcom/chipsea/btlib/protocal/straightFrameFactory;->getInstance(Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;)Lcom/chipsea/btlib/protocal/iStraightFrame;

    move-result-object p1

    invoke-interface {p1}, Lcom/chipsea/btlib/protocal/iStraightFrame;->getFatScale()Lcom/chipsea/btlib/model/device/CsFatScale;

    move-result-object p1

    .line 954
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getLockFlag()B

    move-result v0

    const-wide/16 v3, 0x0

    const/4 v1, 0x1

    const/16 v5, 0x8

    const/4 v6, 0x7

    const/4 v7, 0x5

    if-ne v0, v1, :cond_80

    .line 955
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getAxunge()D

    move-result-wide v8

    cmpl-double v0, v8, v3

    if-lez v0, :cond_70

    .line 956
    iget-wide v3, p1, Lcom/chipsea/btlib/model/device/CsFatScale;->ori_visceral_fat:D

    const-wide/high16 v8, 0x40d9000000000000L    # 25600.0

    cmpl-double v0, v3, v8

    if-nez v0, :cond_6d

    const/4 v0, 0x2

    .line 957
    invoke-direct {p0, v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->setDeviceInfo(I)V

    goto :goto_70

    .line 959
    :cond_6d
    invoke-direct {p0, v1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->setDeviceInfo(I)V

    .line 963
    :cond_70
    :goto_70
    iget v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurState:I

    if-eq v0, v6, :cond_76

    if-ne v0, v5, :cond_a7

    .line 964
    :cond_76
    iput v7, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurState:I

    .line 965
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    if-eqz v0, :cond_a7

    .line 966
    invoke-interface {v0, v7}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->bluetoothStateChange(I)V

    goto :goto_a7

    .line 971
    :cond_80
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getWeight()D

    move-result-wide v0

    cmpl-double v8, v0, v3

    if-lez v8, :cond_98

    .line 972
    iget v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurState:I

    if-eq v0, v7, :cond_8e

    if-ne v0, v5, :cond_a7

    .line 973
    :cond_8e
    iput v6, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurState:I

    .line 974
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    if-eqz v0, :cond_a7

    .line 975
    invoke-interface {v0, v6}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->bluetoothStateChange(I)V

    goto :goto_a7

    .line 979
    :cond_98
    iget v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurState:I

    if-eq v0, v7, :cond_9e

    if-ne v0, v6, :cond_a7

    .line 980
    :cond_9e
    iput v5, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurState:I

    .line 981
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    if-eqz v0, :cond_a7

    .line 982
    invoke-interface {v0, v5}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->bluetoothStateChange(I)V

    .line 988
    :cond_a7
    :goto_a7
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getWeight()D

    move-result-wide v0

    const-wide v3, 0x40b7700000000000L    # 6000.0

    cmpg-double v5, v0, v3

    if-gez v5, :cond_157

    .line 989
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 990
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->isHistoryData()Z

    move-result v0

    if-eqz v0, :cond_12b

    .line 991
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V
    :try_end_c8
    .catch Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException; {:try_start_25 .. :try_end_c8} :catch_153

    :try_start_c8
    const-string v1, "2010-01-01 00:00:00"

    .line 993
    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    .line 994
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getWeighingDate()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    cmp-long v5, v3, v0

    if-ltz v5, :cond_f9

    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getWeighingDate()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/32 v5, 0x493e0

    add-long/2addr v3, v5

    cmp-long v5, v0, v3

    if-lez v5, :cond_f3

    goto :goto_f9

    .line 997
    :cond_f3
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    invoke-interface {v0, p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->specialFatScaleInfo(Lcom/chipsea/btlib/model/device/CsFatScale;)V

    goto :goto_157

    .line 995
    :cond_f9
    :goto_f9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Illegal data, cur:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " weightDate:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getWeighingDate()Ljava/util/Date;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_125
    .catch Ljava/text/ParseException; {:try_start_c8 .. :try_end_125} :catch_126
    .catch Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException; {:try_start_c8 .. :try_end_125} :catch_153

    goto :goto_157

    :catch_126
    move-exception p1

    .line 1000
    :try_start_127
    invoke-virtual {p1}, Ljava/text/ParseException;->printStackTrace()V

    goto :goto_157

    .line 1004
    :cond_12b
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    invoke-interface {v0, p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->specialFatScaleInfo(Lcom/chipsea/btlib/model/device/CsFatScale;)V

    goto :goto_157

    .line 1008
    :cond_131
    sget-object v0, Lcom/chipsea/btlib/protocal/enumProcessResult;->Sync_JDRole_Resp:Lcom/chipsea/btlib/protocal/enumProcessResult;

    if-ne p1, v0, :cond_13d

    .line 1009
    sget-object p1, Lcom/chipsea/btlib/util/CsBtUtil_v11;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    if-eqz p1, :cond_157

    .line 1010
    invoke-interface {p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->jdSyncRoleResponse()V

    goto :goto_157

    .line 1012
    :cond_13d
    sget-object v0, Lcom/chipsea/btlib/protocal/enumProcessResult;->Match_User_Msg:Lcom/chipsea/btlib/protocal/enumProcessResult;

    if-ne p1, v0, :cond_157

    .line 1013
    instance-of p1, v1, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;

    if-eqz p1, :cond_157

    .line 1014
    check-cast v1, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;

    .line 1015
    sget-object p1, Lcom/chipsea/btlib/util/CsBtUtil_v11;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    if-eqz p1, :cond_157

    .line 1016
    invoke-virtual {v1}, Lcom/chipsea/btlib/protocal/chipseaStraightFrame;->getFatConfirm()Lcom/chipsea/btlib/model/device/CsFatConfirm;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->matchUserMsg(Lcom/chipsea/btlib/model/device/CsFatConfirm;)V
    :try_end_152
    .catch Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException; {:try_start_127 .. :try_end_152} :catch_153

    goto :goto_157

    :catch_153
    move-exception p1

    .line 1021
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;->printStackTrace()V

    :cond_157
    :goto_157
    return-void
.end method

.method private refreshDeviceCache(Landroid/bluetooth/BluetoothGatt;)Z
    .registers 6

    const/4 v0, 0x0

    .line 347
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "refresh"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    if-eqz v1, :cond_23

    new-array v2, v0, [Ljava/lang/Object;

    .line 349
    invoke-virtual {v1, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1b} :catch_1c

    return p1

    :catch_1c
    const-string p1, "CsBtUtil_v11"

    const-string v1, "An exception occured while refreshing device"

    .line 353
    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_23
    return v0
.end method

.method private setCharacteristicNotification(Landroid/bluetooth/BluetoothGattCharacteristic;Z)V
    .registers 5

    .line 858
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    const-string v1, "CsBtUtil_v11"

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    if-nez v0, :cond_b

    goto :goto_3a

    .line 862
    :cond_b
    invoke-virtual {v0, p1, p2}, Landroid/bluetooth/BluetoothGatt;->setCharacteristicNotification(Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z

    .line 864
    sget-object p2, Lcom/chipsea/btlib/model/BtGattAttr;->CLIENT_CHARACTERISTIC_CONFIG:Ljava/lang/String;

    .line 865
    invoke-static {p2}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object p2

    .line 864
    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getDescriptor(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattDescriptor;

    move-result-object p1

    if-eqz p1, :cond_39

    .line 867
    sget-object p2, Landroid/bluetooth/BluetoothGattDescriptor;->ENABLE_NOTIFICATION_VALUE:[B

    .line 868
    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothGattDescriptor;->setValue([B)Z

    .line 869
    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurProtocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->JD:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    if-ne p2, v0, :cond_2f

    .line 870
    sget-object p2, Landroid/bluetooth/BluetoothGattDescriptor;->ENABLE_INDICATION_VALUE:[B

    .line 871
    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothGattDescriptor;->setValue([B)Z

    const-string p2, "setCharacteristicIndication done!"

    .line 872
    invoke-static {v1, p2}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 874
    :cond_2f
    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {p2, p1}, Landroid/bluetooth/BluetoothGatt;->writeDescriptor(Landroid/bluetooth/BluetoothGattDescriptor;)Z

    const-string p1, "setCharacteristicNotification done!"

    .line 875
    invoke-static {v1, p1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_39
    return-void

    :cond_3a
    :goto_3a
    const-string p1, "BluetoothAdapter not initialized"

    .line 859
    invoke-static {v1, p1}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private setDeviceInfo(I)V
    .registers 5

    .line 1046
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBindedDeviceMac:Ljava/lang/String;

    if-nez v0, :cond_5

    return-void

    .line 1047
    :cond_5
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_c

    return-void

    .line 1049
    :cond_c
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->context:Landroid/content/Context;

    const/4 v1, 0x0

    const-string v2, "chipsea_btLib"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1050
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1051
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "device:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBindedDeviceMac:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1052
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method


# virtual methods
.method public autoConnect(Ljava/lang/String;Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;I)V
    .registers 7

    .line 446
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    const-string v1, "CsBtUtil_v11"

    if-eqz v0, :cond_cb

    if-nez p1, :cond_a

    goto/16 :goto_cb

    .line 451
    :cond_a
    iget-boolean v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mIsForceClose:Z

    if-eqz v0, :cond_14

    const-string p1, "Force closed"

    .line 452
    invoke-static {v1, p1}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 456
    :cond_14
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->UNKNOWN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    if-ne p2, v0, :cond_1e

    const-string p1, "Unkown protocal, stop auto connect"

    .line 457
    invoke-static {v1, p1}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 461
    :cond_1e
    invoke-virtual {p0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->isBluetoothEnable()Z

    move-result v0

    if-nez v0, :cond_2a

    const-string p1, "Bluetooth is closed, stop auto connect"

    .line 462
    invoke-static {v1, p1}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 466
    :cond_2a
    invoke-virtual {p0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_36

    const-string p1, "Current state is connected, stop auto connect"

    .line 467
    invoke-static {v1, p1}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 471
    :cond_36
    iput-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBindedDeviceMac:Ljava/lang/String;

    .line 472
    iput-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurProtocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    .line 473
    iput p3, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mProductId:I

    .line 475
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCharacteristicUtil:Lcom/chipsea/btlib/util/CharacteristicUtil;

    if-eqz p1, :cond_43

    .line 476
    invoke-virtual {p1}, Lcom/chipsea/btlib/util/CharacteristicUtil;->clearTask()V

    .line 479
    :cond_43
    invoke-static {}, Lcom/chipsea/btlib/util/ConfigurableDeviceUtil;->getConnectMode()Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;

    move-result-object p1

    sget-object p2, Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;->Alway_Conn:Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;

    const-string v0, " id:"

    const-string v2, " Type:"

    if-ne p1, p2, :cond_8e

    .line 480
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "(Alway_Conn)Device address:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBindedDeviceMac:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurProtocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {p2}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 481
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mTimerhandler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->runnableReConnect:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 482
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mTimerhandler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->runnableReConnect:Ljava/lang/Runnable;

    const-wide/16 v0, 0x5dc

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_ca

    .line 484
    :cond_8e
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "(FSAC)Device address:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBindedDeviceMac:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurProtocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {p2}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 485
    invoke-static {}, Lcom/chipsea/btlib/util/BluetoothScanService;->getInstanace()Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;

    move-result-object p1

    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBindedDeviceMac:Ljava/lang/String;

    new-instance p3, Lcom/chipsea/btlib/util/CsBtUtil_v11$4;

    invoke-direct {p3, p0}, Lcom/chipsea/btlib/util/CsBtUtil_v11$4;-><init>(Lcom/chipsea/btlib/util/CsBtUtil_v11;)V

    invoke-virtual {p1, p2, p3}, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->starSeachBindDevice(Ljava/lang/String;Lcom/chipsea/btlib/util/CsBtUtil_v11$SeachDeviceCallback;)V

    :goto_ca
    return-void

    :cond_cb
    :goto_cb
    const-string p1, "autoConnect param error"

    .line 447
    invoke-static {v1, p1}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public closeBluetooth()V
    .registers 2

    .line 551
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_7

    .line 552
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->disable()Z

    :cond_7
    return-void
.end method

.method public closeBluetoothGatt()V
    .registers 3

    .line 614
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    if-nez v0, :cond_5

    return-void

    .line 617
    :cond_5
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGatt;->close()V

    const/4 v0, 0x0

    .line 618
    iput-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    const/4 v0, 0x2

    .line 619
    iput v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurState:I

    .line 620
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    if-eqz v1, :cond_15

    .line 621
    invoke-interface {v1, v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->bluetoothStateChange(I)V

    :cond_15
    return-void
.end method

.method public disconnectGATT()V
    .registers 3

    .line 279
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    if-eqz v0, :cond_e

    .line 280
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGatt;->disconnect()V

    const-string v0, "CsBtUtil_v11"

    const-string v1, "disconnectGATT"

    .line 281
    invoke-static {v0, v1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    const/4 v0, 0x2

    .line 283
    iput v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurState:I

    return-void
.end method

.method public enableHistroryService()V
    .registers 5

    .line 907
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCharacteristicUtil:Lcom/chipsea/btlib/util/CharacteristicUtil;

    new-instance v1, Lcom/chipsea/btlib/model/TaskData;

    sget-object v2, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->BodyHistory:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/chipsea/btlib/model/TaskData;-><init>(Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;Z)V

    invoke-virtual {v0, v1}, Lcom/chipsea/btlib/util/CharacteristicUtil;->addTask(Lcom/chipsea/btlib/model/TaskData;)V

    .line 908
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCharacteristicUtil:Lcom/chipsea/btlib/util/CharacteristicUtil;

    invoke-virtual {v0}, Lcom/chipsea/btlib/util/CharacteristicUtil;->doTask()V

    return-void
.end method

.method public forceClose(Z)V
    .registers 4

    const/4 v0, 0x1

    .line 590
    iput-boolean v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mIsForceClose:Z

    .line 594
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    .line 595
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGatt;->disconnect()V

    .line 597
    iput-object v1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    :cond_d
    const/4 v0, 0x2

    .line 599
    iput v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurState:I

    if-eqz p1, :cond_1f

    .line 602
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtDevice:Landroid/bluetooth/BluetoothDevice;

    if-eqz p1, :cond_1f

    .line 603
    iput-object v1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtDevice:Landroid/bluetooth/BluetoothDevice;

    const-string p1, "CsBtUtil_v11"

    const-string v0, "forceClose set Bluetooth device to null"

    .line 604
    invoke-static {p1, v0}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1f
    return-void
.end method

.method public getCurBluetoothState()I
    .registers 2

    .line 251
    iget v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurState:I

    return v0
.end method

.method public getDeviceInfo(Ljava/lang/String;)I
    .registers 6

    .line 1039
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->context:Landroid/content/Context;

    const-string v1, "chipsea_btLib"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1040
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "device:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public isBluetoothEnable()Z
    .registers 4

    .line 560
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    .line 561
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getState()I

    move-result v0

    .line 562
    iget-object v2, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v2}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_16

    const/16 v2, 0xc

    if-ne v0, v2, :cond_16

    const/4 v1, 0x1

    :cond_16
    return v1
.end method

.method public isConnected()Z
    .registers 3

    .line 420
    iget v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurState:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_12

    const/4 v1, 0x4

    if-eq v0, v1, :cond_12

    const/4 v1, 0x7

    if-eq v0, v1, :cond_12

    const/16 v1, 0x8

    if-ne v0, v1, :cond_10

    goto :goto_12

    :cond_10
    const/4 v0, 0x0

    goto :goto_2d

    .line 422
    :cond_12
    :goto_12
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isConnected:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCurState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CsBtUtil_v11"

    invoke-static {v1, v0}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    :goto_2d
    return v0
.end method

.method public openBluetooth(Landroid/app/Activity;I)V
    .registers 5

    .line 524
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_12

    .line 525
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.bluetooth.adapter.action.REQUEST_ENABLE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 526
    invoke-virtual {p1, v0, p2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_12
    return-void
.end method

.method public openBluetooth(Z)V
    .registers 3

    .line 535
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_1c

    if-nez p1, :cond_17

    .line 538
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.bluetooth.adapter.action.REQUEST_ENABLE"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 540
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->context:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_1c

    .line 542
    :cond_17
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothAdapter;->enable()Z

    :cond_1c
    :goto_1c
    return-void
.end method

.method public registerReceiver(Landroid/content/Context;)V
    .registers 4

    const/4 v0, 0x0

    .line 258
    iput-boolean v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mIsForceClose:Z

    .line 259
    iput-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->context:Landroid/content/Context;

    .line 261
    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    const-string v1, "4.4"

    invoke-static {v0, v1}, Lcom/chipsea/btlib/util/VerifyUtil;->compareVersion(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_37

    if-eqz p1, :cond_1c

    .line 263
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mTimerhandler:Landroid/os/Handler;

    .line 264
    :cond_1c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "use UI thread to connect: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CsBtUtil_v11"

    invoke-static {v1, v0}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3e

    .line 266
    :cond_37
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mTimerhandler:Landroid/os/Handler;

    .line 268
    :goto_3e
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.bluetooth.adapter.action.STATE_CHANGED"

    .line 269
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.location.MODE_CHANGED"

    .line 270
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 271
    iget-object v1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->blueStateBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method public setBluetoothListener(Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;)V
    .registers 3

    .line 515
    sput-object p1, Lcom/chipsea/btlib/util/CsBtUtil_v11;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    .line 516
    invoke-static {}, Lcom/chipsea/btlib/util/BluetoothScanService;->getInstanace()Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->setBluetoothListener(Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;)V

    return-void
.end method

.method public startLeXinMeasure()V
    .registers 6

    .line 1027
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->LEXIN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-static {v0}, Lcom/chipsea/btlib/protocal/straightFrameFactory;->getInstance(Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;)Lcom/chipsea/btlib/protocal/iStraightFrame;

    move-result-object v0

    check-cast v0, Lcom/chipsea/btlib/protocal/lxStraightFrame;

    .line 1028
    iget-object v1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBindedDeviceMac:Ljava/lang/String;

    iget-object v2, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mManufacturerData:[B

    iget-object v3, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    iget-object v4, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCharacteristicUtil:Lcom/chipsea/btlib/util/CharacteristicUtil;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/chipsea/btlib/protocal/lxStraightFrame;->Init(Ljava/lang/String;[BLandroid/bluetooth/BluetoothGatt;Lcom/chipsea/btlib/util/CharacteristicUtil;)V

    return-void
.end method

.method public startSearching()Z
    .registers 2

    .line 572
    invoke-static {}, Lcom/chipsea/btlib/util/BluetoothScanService;->getInstanace()Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->startSearching()V

    const/4 v0, 0x1

    return v0
.end method

.method public stopAutoConnect()V
    .registers 3

    .line 502
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mTimerhandler:Landroid/os/Handler;

    if-eqz v0, :cond_9

    .line 503
    iget-object v1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->runnableReConnect:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 505
    :cond_9
    invoke-static {}, Lcom/chipsea/btlib/util/ConfigurableDeviceUtil;->getConnectMode()Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;

    move-result-object v0

    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;->FSAC:Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;

    if-ne v0, v1, :cond_18

    .line 506
    invoke-static {}, Lcom/chipsea/btlib/util/BluetoothScanService;->getInstanace()Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->stopSeachBindDevice()V

    :cond_18
    return-void
.end method

.method public stopSearching()V
    .registers 2

    .line 581
    invoke-static {}, Lcom/chipsea/btlib/util/BluetoothScanService;->getInstanace()Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->stopSearching()V

    return-void
.end method

.method public syncCloudData([B)V
    .registers 5

    .line 912
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCharacteristicUtil:Lcom/chipsea/btlib/util/CharacteristicUtil;

    new-instance v1, Lcom/chipsea/btlib/model/TaskData;

    sget-object v2, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->CSDownData:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    invoke-direct {v1, v2, p1}, Lcom/chipsea/btlib/model/TaskData;-><init>(Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;[B)V

    invoke-virtual {v0, v1}, Lcom/chipsea/btlib/util/CharacteristicUtil;->addTask(Lcom/chipsea/btlib/model/TaskData;)V

    .line 913
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCharacteristicUtil:Lcom/chipsea/btlib/util/CharacteristicUtil;

    invoke-virtual {p1}, Lcom/chipsea/btlib/util/CharacteristicUtil;->doTask()V

    return-void
.end method

.method public syncTime2Scale()V
    .registers 7

    .line 921
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/4 v1, 0x7

    new-array v1, v1, [B

    const/4 v2, 0x1

    .line 923
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v3

    int-to-short v3, v3

    invoke-static {v3}, Lcom/chipsea/btlib/util/BytesUtil;->shortToByteArray(S)[B

    move-result-object v3

    .line 924
    aget-byte v4, v3, v2

    const/4 v5, 0x0

    aput-byte v4, v1, v5

    .line 925
    aget-byte v3, v3, v5

    aput-byte v3, v1, v2

    const/4 v3, 0x2

    .line 926
    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v4

    add-int/2addr v4, v2

    int-to-byte v2, v4

    aput-byte v2, v1, v3

    const/4 v2, 0x5

    .line 927
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v3

    int-to-byte v3, v3

    const/4 v4, 0x3

    aput-byte v3, v1, v4

    const/16 v3, 0xb

    .line 928
    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    int-to-byte v3, v3

    const/4 v4, 0x4

    aput-byte v3, v1, v4

    const/16 v3, 0xc

    .line 929
    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    const/16 v2, 0xd

    .line 930
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    int-to-byte v0, v0

    const/4 v2, 0x6

    aput-byte v0, v1, v2

    .line 931
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCharacteristicUtil:Lcom/chipsea/btlib/util/CharacteristicUtil;

    new-instance v2, Lcom/chipsea/btlib/model/TaskData;

    sget-object v3, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->Time:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    invoke-direct {v2, v3, v1}, Lcom/chipsea/btlib/model/TaskData;-><init>(Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;[B)V

    invoke-virtual {v0, v2}, Lcom/chipsea/btlib/util/CharacteristicUtil;->addTask(Lcom/chipsea/btlib/model/TaskData;)V

    .line 932
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mCharacteristicUtil:Lcom/chipsea/btlib/util/CharacteristicUtil;

    invoke-virtual {v0}, Lcom/chipsea/btlib/util/CharacteristicUtil;->doTask()V

    return-void
.end method

.method public unregisterReceiver(Landroid/content/Context;)V
    .registers 4

    .line 291
    :try_start_0
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->blueStateBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_5} :catch_6

    goto :goto_13

    :catch_6
    move-exception p1

    .line 293
    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Receiver not registered"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    :goto_13
    return-void

    .line 297
    :cond_14
    throw p1
.end method

.method public writeCharacteristic(Lcom/chipsea/btlib/model/TaskData;Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;)V
    .registers 7

    .line 682
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->CURRENT_TIME_SERVICE:Ljava/lang/String;

    .line 683
    iget-object v1, p1, Lcom/chipsea/btlib/model/TaskData;->Key:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    sget-object v2, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->Time:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    if-ne v1, v2, :cond_b

    .line 684
    sget-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->CURRENT_TIME:Ljava/lang/String;

    goto :goto_18

    .line 685
    :cond_b
    iget-object v1, p1, Lcom/chipsea/btlib/model/TaskData;->Key:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    sget-object v2, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->CSDownData:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    if-ne v1, v2, :cond_16

    .line 686
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->ISSC_SERVICE_UUID:Ljava/lang/String;

    .line 687
    sget-object v1, Lcom/chipsea/btlib/model/BtGattAttr;->ISSC_CHAR_TX_UUID:Ljava/lang/String;

    goto :goto_18

    :cond_16
    const-string v1, ""

    :goto_18
    const/4 v2, 0x0

    .line 691
    iget-object v3, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/bluetooth/BluetoothGatt;->getService(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattService;

    move-result-object v0

    if-eqz v0, :cond_5d

    .line 693
    invoke-static {v1}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothGattService;->getCharacteristic(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v0

    if-eqz v0, :cond_5d

    .line 695
    iput-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mTaskCallback:Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;

    .line 696
    iget-object p2, p1, Lcom/chipsea/btlib/model/TaskData;->Buffer:[B

    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;->Sync_UserInfo:Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;

    invoke-virtual {p0, v0, p2, v1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;[BLcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;)Z

    move-result v2

    .line 697
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "writeCharacteristic:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p1, p1, Lcom/chipsea/btlib/model/TaskData;->Key:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " succ:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "CsBtUtil_v11"

    invoke-static {p2, p1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5d
    if-nez v2, :cond_66

    .line 701
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mTaskCallback:Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;

    if-eqz p1, :cond_66

    .line 702
    invoke-interface {p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;->failed()V

    :cond_66
    return-void
.end method

.method public writeCharacteristic([BLcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;)V
    .registers 4

    .line 634
    iget-object v0, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mWriteCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-virtual {p0, v0, p1, p2}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;[BLcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;)Z

    return-void
.end method

.method public writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;[BLcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;)Z
    .registers 6

    .line 714
    iget-object p3, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    const/4 v0, 0x0

    const-string v1, "CsBtUtil_v11"

    if-nez p3, :cond_d

    const-string p1, "mBtGatt error"

    .line 715
    invoke-static {v1, p1}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    .line 718
    :cond_d
    iget-object p3, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-nez p3, :cond_17

    const-string p1, "mBtAdapter error"

    .line 719
    invoke-static {v1, p1}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_17
    if-nez p1, :cond_1f

    const-string p1, "WriteCharacteristic error"

    .line 723
    invoke-static {v1, p1}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    .line 727
    :cond_1f
    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->setValue([B)Z

    const/4 p3, 0x1

    .line 728
    invoke-virtual {p1, p3}, Landroid/bluetooth/BluetoothGattCharacteristic;->setWriteType(I)V

    .line 729
    iget-object p3, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {p3, p1}, Landroid/bluetooth/BluetoothGatt;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;)Z

    move-result p1

    .line 730
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "writeCharacteristic --> "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-static {p2}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToHexString([B)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    return p1
.end method

.method public writeDescriptor(Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;)V
    .registers 7

    .line 639
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->BODY_COMPOSITION:Ljava/lang/String;

    .line 641
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->BodyMeasurement:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne p1, v1, :cond_b

    .line 642
    sget-object p1, Lcom/chipsea/btlib/model/BtGattAttr;->BODY_COMPOSITION_MEASUREMENT:Ljava/lang/String;

    goto :goto_39

    .line 643
    :cond_b
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->BodyHistory:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    if-ne p1, v1, :cond_12

    .line 644
    sget-object p1, Lcom/chipsea/btlib/model/BtGattAttr;->BODY_COMPOSITION_HISTORY:Ljava/lang/String;

    goto :goto_39

    .line 645
    :cond_12
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->CSNotify:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    if-ne p1, v1, :cond_1c

    .line 647
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->CHIPSEA_SERVICE_UUID:Ljava/lang/String;

    .line 648
    sget-object p1, Lcom/chipsea/btlib/model/BtGattAttr;->CHIPSEA_CHAR_RX_UUID:Ljava/lang/String;

    :goto_1a
    const/4 v2, 0x0

    goto :goto_39

    .line 649
    :cond_1c
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->LXUPI:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    if-ne p1, v1, :cond_25

    .line 651
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->LX_SERVICE_UUID:Ljava/lang/String;

    .line 652
    sget-object p1, Lcom/chipsea/btlib/model/BtGattAttr;->LX_UP_I_UUID:Ljava/lang/String;

    goto :goto_39

    .line 653
    :cond_25
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->LXUPN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    if-ne p1, v1, :cond_2e

    .line 655
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->LX_SERVICE_UUID:Ljava/lang/String;

    .line 656
    sget-object p1, Lcom/chipsea/btlib/model/BtGattAttr;->LX_UP_N_UUID:Ljava/lang/String;

    goto :goto_1a

    .line 657
    :cond_2e
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->LXDOWNN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    if-ne p1, v1, :cond_37

    .line 659
    sget-object v0, Lcom/chipsea/btlib/model/BtGattAttr;->LX_SERVICE_UUID:Ljava/lang/String;

    .line 660
    sget-object p1, Lcom/chipsea/btlib/model/BtGattAttr;->LX_DOWN_ACK_UUID:Ljava/lang/String;

    goto :goto_1a

    :cond_37
    const-string p1, ""

    .line 664
    :goto_39
    iget-object v1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mBtGatt:Landroid/bluetooth/BluetoothGatt;

    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/bluetooth/BluetoothGatt;->getService(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattService;

    move-result-object v0

    if-eqz v0, :cond_55

    .line 666
    invoke-static {p1}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/bluetooth/BluetoothGattService;->getCharacteristic(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object p1

    if-eqz p1, :cond_55

    .line 668
    iput-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mTaskCallback:Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;

    .line 669
    invoke-direct {p0, p1, v2}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->enableCharacteristicNotification(Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z

    move-result v3

    :cond_55
    if-nez v3, :cond_5e

    .line 673
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11;->mTaskCallback:Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;

    if-eqz p1, :cond_5e

    .line 674
    invoke-interface {p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;->failed()V

    :cond_5e
    return-void
.end method
