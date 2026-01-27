.class public Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl;
.super Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;
.source "LollipopBluetoothLeScannerImpl.java"


# instance fields
.field private callback:Landroid/bluetooth/le/ScanCallback;

.field private mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;-><init>()V

    .line 56
    new-instance v0, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl$1;

    invoke-direct {v0, p0}, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl$1;-><init>(Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl;)V

    iput-object v0, p0, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl;->callback:Landroid/bluetooth/le/ScanCallback;

    .line 22
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    return-void
.end method


# virtual methods
.method public startLeScanInternal()Z
    .registers 5

    .line 27
    new-instance v0, Landroid/bluetooth/le/ScanSettings$Builder;

    invoke-direct {v0}, Landroid/bluetooth/le/ScanSettings$Builder;-><init>()V

    const/4 v1, 0x2

    .line 30
    invoke-virtual {v0, v1}, Landroid/bluetooth/le/ScanSettings$Builder;->setScanMode(I)Landroid/bluetooth/le/ScanSettings$Builder;

    .line 32
    iget-object v1, p0, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    const/4 v2, 0x0

    if-eqz v1, :cond_20

    .line 33
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothLeScanner()Landroid/bluetooth/le/BluetoothLeScanner;

    move-result-object v1

    if-eqz v1, :cond_20

    const/4 v2, 0x0

    .line 35
    invoke-virtual {v0}, Landroid/bluetooth/le/ScanSettings$Builder;->build()Landroid/bluetooth/le/ScanSettings;

    move-result-object v0

    iget-object v3, p0, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl;->callback:Landroid/bluetooth/le/ScanCallback;

    invoke-virtual {v1, v2, v0, v3}, Landroid/bluetooth/le/BluetoothLeScanner;->startScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V

    const/4 v0, 0x1

    return v0

    :cond_20
    return v2
.end method

.method public stopLeScanInternal()V
    .registers 3

    .line 47
    iget-object v0, p0, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_f

    .line 48
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothLeScanner()Landroid/bluetooth/le/BluetoothLeScanner;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 50
    iget-object v1, p0, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl;->callback:Landroid/bluetooth/le/ScanCallback;

    invoke-virtual {v0, v1}, Landroid/bluetooth/le/BluetoothLeScanner;->stopScan(Landroid/bluetooth/le/ScanCallback;)V

    :cond_f
    return-void
.end method
