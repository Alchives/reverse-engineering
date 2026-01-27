.class public interface abstract Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;
.super Ljava/lang/Object;
.source "CsBtUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btlib/util/CsBtUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnBluetoothListener"
.end annotation


# virtual methods
.method public abstract bluetoothStateChange(I)V
.end method

.method public abstract broadcastData(Ljava/lang/String;[B)V
.end method

.method public abstract broadcastFatScaleInfo(Lcom/chipsea/btlib/model/device/CsFatScale;Z)V
.end method

.method public abstract broadcastWeigherInfo(Lcom/chipsea/btlib/model/device/CsWeigher;Z)V
.end method

.method public abstract didConnectedGetWriteNotifyCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;Landroid/bluetooth/BluetoothGattCharacteristic;)V
.end method

.method public abstract disconnectBluetooth()V
.end method

.method public abstract specialFatScaleInfo(Lcom/chipsea/btlib/model/device/CsFatScale;Z)V
.end method
