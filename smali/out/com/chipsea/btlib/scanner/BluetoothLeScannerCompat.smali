.class public abstract Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;
.super Ljava/lang/Object;
.source "BluetoothLeScannerCompat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;
    }
.end annotation


# static fields
.field protected static final TAG:Ljava/lang/String; = "CsBtUtil_v11"


# instance fields
.field private bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

.field private mBoundMac:Ljava/lang/String;

.field private final mHandler:Landroid/os/Handler;

.field private mRefreshInterval:I

.field private mScanRunnable:Ljava/lang/Runnable;

.field private mScanning:Z

.field private searchCallBack:Lcom/chipsea/btlib/util/CsBtUtil_v11$SeachDeviceCallback;


# direct methods
.method protected constructor <init>()V
    .registers 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 29
    iput-boolean v0, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mScanning:Z

    const/16 v0, 0x3e8

    .line 31
    iput v0, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mRefreshInterval:I

    const/4 v0, 0x0

    .line 33
    iput-object v0, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    .line 38
    iput-object v0, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->searchCallBack:Lcom/chipsea/btlib/util/CsBtUtil_v11$SeachDeviceCallback;

    const-string v0, ""

    .line 39
    iput-object v0, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mBoundMac:Ljava/lang/String;

    .line 100
    new-instance v0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$1;

    invoke-direct {v0, p0}, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$1;-><init>(Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;)V

    iput-object v0, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mScanRunnable:Ljava/lang/Runnable;

    .line 42
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;)I
    .registers 1

    .line 27
    iget p0, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mRefreshInterval:I

    return p0
.end method

.method static synthetic access$100(Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;)Landroid/os/Handler;
    .registers 1

    .line 27
    iget-object p0, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method private getManufacturerData([B)[B
    .registers 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 143
    :cond_3
    :goto_3
    :try_start_3
    array-length v3, p1

    if-ge v2, v3, :cond_25

    .line 144
    aget-byte v3, p1, v2

    add-int/lit8 v2, v2, 0x1

    .line 146
    invoke-static {p1, v2, v3}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v4

    add-int/2addr v2, v3

    if-eqz v4, :cond_3

    .line 150
    aget-byte v3, v4, v0

    const/4 v5, -0x1

    if-eq v3, v5, :cond_17

    goto :goto_3

    .line 153
    :cond_17
    array-length v3, v4

    const/4 v5, 0x1

    sub-int/2addr v3, v5

    new-array v1, v3, [B

    .line 154
    invoke-static {v4, v5, v3}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v1
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_20} :catch_21

    goto :goto_3

    :catch_21
    move-exception p1

    .line 160
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_25
    return-object v1
.end method

.method private getProtocalTypeByBroadcast([B)Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;
    .registers 13

    .line 167
    new-instance v0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;-><init>(Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$1;)V

    .line 168
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->UNKNOWN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    iput-object v1, v0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;->protocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 172
    :cond_d
    :try_start_d
    array-length v4, p1

    if-ge v2, v4, :cond_9b

    .line 173
    aget-byte v4, p1, v2

    add-int/lit8 v2, v2, 0x1

    .line 175
    invoke-static {p1, v2, v4}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v5

    add-int/2addr v2, v4

    if-eqz v5, :cond_d

    .line 179
    aget-byte v4, v5, v1

    const/4 v6, -0x1

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-eq v4, v6, :cond_55

    if-eq v4, v7, :cond_29

    const/4 v6, 0x3

    if-eq v4, v6, :cond_29

    goto/16 :goto_94

    :cond_29
    const/4 v4, 0x1

    .line 185
    :goto_2a
    array-length v6, v5

    if-ge v4, v6, :cond_94

    add-int/lit8 v6, v4, 0x1

    .line 186
    array-length v9, v5

    if-gt v6, v9, :cond_53

    .line 187
    aget-byte v9, v5, v4

    const/16 v10, 0x18

    if-ne v9, v10, :cond_44

    aget-byte v9, v5, v6

    const/16 v10, -0x2a

    if-ne v9, v10, :cond_44

    .line 188
    sget-object v3, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->JD:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    iput-object v3, v0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;->protocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    :goto_42
    const/4 v3, 0x1

    goto :goto_53

    .line 190
    :cond_44
    aget-byte v4, v5, v4

    if-ne v4, v7, :cond_53

    aget-byte v4, v5, v6

    const/16 v9, -0x5a

    if-ne v4, v9, :cond_53

    .line 191
    sget-object v3, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->LEXIN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    iput-object v3, v0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;->protocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    goto :goto_42

    :cond_53
    :goto_53
    move v4, v6

    goto :goto_2a

    .line 198
    :cond_55
    array-length v4, v5

    sub-int/2addr v4, v8

    new-array v4, v4, [B

    iput-object v4, v0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;->manufacturerData:[B

    .line 199
    iget-object v4, v0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;->manufacturerData:[B

    array-length v4, v4

    invoke-static {v5, v8, v4}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v4

    iput-object v4, v0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;->manufacturerData:[B

    .line 200
    aget-byte v4, v5, v8

    const/16 v9, -0x36

    if-eq v4, v9, :cond_8f

    aget-byte v4, v5, v8

    const/16 v9, -0x40

    if-ne v4, v9, :cond_71

    goto :goto_8f

    .line 204
    :cond_71
    aget-byte v4, v5, v8

    const/16 v9, -0x58

    if-ne v4, v9, :cond_80

    aget-byte v4, v5, v7

    if-ne v4, v8, :cond_80

    .line 205
    sget-object v3, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->ALIBABA:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    iput-object v3, v0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;->protocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    goto :goto_93

    .line 208
    :cond_80
    aget-byte v4, v5, v8

    if-ne v4, v6, :cond_94

    aget-byte v4, v5, v7

    const/16 v5, -0x10

    if-ne v4, v5, :cond_94

    .line 209
    sget-object v3, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->OKOKCloud:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    iput-object v3, v0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;->protocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    goto :goto_93

    .line 201
    :cond_8f
    :goto_8f
    sget-object v3, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->OKOK:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    iput-object v3, v0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;->protocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;
    :try_end_93
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_93} :catch_97

    :goto_93
    const/4 v3, 0x1

    :cond_94
    :goto_94
    if-eqz v3, :cond_d

    goto :goto_9b

    :catch_97
    move-exception p1

    .line 218
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_9b
    :goto_9b
    return-object v0
.end method


# virtual methods
.method protected handleBroadcastInfo(Landroid/bluetooth/BluetoothDevice;I[B)V
    .registers 8

    const-string p2, "===Broadcast:"

    const-string v0, "Cs"

    .line 225
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "current device MAC:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Name:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CsBtUtil_v11"

    invoke-static {v2, v1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    new-instance v1, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;-><init>(Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$1;)V

    .line 228
    iget-object v2, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->searchCallBack:Lcom/chipsea/btlib/util/CsBtUtil_v11$SeachDeviceCallback;

    if-eqz v2, :cond_52

    iget-object v2, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mBoundMac:Ljava/lang/String;

    if-eqz v2, :cond_52

    .line 229
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mBoundMac:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_56

    .line 230
    iget-object p1, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->searchCallBack:Lcom/chipsea/btlib/util/CsBtUtil_v11$SeachDeviceCallback;

    invoke-direct {p0, p3}, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->getManufacturerData([B)[B

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/chipsea/btlib/util/CsBtUtil_v11$SeachDeviceCallback;->success([B)V

    return-void

    .line 234
    :cond_52
    invoke-direct {p0, p3}, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->getProtocalTypeByBroadcast([B)Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;

    move-result-object v1

    .line 237
    :cond_56
    iget-object p3, v1, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;->protocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    sget-object v2, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->OKOK:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    if-eq p3, v2, :cond_8e

    iget-object p3, v1, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;->protocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    sget-object v2, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->OKOKCloud:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    if-ne p3, v2, :cond_63

    goto :goto_8e

    .line 250
    :cond_63
    iget-object p2, v1, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;->protocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    sget-object p3, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->JD:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    if-eq p2, p3, :cond_75

    iget-object p2, v1, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;->protocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    sget-object p3, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->LEXIN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    if-eq p2, p3, :cond_75

    iget-object p2, v1, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;->protocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    sget-object p3, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->ALIBABA:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    if-ne p2, p3, :cond_e1

    .line 251
    :cond_75
    new-instance p2, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;-><init>(Ljava/lang/String;)V

    .line 252
    iget-object p1, v1, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;->protocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->procotalType:Ljava/lang/String;

    .line 253
    iget-object p1, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    if-eqz p1, :cond_e1

    .line 254
    invoke-interface {p1, p2}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->broadcastChipseaData(Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;)V

    goto :goto_e1

    .line 240
    :cond_8e
    :goto_8e
    :try_start_8e
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget-object v2, v1, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;->manufacturerData:[B

    invoke-static {v2}, Lcom/chipsea/btlib/util/BytesUtil;->bytesToPrintString([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v0, p3}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    new-instance p3, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;

    iget-object v2, v1, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;->manufacturerData:[B

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, v2, p1}, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;-><init>([BLjava/lang/String;)V

    .line 242
    iget-object p1, v1, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$ScanMsg;->protocalType:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p3, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->procotalType:Ljava/lang/String;

    .line 243
    iget-object p1, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    if-eqz p1, :cond_e1

    .line 244
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p3}, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 245
    iget-object p1, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    invoke-interface {p1, p3}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->broadcastChipseaData(Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;)V
    :try_end_dc
    .catch Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException; {:try_start_8e .. :try_end_dc} :catch_dd

    goto :goto_e1

    :catch_dd
    move-exception p1

    .line 248
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;->printStackTrace()V

    :cond_e1
    :goto_e1
    return-void
.end method

.method protected isBluetoothEnable()Z
    .registers 4

    .line 132
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1e

    .line 133
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getState()I

    move-result v0

    .line 134
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v2

    invoke-virtual {v2}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0xc

    if-ne v0, v2, :cond_1e

    const/4 v1, 0x1

    :cond_1e
    return v1
.end method

.method public setBluetoothListener(Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;)V
    .registers 2

    .line 35
    iput-object p1, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->bluetoothListener:Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    return-void
.end method

.method public starSeachBindDevice(Ljava/lang/String;Lcom/chipsea/btlib/util/CsBtUtil_v11$SeachDeviceCallback;)V
    .registers 4

    .line 47
    iget-boolean v0, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mScanning:Z

    if-eqz v0, :cond_c

    const-string p1, "CsBtUtil_v11"

    const-string p2, "Scan thread is running.."

    .line 48
    invoke-static {p1, p2}, Lcom/chipsea/btlib/util/LogUtil;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    const/4 v0, 0x1

    .line 52
    iput-boolean v0, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mScanning:Z

    .line 53
    iput-object p2, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->searchCallBack:Lcom/chipsea/btlib/util/CsBtUtil_v11$SeachDeviceCallback;

    .line 54
    iput-object p1, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mBoundMac:Ljava/lang/String;

    .line 56
    instance-of p1, p0, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl;

    invoke-static {p1}, Lcom/chipsea/btlib/util/ConfigurableDeviceUtil;->IsContinuousScann(Z)Z

    move-result p1

    if-eqz p1, :cond_23

    .line 57
    iget-object p1, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mHandler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mScanRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_26

    .line 60
    :cond_23
    invoke-virtual {p0}, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->startLeScanInternal()Z

    :goto_26
    return-void
.end method

.method protected abstract startLeScanInternal()Z
.end method

.method public startSearching()V
    .registers 3

    .line 76
    iget-boolean v0, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mScanning:Z

    if-eqz v0, :cond_c

    const-string v0, "CsBtUtil_v11"

    const-string v1, "Scan thread is running.."

    .line 77
    invoke-static {v0, v1}, Lcom/chipsea/btlib/util/LogUtil;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    const/4 v0, 0x1

    .line 80
    iput-boolean v0, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mScanning:Z

    const/4 v0, 0x0

    .line 81
    iput-object v0, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->searchCallBack:Lcom/chipsea/btlib/util/CsBtUtil_v11$SeachDeviceCallback;

    .line 82
    instance-of v0, p0, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl;

    invoke-static {v0}, Lcom/chipsea/btlib/util/ConfigurableDeviceUtil;->IsContinuousScann(Z)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 83
    iget-object v0, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mScanRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_25

    .line 86
    :cond_22
    invoke-virtual {p0}, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->startLeScanInternal()Z

    :goto_25
    return-void
.end method

.method protected abstract stopLeScanInternal()V
.end method

.method public stopSeachBindDevice()V
    .registers 3

    const/4 v0, 0x0

    .line 65
    iput-boolean v0, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mScanning:Z

    const/4 v0, 0x0

    .line 66
    iput-object v0, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->searchCallBack:Lcom/chipsea/btlib/util/CsBtUtil_v11$SeachDeviceCallback;

    const-string v0, ""

    .line 67
    iput-object v0, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mBoundMac:Ljava/lang/String;

    .line 68
    iget-object v0, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mScanRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 69
    invoke-virtual {p0}, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->stopLeScanInternal()V

    return-void
.end method

.method public stopSearching()V
    .registers 3

    const/4 v0, 0x0

    .line 95
    iput-boolean v0, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mScanning:Z

    .line 96
    iget-object v0, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->mScanRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 97
    invoke-virtual {p0}, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->stopLeScanInternal()V

    return-void
.end method
