.class Lcom/chipsea/btcontrol/helper/BLEController$1;
.super Ljava/lang/Object;
.source "BLEController.java"

# interfaces
.implements Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/helper/BLEController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/helper/BLEController;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/helper/BLEController;)V
    .registers 2

    .line 45
    iput-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public BluetoothTurnOff()V
    .registers 1

    return-void
.end method

.method public BluetoothTurnOn()V
    .registers 1

    return-void
.end method

.method public bluetoothStateChange(I)V
    .registers 3

    .line 125
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {v0, p1}, Lcom/chipsea/btcontrol/helper/BLEController;->access$1000(Lcom/chipsea/btcontrol/helper/BLEController;I)V

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1d

    .line 127
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {p1}, Lcom/chipsea/btcontrol/helper/BLEController;->access$900(Lcom/chipsea/btcontrol/helper/BLEController;)Lcom/chipsea/code/engine/CsBtEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/engine/CsBtEngine;->isReconectable()Z

    move-result p1

    if-eqz p1, :cond_1d

    .line 128
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {p1}, Lcom/chipsea/btcontrol/helper/BLEController;->access$900(Lcom/chipsea/btcontrol/helper/BLEController;)Lcom/chipsea/code/engine/CsBtEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/engine/CsBtEngine;->reConnect()V

    :cond_1d
    return-void
.end method

.method public broadcastChipseaData(Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;)V
    .registers 3

    .line 63
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {v0}, Lcom/chipsea/btcontrol/helper/BLEController;->access$000(Lcom/chipsea/btcontrol/helper/BLEController;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 64
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {v0, p1}, Lcom/chipsea/btcontrol/helper/BLEController;->access$100(Lcom/chipsea/btcontrol/helper/BLEController;Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;)V

    goto :goto_13

    .line 66
    :cond_e
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {v0, p1}, Lcom/chipsea/btcontrol/helper/BLEController;->access$200(Lcom/chipsea/btcontrol/helper/BLEController;Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;)V

    :goto_13
    return-void
.end method

.method public matchUserMsg(Lcom/chipsea/btlib/model/device/CsFatConfirm;)V
    .registers 7

    .line 136
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {v0}, Lcom/chipsea/btcontrol/helper/BLEController;->access$800(Lcom/chipsea/btcontrol/helper/BLEController;)Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;

    move-result-object v0

    if-eqz v0, :cond_31

    .line 137
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {v0}, Lcom/chipsea/btcontrol/helper/BLEController;->access$300(Lcom/chipsea/btcontrol/helper/BLEController;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatConfirm;->getWeight()D

    move-result-wide v1

    double-to-float v1, v1

    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatConfirm;->getScaleWeight()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatConfirm;->getScaleProperty()B

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/chipsea/code/engine/DataEngine;->csWeightRoleDataInfo(FLjava/lang/String;BF)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v0

    .line 138
    iget-object v1, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {v1}, Lcom/chipsea/btcontrol/helper/BLEController;->access$800(Lcom/chipsea/btcontrol/helper/BLEController;)Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;

    move-result-object v1

    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatConfirm;->getMatchedRoleList()Ljava/util/ArrayList;

    move-result-object p1

    invoke-interface {v1, v0, p1}, Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;->onMachRole(Lcom/chipsea/mode/RoleDataInfo;Ljava/util/ArrayList;)V

    :cond_31
    return-void
.end method

.method public specialFatScaleInfo(Lcom/chipsea/btlib/model/device/CsFatScale;)V
    .registers 9

    .line 77
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {v0}, Lcom/chipsea/btcontrol/helper/BLEController;->access$300(Lcom/chipsea/btcontrol/helper/BLEController;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/chipsea/code/engine/DataEngine;->csFatRoleDataInfo(Lcom/chipsea/btlib/model/device/CsFatScale;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v0

    .line 80
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getLockFlag()B

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_e7

    .line 81
    iget-object v1, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {v1}, Lcom/chipsea/btcontrol/helper/BLEController;->access$400(Lcom/chipsea/btcontrol/helper/BLEController;)Lcom/chipsea/code/business/ScaleParser;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/ScaleInfo;->getProcotalType()Ljava/lang/String;

    move-result-object v1

    sget-object v4, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->ALIBABA:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {v4}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4a

    iget-object v1, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    .line 82
    invoke-static {v1}, Lcom/chipsea/btcontrol/helper/BLEController;->access$400(Lcom/chipsea/btcontrol/helper/BLEController;)Lcom/chipsea/code/business/ScaleParser;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/ScaleInfo;->getProcotalType()Ljava/lang/String;

    move-result-object v1

    sget-object v4, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->OKOKCloud:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {v4}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_68

    .line 83
    :cond_4a
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getWeighingDate()Ljava/util/Date;

    move-result-object v1

    iget-object v4, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {v4}, Lcom/chipsea/btcontrol/helper/BLEController;->access$500(Lcom/chipsea/btcontrol/helper/BLEController;)Ljava/util/Date;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/Date;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_68

    .line 85
    iget-object v1, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {v1, v3}, Lcom/chipsea/btcontrol/helper/BLEController;->access$602(Lcom/chipsea/btcontrol/helper/BLEController;Z)Z

    .line 86
    iget-object v1, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getWeighingDate()Ljava/util/Date;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/chipsea/btcontrol/helper/BLEController;->access$502(Lcom/chipsea/btcontrol/helper/BLEController;Ljava/util/Date;)Ljava/util/Date;

    .line 90
    :cond_68
    iget-object v1, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {v1}, Lcom/chipsea/btcontrol/helper/BLEController;->access$600(Lcom/chipsea/btcontrol/helper/BLEController;)Z

    move-result v1

    if-eqz v1, :cond_bc

    .line 92
    iget-object v1, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getRoleId()I

    move-result p1

    int-to-long v4, p1

    invoke-static {v1, v4, v5}, Lcom/chipsea/btcontrol/helper/BLEController;->access$702(Lcom/chipsea/btcontrol/helper/BLEController;J)J

    .line 93
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {p1}, Lcom/chipsea/btcontrol/helper/BLEController;->access$400(Lcom/chipsea/btcontrol/helper/BLEController;)Lcom/chipsea/code/business/ScaleParser;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/mode/ScaleInfo;->getProcotalType()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->JD:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {v1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a1

    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {p1}, Lcom/chipsea/btcontrol/helper/BLEController;->access$800(Lcom/chipsea/btcontrol/helper/BLEController;)Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;

    move-result-object p1

    if-eqz p1, :cond_a1

    .line 95
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {p1, v2}, Lcom/chipsea/btcontrol/helper/BLEController;->access$602(Lcom/chipsea/btcontrol/helper/BLEController;Z)Z

    .line 98
    :cond_a1
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {p1}, Lcom/chipsea/btcontrol/helper/BLEController;->access$900(Lcom/chipsea/btcontrol/helper/BLEController;)Lcom/chipsea/code/engine/CsBtEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/engine/CsBtEngine;->syncWriteHistory()V

    .line 100
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {p1}, Lcom/chipsea/btcontrol/helper/BLEController;->access$800(Lcom/chipsea/btcontrol/helper/BLEController;)Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;

    move-result-object p1

    if-eqz p1, :cond_fd

    .line 102
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {p1}, Lcom/chipsea/btcontrol/helper/BLEController;->access$800(Lcom/chipsea/btcontrol/helper/BLEController;)Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;

    move-result-object p1

    invoke-interface {p1, v3, v0}, Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;->onDataChange(ZLcom/chipsea/mode/RoleDataInfo;)V

    goto :goto_fd

    .line 107
    :cond_bc
    iget-object v1, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {v1}, Lcom/chipsea/btcontrol/helper/BLEController;->access$700(Lcom/chipsea/btcontrol/helper/BLEController;)J

    move-result-wide v1

    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getRoleId()I

    move-result v4

    int-to-long v4, v4

    cmp-long v6, v1, v4

    if-eqz v6, :cond_fd

    .line 108
    iget-object v1, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getRoleId()I

    move-result p1

    int-to-long v4, p1

    invoke-static {v1, v4, v5}, Lcom/chipsea/btcontrol/helper/BLEController;->access$702(Lcom/chipsea/btcontrol/helper/BLEController;J)J

    .line 109
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {p1}, Lcom/chipsea/btcontrol/helper/BLEController;->access$800(Lcom/chipsea/btcontrol/helper/BLEController;)Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;

    move-result-object p1

    if-eqz p1, :cond_fd

    .line 110
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {p1}, Lcom/chipsea/btcontrol/helper/BLEController;->access$800(Lcom/chipsea/btcontrol/helper/BLEController;)Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;

    move-result-object p1

    invoke-interface {p1, v3, v0}, Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;->onDataChange(ZLcom/chipsea/mode/RoleDataInfo;)V

    goto :goto_fd

    .line 116
    :cond_e7
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {p1, v3}, Lcom/chipsea/btcontrol/helper/BLEController;->access$602(Lcom/chipsea/btcontrol/helper/BLEController;Z)Z

    .line 117
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {p1}, Lcom/chipsea/btcontrol/helper/BLEController;->access$800(Lcom/chipsea/btcontrol/helper/BLEController;)Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;

    move-result-object p1

    if-eqz p1, :cond_fd

    .line 118
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {p1}, Lcom/chipsea/btcontrol/helper/BLEController;->access$800(Lcom/chipsea/btcontrol/helper/BLEController;)Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;

    move-result-object p1

    invoke-interface {p1, v2, v0}, Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;->onDataChange(ZLcom/chipsea/mode/RoleDataInfo;)V

    :cond_fd
    :goto_fd
    return-void
.end method

.method public syncHistoryEnd()V
    .registers 1

    return-void
.end method

.method public syncHistoryEnd(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;)V"
        }
    .end annotation

    .line 149
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {v0}, Lcom/chipsea/btcontrol/helper/BLEController;->access$800(Lcom/chipsea/btcontrol/helper/BLEController;)Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController$1;->this$0:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-static {v0}, Lcom/chipsea/btcontrol/helper/BLEController;->access$800(Lcom/chipsea/btcontrol/helper/BLEController;)Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;->syncHistoryEnd(Ljava/util/List;)V

    :cond_11
    return-void
.end method
