.class Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl$1$1;
.super Ljava/lang/Object;
.source "JBBluetoothLeScannerImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl$1;->onLeScan(Landroid/bluetooth/BluetoothDevice;I[B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl$1;

.field final synthetic val$device:Landroid/bluetooth/BluetoothDevice;

.field final synthetic val$rssi:I

.field final synthetic val$scanRecord:[B


# direct methods
.method constructor <init>(Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl$1;Landroid/bluetooth/BluetoothDevice;I[B)V
    .registers 5

    .line 49
    iput-object p1, p0, Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl$1$1;->this$1:Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl$1;

    iput-object p2, p0, Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl$1$1;->val$device:Landroid/bluetooth/BluetoothDevice;

    iput p3, p0, Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl$1$1;->val$rssi:I

    iput-object p4, p0, Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl$1$1;->val$scanRecord:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 52
    monitor-enter p0

    .line 53
    :try_start_1
    iget-object v0, p0, Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl$1$1;->this$1:Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl$1;

    iget-object v0, v0, Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl$1;->this$0:Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl;

    iget-object v1, p0, Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl$1$1;->val$device:Landroid/bluetooth/BluetoothDevice;

    iget v2, p0, Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl$1$1;->val$rssi:I

    iget-object v3, p0, Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl$1$1;->val$scanRecord:[B

    invoke-virtual {v0, v1, v2, v3}, Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl;->handleBroadcastInfo(Landroid/bluetooth/BluetoothDevice;I[B)V

    .line 54
    monitor-exit p0

    return-void

    :catchall_10
    move-exception v0

    monitor-exit p0
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_10

    throw v0
.end method
