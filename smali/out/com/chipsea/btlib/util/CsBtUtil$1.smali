.class Lcom/chipsea/btlib/util/CsBtUtil$1;
.super Ljava/lang/Object;
.source "CsBtUtil.java"

# interfaces
.implements Landroid/bluetooth/BluetoothAdapter$LeScanCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btlib/util/CsBtUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btlib/util/CsBtUtil;


# direct methods
.method constructor <init>(Lcom/chipsea/btlib/util/CsBtUtil;)V
    .registers 2

    .line 87
    iput-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil$1;->this$0:Lcom/chipsea/btlib/util/CsBtUtil;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLeScan(Landroid/bluetooth/BluetoothDevice;I[B)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    .line 94
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/chipsea/btlib/util/CsBtUtil;->access$000()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "blelockcheck"

    invoke-static {v1, v0}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    invoke-static {}, Lcom/chipsea/btlib/util/CsBtUtil;->access$000()Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 97
    new-instance v0, Lcom/chipsea/btlib/util/CsBtUtil$1$1;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/chipsea/btlib/util/CsBtUtil$1$1;-><init>(Lcom/chipsea/btlib/util/CsBtUtil$1;Landroid/bluetooth/BluetoothDevice;I[B)V

    invoke-static {v0}, Lcom/chipsea/btlib/util/ThreadUtil;->executeThread(Ljava/lang/Runnable;)V

    :cond_2d
    return-void
.end method
