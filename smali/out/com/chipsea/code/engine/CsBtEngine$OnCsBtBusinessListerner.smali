.class public interface abstract Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;
.super Ljava/lang/Object;
.source "CsBtEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/code/engine/CsBtEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnCsBtBusinessListerner"
.end annotation


# virtual methods
.method public abstract BluetoothTurnOff()V
.end method

.method public abstract BluetoothTurnOn()V
.end method

.method public abstract bluetoothStateChange(I)V
.end method

.method public abstract broadcastChipseaData(Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;)V
.end method

.method public abstract matchUserMsg(Lcom/chipsea/btlib/model/device/CsFatConfirm;)V
.end method

.method public abstract specialFatScaleInfo(Lcom/chipsea/btlib/model/device/CsFatScale;)V
.end method

.method public abstract syncHistoryEnd()V
.end method

.method public abstract syncHistoryEnd(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;)V"
        }
    .end annotation
.end method
