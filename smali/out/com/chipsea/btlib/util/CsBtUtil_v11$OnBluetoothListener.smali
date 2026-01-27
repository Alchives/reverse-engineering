.class public interface abstract Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;
.super Ljava/lang/Object;
.source "CsBtUtil_v11.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btlib/util/CsBtUtil_v11;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnBluetoothListener"
.end annotation


# virtual methods
.method public abstract BluetoothTurnOff()V
.end method

.method public abstract BluetoothTurnOn()V
.end method

.method public abstract BluetoothTurningOff()V
.end method

.method public abstract LocationModeChanged()V
.end method

.method public abstract bluetoothStateChange(I)V
.end method

.method public abstract bluetoothWriteChannelDone(Landroid/bluetooth/BluetoothGattCharacteristic;)V
.end method

.method public abstract broadcastChipseaData(Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;)V
.end method

.method public abstract broadcastData(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract jdSyncRoleResponse()V
.end method

.method public abstract matchUserMsg(Lcom/chipsea/btlib/model/device/CsFatConfirm;)V
.end method

.method public abstract specialFatScaleInfo(Lcom/chipsea/btlib/model/device/CsFatScale;)V
.end method
