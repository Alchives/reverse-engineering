.class public Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl;
.super Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;
.source "JBBluetoothLeScannerImpl.java"


# instance fields
.field private mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private mLeScanCallback:Landroid/bluetooth/BluetoothAdapter$LeScanCallback;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 17
    invoke-direct {p0}, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;-><init>()V

    .line 38
    new-instance v0, Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl$1;

    invoke-direct {v0, p0}, Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl$1;-><init>(Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl;)V

    iput-object v0, p0, Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl;->mLeScanCallback:Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    .line 18
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    return-void
.end method


# virtual methods
.method public startLeScanInternal()Z
    .registers 3

    .line 22
    iget-object v0, p0, Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_b

    .line 23
    iget-object v1, p0, Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl;->mLeScanCallback:Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothAdapter;->startLeScan(Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)Z

    move-result v0

    return v0

    :cond_b
    const/4 v0, 0x0

    return v0
.end method

.method public stopLeScanInternal()V
    .registers 3

    .line 32
    iget-object v0, p0, Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_9

    .line 33
    iget-object v1, p0, Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl;->mLeScanCallback:Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothAdapter;->stopLeScan(Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)V

    :cond_9
    return-void
.end method
