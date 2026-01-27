.class Lcom/chipsea/code/engine/CsBtEngine$3;
.super Ljava/lang/Object;
.source "CsBtEngine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/code/engine/CsBtEngine;->syncWriteHistory()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/code/engine/CsBtEngine;


# direct methods
.method constructor <init>(Lcom/chipsea/code/engine/CsBtEngine;)V
    .registers 2

    .line 392
    iput-object p1, p0, Lcom/chipsea/code/engine/CsBtEngine$3;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x1

    if-ge v0, v1, :cond_32

    const-wide/16 v1, 0x96

    .line 397
    :try_start_6
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_9
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_9} :catch_a

    goto :goto_e

    :catch_a
    move-exception v1

    .line 399
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 401
    :goto_e
    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine$3;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-static {v1}, Lcom/chipsea/code/engine/CsBtEngine;->access$300(Lcom/chipsea/code/engine/CsBtEngine;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v1

    if-eqz v1, :cond_2f

    .line 402
    invoke-static {}, Lcom/chipsea/code/engine/CsBtEngine;->access$000()Lcom/chipsea/btlib/util/CsBtUtil_v11;

    move-result-object v1

    if-eqz v1, :cond_2f

    .line 403
    invoke-static {}, Lcom/chipsea/code/engine/CsBtEngine;->access$000()Lcom/chipsea/btlib/util/CsBtUtil_v11;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/code/engine/CsBtEngine$3;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-static {v2}, Lcom/chipsea/code/engine/CsBtEngine;->access$300(Lcom/chipsea/code/engine/CsBtEngine;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v2

    invoke-static {}, Lcom/chipsea/btlib/protocal/syncChipseaInstruction;->sycnRetrieveHistoryData_v11()[B

    move-result-object v3

    sget-object v4, Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;->Sync_UserInfo:Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;

    invoke-virtual {v1, v2, v3, v4}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;[BLcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;)Z

    :cond_2f
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_32
    return-void
.end method
