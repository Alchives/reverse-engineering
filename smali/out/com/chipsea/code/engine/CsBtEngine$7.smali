.class Lcom/chipsea/code/engine/CsBtEngine$7;
.super Ljava/lang/Object;
.source "CsBtEngine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/code/engine/CsBtEngine;->writeRoleInfo()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/code/engine/CsBtEngine;

.field final synthetic val$height:B

.field final synthetic val$roleInfo:Lcom/chipsea/mode/RoleInfo;

.field final synthetic val$sex:B


# direct methods
.method constructor <init>(Lcom/chipsea/code/engine/CsBtEngine;Lcom/chipsea/mode/RoleInfo;BB)V
    .registers 5

    .line 618
    iput-object p1, p0, Lcom/chipsea/code/engine/CsBtEngine$7;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    iput-object p2, p0, Lcom/chipsea/code/engine/CsBtEngine$7;->val$roleInfo:Lcom/chipsea/mode/RoleInfo;

    iput-byte p3, p0, Lcom/chipsea/code/engine/CsBtEngine$7;->val$sex:B

    iput-byte p4, p0, Lcom/chipsea/code/engine/CsBtEngine$7;->val$height:B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x4

    if-ge v0, v1, :cond_4a

    const-wide/16 v1, 0x96

    .line 624
    :try_start_6
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 625
    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine$7;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-static {v1}, Lcom/chipsea/code/engine/CsBtEngine;->access$300(Lcom/chipsea/code/engine/CsBtEngine;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v1

    if-eqz v1, :cond_42

    .line 626
    invoke-static {}, Lcom/chipsea/code/engine/CsBtEngine;->access$000()Lcom/chipsea/btlib/util/CsBtUtil_v11;

    move-result-object v1

    if-eqz v1, :cond_42

    .line 627
    invoke-static {}, Lcom/chipsea/code/engine/CsBtEngine;->access$000()Lcom/chipsea/btlib/util/CsBtUtil_v11;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/code/engine/CsBtEngine$7;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-static {v2}, Lcom/chipsea/code/engine/CsBtEngine;->access$300(Lcom/chipsea/code/engine/CsBtEngine;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v2

    iget-object v3, p0, Lcom/chipsea/code/engine/CsBtEngine$7;->val$roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v3}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v3

    iget-byte v4, p0, Lcom/chipsea/code/engine/CsBtEngine$7;->val$sex:B

    iget-byte v5, p0, Lcom/chipsea/code/engine/CsBtEngine$7;->val$height:B

    iget-object v6, p0, Lcom/chipsea/code/engine/CsBtEngine$7;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-static {v6}, Lcom/chipsea/code/engine/CsBtEngine;->access$700(Lcom/chipsea/code/engine/CsBtEngine;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v6

    invoke-virtual {v6}, Lcom/chipsea/code/engine/DataEngine;->getCurRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v4, v5, v6}, Lcom/chipsea/btlib/protocal/syncChipseaInstruction;->syncRoleInfo_v10(IBBLjava/lang/String;)[B

    move-result-object v3

    sget-object v4, Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;->Sync_UserInfo:Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;

    invoke-virtual {v1, v2, v3, v4}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;[BLcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;)Z
    :try_end_42
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_42} :catch_45

    :cond_42
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :catch_45
    move-exception v1

    .line 631
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_1

    :cond_4a
    return-void
.end method
