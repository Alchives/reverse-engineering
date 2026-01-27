.class Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl$1$2;
.super Ljava/lang/Object;
.source "LollipopBluetoothLeScannerImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl$1;->onBatchScanResults(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl$1;

.field final synthetic val$device:Landroid/bluetooth/BluetoothDevice;

.field final synthetic val$result:Landroid/bluetooth/le/ScanResult;


# direct methods
.method constructor <init>(Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl$1;Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/le/ScanResult;)V
    .registers 4

    .line 85
    iput-object p1, p0, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl$1$2;->this$1:Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl$1;

    iput-object p2, p0, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl$1$2;->val$device:Landroid/bluetooth/BluetoothDevice;

    iput-object p3, p0, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl$1$2;->val$result:Landroid/bluetooth/le/ScanResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 88
    monitor-enter p0

    .line 89
    :try_start_1
    iget-object v0, p0, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl$1$2;->this$1:Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl$1;

    iget-object v0, v0, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl$1;->this$0:Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl;

    iget-object v1, p0, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl$1$2;->val$device:Landroid/bluetooth/BluetoothDevice;

    iget-object v2, p0, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl$1$2;->val$result:Landroid/bluetooth/le/ScanResult;

    invoke-virtual {v2}, Landroid/bluetooth/le/ScanResult;->getRssi()I

    move-result v2

    iget-object v3, p0, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl$1$2;->val$result:Landroid/bluetooth/le/ScanResult;

    invoke-virtual {v3}, Landroid/bluetooth/le/ScanResult;->getScanRecord()Landroid/bluetooth/le/ScanRecord;

    move-result-object v3

    invoke-virtual {v3}, Landroid/bluetooth/le/ScanRecord;->getBytes()[B

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/chipsea/btlib/scanner/LollipopBluetoothLeScannerImpl;->handleBroadcastInfo(Landroid/bluetooth/BluetoothDevice;I[B)V

    .line 90
    monitor-exit p0

    return-void

    :catchall_1c
    move-exception v0

    monitor-exit p0
    :try_end_1e
    .catchall {:try_start_1 .. :try_end_1e} :catchall_1c

    throw v0
.end method
