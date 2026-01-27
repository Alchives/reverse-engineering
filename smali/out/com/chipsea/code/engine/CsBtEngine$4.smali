.class Lcom/chipsea/code/engine/CsBtEngine$4;
.super Ljava/lang/Object;
.source "CsBtEngine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/code/engine/CsBtEngine;->syncSelectedUserId(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/code/engine/CsBtEngine;

.field final synthetic val$bBuffer:[B


# direct methods
.method constructor <init>(Lcom/chipsea/code/engine/CsBtEngine;[B)V
    .registers 3

    .line 418
    iput-object p1, p0, Lcom/chipsea/code/engine/CsBtEngine$4;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    iput-object p2, p0, Lcom/chipsea/code/engine/CsBtEngine$4;->val$bBuffer:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0xa

    if-ge v0, v1, :cond_45

    .line 422
    invoke-static {}, Lcom/chipsea/code/engine/CsBtEngine;->access$000()Lcom/chipsea/btlib/util/CsBtUtil_v11;

    move-result-object v1

    if-eqz v1, :cond_38

    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine$4;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-static {v1}, Lcom/chipsea/code/engine/CsBtEngine;->access$100(Lcom/chipsea/code/engine/CsBtEngine;)Z

    move-result v1

    if-nez v1, :cond_38

    .line 423
    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine$4;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-static {v1}, Lcom/chipsea/code/engine/CsBtEngine;->access$200(Lcom/chipsea/code/engine/CsBtEngine;)Z

    move-result v1

    if-eqz v1, :cond_1c

    goto :goto_45

    .line 424
    :cond_1c
    invoke-static {}, Lcom/chipsea/code/engine/CsBtEngine;->access$000()Lcom/chipsea/btlib/util/CsBtUtil_v11;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/code/engine/CsBtEngine$4;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-static {v2}, Lcom/chipsea/code/engine/CsBtEngine;->access$300(Lcom/chipsea/code/engine/CsBtEngine;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v2

    iget-object v3, p0, Lcom/chipsea/code/engine/CsBtEngine$4;->val$bBuffer:[B

    sget-object v4, Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;->Sync_UserInfo:Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;

    invoke-virtual {v1, v2, v3, v4}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;[BLcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;)Z

    const-wide/16 v1, 0x320

    .line 426
    :try_start_2f
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_32
    .catch Ljava/lang/InterruptedException; {:try_start_2f .. :try_end_32} :catch_33

    goto :goto_42

    :catch_33
    move-exception v1

    .line 428
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_42

    :cond_38
    const-wide/16 v1, 0x1f4

    .line 432
    :try_start_3a
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3d
    .catch Ljava/lang/InterruptedException; {:try_start_3a .. :try_end_3d} :catch_3e

    goto :goto_42

    :catch_3e
    move-exception v1

    .line 434
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_42
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_45
    :goto_45
    return-void
.end method
