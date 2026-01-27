.class public Lcom/chipsea/btlib/util/BluetoothScanService;
.super Ljava/lang/Object;
.source "BluetoothScanService.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CsBtUtil_v11"

.field private static instanace:Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static IsUseLollipopSDK()Z
    .registers 2

    .line 52
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public static getInstanace()Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;
    .registers 2

    .line 37
    sget-object v0, Lcom/chipsea/btlib/util/BluetoothScanService;->instanace:Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;

    if-nez v0, :cond_25

    .line 38
    invoke-static {}, Lcom/chipsea/btlib/util/BluetoothScanService;->IsUseLollipopSDK()Z

    move-result v0

    const-string v1, "CsBtUtil_v11"

    if-eqz v0, :cond_19

    .line 39
    new-instance v0, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl;

    invoke-direct {v0}, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl;-><init>()V

    sput-object v0, Lcom/chipsea/btlib/util/BluetoothScanService;->instanace:Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;

    const-string v0, "LollipopBluetoothLeScannerImpl created"

    .line 40
    invoke-static {v1, v0}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_25

    .line 42
    :cond_19
    new-instance v0, Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl;

    invoke-direct {v0}, Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl;-><init>()V

    sput-object v0, Lcom/chipsea/btlib/util/BluetoothScanService;->instanace:Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;

    const-string v0, "JBBluetoothLeScannerImpl created"

    .line 43
    invoke-static {v1, v0}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    :cond_25
    :goto_25
    sget-object v0, Lcom/chipsea/btlib/util/BluetoothScanService;->instanace:Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;

    return-object v0
.end method
