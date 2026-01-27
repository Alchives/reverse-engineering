.class Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl$1;
.super Ljava/lang/Object;
.source "JBBluetoothLeScannerImpl.java"

# interfaces
.implements Landroid/bluetooth/BluetoothAdapter$LeScanCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl;


# direct methods
.method constructor <init>(Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl;)V
    .registers 2

    .line 38
    iput-object p1, p0, Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl$1;->this$0:Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLeScan(Landroid/bluetooth/BluetoothDevice;I[B)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    .line 45
    :cond_3
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_a

    return-void

    .line 49
    :cond_a
    new-instance v0, Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl$1$1;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl$1$1;-><init>(Lcom/chipsea/btlib/scanner/JBBluetoothLeScannerImpl$1;Landroid/bluetooth/BluetoothDevice;I[B)V

    invoke-static {v0}, Lcom/chipsea/btlib/util/ThreadUtil;->executeThread(Ljava/lang/Runnable;)V

    return-void
.end method
