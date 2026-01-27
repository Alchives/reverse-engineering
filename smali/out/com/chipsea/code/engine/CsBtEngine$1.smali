.class Lcom/chipsea/code/engine/CsBtEngine$1;
.super Ljava/lang/Object;
.source "CsBtEngine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/code/engine/CsBtEngine;->writeSelecedRole(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/code/engine/CsBtEngine;

.field final synthetic val$id:I


# direct methods
.method constructor <init>(Lcom/chipsea/code/engine/CsBtEngine;I)V
    .registers 3

    .line 246
    iput-object p1, p0, Lcom/chipsea/code/engine/CsBtEngine$1;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    iput p2, p0, Lcom/chipsea/code/engine/CsBtEngine$1;->val$id:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0xa

    if-ge v0, v1, :cond_3e

    .line 250
    invoke-static {}, Lcom/chipsea/code/engine/CsBtEngine;->access$000()Lcom/chipsea/btlib/util/CsBtUtil_v11;

    move-result-object v1

    if-eqz v1, :cond_3b

    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine$1;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-static {v1}, Lcom/chipsea/code/engine/CsBtEngine;->access$100(Lcom/chipsea/code/engine/CsBtEngine;)Z

    move-result v1

    if-nez v1, :cond_3b

    .line 251
    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine$1;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-static {v1}, Lcom/chipsea/code/engine/CsBtEngine;->access$200(Lcom/chipsea/code/engine/CsBtEngine;)Z

    move-result v1

    if-eqz v1, :cond_1c

    goto :goto_3e

    .line 252
    :cond_1c
    invoke-static {}, Lcom/chipsea/code/engine/CsBtEngine;->access$000()Lcom/chipsea/btlib/util/CsBtUtil_v11;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/code/engine/CsBtEngine$1;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-static {v2}, Lcom/chipsea/code/engine/CsBtEngine;->access$300(Lcom/chipsea/code/engine/CsBtEngine;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v2

    iget v3, p0, Lcom/chipsea/code/engine/CsBtEngine$1;->val$id:I

    invoke-static {v3}, Lcom/chipsea/btlib/protocal/syncChipseaInstruction;->syncSelectedUserId(I)[B

    move-result-object v3

    sget-object v4, Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;->Sync_UserInfo:Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;

    invoke-virtual {v1, v2, v3, v4}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;[BLcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;)Z

    const-wide/16 v1, 0x320

    .line 254
    :try_start_33
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_36
    .catch Ljava/lang/InterruptedException; {:try_start_33 .. :try_end_36} :catch_37

    goto :goto_3b

    :catch_37
    move-exception v1

    .line 256
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_3b
    :goto_3b
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3e
    :goto_3e
    return-void
.end method
