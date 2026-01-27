.class Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl$1;
.super Landroid/bluetooth/le/ScanCallback;
.source "LollipopBluetoothLeScannerImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl;


# direct methods
.method constructor <init>(Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl;)V
    .registers 2

    .line 56
    iput-object p1, p0, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl$1;->this$0:Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl;

    invoke-direct {p0}, Landroid/bluetooth/le/ScanCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onBatchScanResults(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/bluetooth/le/ScanResult;",
            ">;)V"
        }
    .end annotation

    .line 78
    invoke-super {p0, p1}, Landroid/bluetooth/le/ScanCallback;->onBatchScanResults(Ljava/util/List;)V

    .line 80
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_7
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/le/ScanResult;

    .line 81
    invoke-virtual {v0}, Landroid/bluetooth/le/ScanResult;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v1

    .line 82
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1e

    return-void

    .line 83
    :cond_1e
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_25

    return-void

    .line 85
    :cond_25
    new-instance v2, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl$1$2;

    invoke-direct {v2, p0, v1, v0}, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl$1$2;-><init>(Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl$1;Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/le/ScanResult;)V

    invoke-static {v2}, Lcom/chipsea/btlib/util/ThreadUtil;->executeThread(Ljava/lang/Runnable;)V

    goto :goto_7

    :cond_2e
    return-void
.end method

.method public onScanFailed(I)V
    .registers 4

    .line 98
    invoke-super {p0, p1}, Landroid/bluetooth/le/ScanCallback;->onScanFailed(I)V

    .line 99
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onScanFailed:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CsBtUtil_v11"

    invoke-static {v0, p1}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onScanResult(ILandroid/bluetooth/le/ScanResult;)V
    .registers 4

    .line 60
    invoke-super {p0, p1, p2}, Landroid/bluetooth/le/ScanCallback;->onScanResult(ILandroid/bluetooth/le/ScanResult;)V

    .line 61
    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object p1

    .line 63
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_e

    return-void

    .line 66
    :cond_e
    new-instance v0, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl$1$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl$1$1;-><init>(Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl$1;Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/le/ScanResult;)V

    invoke-static {v0}, Lcom/chipsea/btlib/util/ThreadUtil;->executeThread(Ljava/lang/Runnable;)V

    return-void
.end method
