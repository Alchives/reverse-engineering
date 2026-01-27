.class Lcom/chipsea/code/engine/CsBtEngine$5;
.super Ljava/lang/Object;
.source "CsBtEngine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/code/engine/CsBtEngine;->witeJDRoleInfo()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/code/engine/CsBtEngine;

.field final synthetic val$age:B

.field final synthetic val$height:B

.field final synthetic val$sex:B

.field final synthetic val$start:J


# direct methods
.method constructor <init>(Lcom/chipsea/code/engine/CsBtEngine;JBBB)V
    .registers 7

    .line 540
    iput-object p1, p0, Lcom/chipsea/code/engine/CsBtEngine$5;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    iput-wide p2, p0, Lcom/chipsea/code/engine/CsBtEngine$5;->val$start:J

    iput-byte p4, p0, Lcom/chipsea/code/engine/CsBtEngine$5;->val$sex:B

    iput-byte p5, p0, Lcom/chipsea/code/engine/CsBtEngine$5;->val$age:B

    iput-byte p6, p0, Lcom/chipsea/code/engine/CsBtEngine$5;->val$height:B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 543
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine$5;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-static {v0}, Lcom/chipsea/code/engine/CsBtEngine;->access$600(Lcom/chipsea/code/engine/CsBtEngine;)Z

    move-result v0

    if-nez v0, :cond_66

    .line 544
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/chipsea/code/engine/CsBtEngine$5;->val$start:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7530

    cmp-long v4, v0, v2

    if-gez v4, :cond_66

    .line 545
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine$5;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-static {v1}, Lcom/chipsea/code/engine/CsBtEngine;->access$600(Lcom/chipsea/code/engine/CsBtEngine;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "jdSyncRoleResponse"

    invoke-static {v1, v0}, Lcom/chipsea/code/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 v0, 0x96

    .line 547
    :try_start_35
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 548
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine$5;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-static {v0}, Lcom/chipsea/code/engine/CsBtEngine;->access$300(Lcom/chipsea/code/engine/CsBtEngine;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 549
    invoke-static {}, Lcom/chipsea/code/engine/CsBtEngine;->access$000()Lcom/chipsea/btlib/util/CsBtUtil_v11;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 550
    invoke-static {}, Lcom/chipsea/code/engine/CsBtEngine;->access$000()Lcom/chipsea/btlib/util/CsBtUtil_v11;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine$5;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-static {v1}, Lcom/chipsea/code/engine/CsBtEngine;->access$300(Lcom/chipsea/code/engine/CsBtEngine;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v1

    iget-byte v2, p0, Lcom/chipsea/code/engine/CsBtEngine$5;->val$sex:B

    iget-byte v3, p0, Lcom/chipsea/code/engine/CsBtEngine$5;->val$age:B

    iget-byte v4, p0, Lcom/chipsea/code/engine/CsBtEngine$5;->val$height:B

    int-to-short v4, v4

    invoke-static {v2, v3, v4}, Lcom/chipsea/btlib/protocal/syncJdInstruction;->syncUserInformation(BBS)[B

    move-result-object v2

    sget-object v3, Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;->Sync_UserInfo:Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;

    invoke-virtual {v0, v1, v2, v3}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;[BLcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;)Z
    :try_end_60
    .catch Ljava/lang/InterruptedException; {:try_start_35 .. :try_end_60} :catch_61

    goto :goto_0

    :catch_61
    move-exception v0

    .line 553
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :cond_66
    return-void
.end method
