.class Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$1;
.super Ljava/lang/Object;
.source "BluetoothLeScannerCompat.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;


# direct methods
.method constructor <init>(Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;)V
    .registers 2

    .line 100
    iput-object p1, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$1;->this$0:Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    const-string v0, "CsBtUtil_v11"

    .line 104
    :try_start_2
    iget-object v1, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$1;->this$0:Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;

    invoke-virtual {v1}, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->isBluetoothEnable()Z

    move-result v1

    if-eqz v1, :cond_37

    const-string v1, "stopLeScanInternal"

    .line 106
    invoke-static {v0, v1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    iget-object v1, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$1;->this$0:Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;

    invoke-virtual {v1}, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->stopLeScanInternal()V

    .line 111
    iget-object v1, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$1;->this$0:Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;

    invoke-virtual {v1}, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->isBluetoothEnable()Z

    move-result v1

    if-eqz v1, :cond_37

    const-string v1, "startLeScanInternal"

    .line 112
    invoke-static {v0, v1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    iget-object v1, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$1;->this$0:Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;

    invoke-virtual {v1}, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->startLeScanInternal()Z

    .line 118
    iget-object v1, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$1;->this$0:Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;

    invoke-static {v1}, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->access$100(Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;)Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat$1;->this$0:Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;

    invoke-static {v2}, Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;->access$000(Lcom/chipsea/btlib/scanner/BluetoothLeScannerCompat;)I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_36} :catch_38

    goto :goto_40

    :cond_37
    return-void

    :catch_38
    move-exception v1

    .line 120
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_40
    return-void
.end method
