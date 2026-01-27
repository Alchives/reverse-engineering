.class Lcom/chipsea/code/engine/CsBtEngine$6;
.super Ljava/lang/Object;
.source "CsBtEngine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/code/engine/CsBtEngine;->writeRoleInfoWithV11()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/code/engine/CsBtEngine;

.field final synthetic val$bs:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/chipsea/code/engine/CsBtEngine;Ljava/util/ArrayList;)V
    .registers 3

    .line 573
    iput-object p1, p0, Lcom/chipsea/code/engine/CsBtEngine$6;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    iput-object p2, p0, Lcom/chipsea/code/engine/CsBtEngine$6;->val$bs:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 576
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine$6;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/chipsea/code/engine/CsBtEngine;->access$102(Lcom/chipsea/code/engine/CsBtEngine;Z)Z

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_8
    const/4 v2, 0x2

    if-ge v1, v2, :cond_49

    const/4 v2, 0x0

    .line 578
    :goto_c
    iget-object v3, p0, Lcom/chipsea/code/engine/CsBtEngine$6;->val$bs:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_46

    const-wide/16 v3, 0xc8

    .line 580
    :try_start_16
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_19
    .catch Ljava/lang/InterruptedException; {:try_start_16 .. :try_end_19} :catch_1a

    goto :goto_1e

    :catch_1a
    move-exception v3

    .line 582
    invoke-virtual {v3}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 584
    :goto_1e
    iget-object v3, p0, Lcom/chipsea/code/engine/CsBtEngine$6;->val$bs:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 585
    iget-object v4, p0, Lcom/chipsea/code/engine/CsBtEngine$6;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-static {v4}, Lcom/chipsea/code/engine/CsBtEngine;->access$300(Lcom/chipsea/code/engine/CsBtEngine;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v4

    if-eqz v4, :cond_43

    .line 586
    invoke-static {}, Lcom/chipsea/code/engine/CsBtEngine;->access$000()Lcom/chipsea/btlib/util/CsBtUtil_v11;

    move-result-object v4

    if-eqz v4, :cond_43

    .line 587
    invoke-static {}, Lcom/chipsea/code/engine/CsBtEngine;->access$000()Lcom/chipsea/btlib/util/CsBtUtil_v11;

    move-result-object v4

    iget-object v5, p0, Lcom/chipsea/code/engine/CsBtEngine$6;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-static {v5}, Lcom/chipsea/code/engine/CsBtEngine;->access$300(Lcom/chipsea/code/engine/CsBtEngine;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v5

    sget-object v6, Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;->Sync_UserInfo:Lcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;

    invoke-virtual {v4, v5, v3, v6}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;[BLcom/chipsea/btlib/util/CsBtUtil_v11$Down_Instruction_Type;)Z

    :cond_43
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_46
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 591
    :cond_49
    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine$6;->this$0:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-static {v1, v0}, Lcom/chipsea/code/engine/CsBtEngine;->access$102(Lcom/chipsea/code/engine/CsBtEngine;Z)Z

    return-void
.end method
