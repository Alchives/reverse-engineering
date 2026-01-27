.class Lcom/chipsea/btlib/util/CsBtUtil_v11$1;
.super Landroid/bluetooth/BluetoothGattCallback;
.source "CsBtUtil_v11.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btlib/util/CsBtUtil_v11;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;


# direct methods
.method constructor <init>(Lcom/chipsea/btlib/util/CsBtUtil_v11;)V
    .registers 2

    .line 130
    iput-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$1;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-direct {p0}, Landroid/bluetooth/BluetoothGattCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCharacteristicChanged(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .registers 3

    .line 214
    invoke-super {p0, p1, p2}, Landroid/bluetooth/BluetoothGattCallback;->onCharacteristicChanged(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;)V

    .line 216
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$1;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-static {p1, p2}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$600(Lcom/chipsea/btlib/util/CsBtUtil_v11;Landroid/bluetooth/BluetoothGattCharacteristic;)V

    return-void
.end method

.method public onCharacteristicRead(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V
    .registers 5

    .line 191
    invoke-super {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothGattCallback;->onCharacteristicRead(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V

    .line 192
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " onCharacteristicRead status:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " descriptor:"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "CsBtUtil_v11"

    invoke-static {p2, p1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onCharacteristicWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V
    .registers 5

    .line 198
    invoke-super {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothGattCallback;->onCharacteristicWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V

    .line 199
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " onCharacteristicWrite status:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " descriptor:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "CsBtUtil_v11"

    invoke-static {p2, p1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$1;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-static {p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$500(Lcom/chipsea/btlib/util/CsBtUtil_v11;)Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;

    move-result-object p1

    if-nez p1, :cond_36

    return-void

    :cond_36
    if-nez p3, :cond_44

    .line 205
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$1;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-static {p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$500(Lcom/chipsea/btlib/util/CsBtUtil_v11;)Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;

    move-result-object p1

    const-string p2, ""

    invoke-interface {p1, p2}, Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;->success(Ljava/lang/Object;)V

    goto :goto_4d

    .line 207
    :cond_44
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$1;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-static {p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$500(Lcom/chipsea/btlib/util/CsBtUtil_v11;)Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;

    move-result-object p1

    invoke-interface {p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;->failed()V

    :goto_4d
    return-void
.end method

.method public onConnectionStateChange(Landroid/bluetooth/BluetoothGatt;II)V
    .registers 7

    .line 134
    invoke-super {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothGattCallback;->onConnectionStateChange(Landroid/bluetooth/BluetoothGatt;II)V

    .line 135
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " onConnectionStateChange status:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " newState:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CsBtUtil_v11"

    invoke-static {v1, v0}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x2

    const/16 v2, 0x85

    if-ne p2, v2, :cond_46

    .line 137
    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$1;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-static {p2, v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$002(Lcom/chipsea/btlib/util/CsBtUtil_v11;I)I

    .line 138
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGatt;->close()V

    .line 139
    invoke-static {}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$100()Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    move-result-object p1

    if-eqz p1, :cond_b8

    .line 140
    invoke-static {}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$100()Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    move-result-object p1

    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$1;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-static {p2}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$000(Lcom/chipsea/btlib/util/CsBtUtil_v11;)I

    move-result p2

    invoke-interface {p1, p2}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->bluetoothStateChange(I)V

    goto :goto_b8

    :cond_46
    if-ne p3, v0, :cond_96

    if-nez p2, :cond_96

    const-string p1, "Connected to GATT server. "

    .line 144
    invoke-static {v1, p1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$1;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    const/4 p2, 0x4

    invoke-static {p1, p2}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$002(Lcom/chipsea/btlib/util/CsBtUtil_v11;I)I

    .line 146
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$1;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-static {p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$200(Lcom/chipsea/btlib/util/CsBtUtil_v11;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$1;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    iget-object p2, p2, Lcom/chipsea/btlib/util/CsBtUtil_v11;->runnableReConnect:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 148
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$1;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-static {p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$300(Lcom/chipsea/btlib/util/CsBtUtil_v11;)Landroid/bluetooth/BluetoothGatt;

    move-result-object p1

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGatt;->discoverServices()Z

    move-result p1

    .line 149
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Attempting to start service discovery:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    invoke-static {}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$100()Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    move-result-object p1

    if-eqz p1, :cond_b8

    .line 152
    invoke-static {}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$100()Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    move-result-object p1

    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$1;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-static {p2}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$000(Lcom/chipsea/btlib/util/CsBtUtil_v11;)I

    move-result p2

    invoke-interface {p1, p2}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->bluetoothStateChange(I)V

    goto :goto_b8

    :cond_96
    if-nez p3, :cond_b8

    const-string p2, "Disconnected from GATT server."

    .line 156
    invoke-static {v1, p2}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGatt;->close()V

    .line 158
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$1;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-static {p1, v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$002(Lcom/chipsea/btlib/util/CsBtUtil_v11;I)I

    .line 159
    invoke-static {}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$100()Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    move-result-object p1

    if-eqz p1, :cond_b8

    .line 160
    invoke-static {}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$100()Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    move-result-object p1

    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$1;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-static {p2}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$000(Lcom/chipsea/btlib/util/CsBtUtil_v11;)I

    move-result p2

    invoke-interface {p1, p2}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->bluetoothStateChange(I)V

    :cond_b8
    :goto_b8
    return-void
.end method

.method public onDescriptorWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I)V
    .registers 5

    .line 227
    invoke-super {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothGattCallback;->onDescriptorWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I)V

    .line 228
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " onDescriptorWrite status:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " descriptor:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattDescriptor;->getCharacteristic()Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object p2

    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "CsBtUtil_v11"

    invoke-static {p2, p1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 230
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$1;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-static {p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$500(Lcom/chipsea/btlib/util/CsBtUtil_v11;)Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;

    move-result-object p1

    if-nez p1, :cond_3a

    return-void

    :cond_3a
    if-nez p3, :cond_48

    .line 234
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$1;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-static {p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$500(Lcom/chipsea/btlib/util/CsBtUtil_v11;)Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;

    move-result-object p1

    const-string p2, ""

    invoke-interface {p1, p2}, Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;->success(Ljava/lang/Object;)V

    goto :goto_51

    .line 236
    :cond_48
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$1;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-static {p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$500(Lcom/chipsea/btlib/util/CsBtUtil_v11;)Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;

    move-result-object p1

    invoke-interface {p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;->failed()V

    :goto_51
    return-void
.end method

.method public onReadRemoteRssi(Landroid/bluetooth/BluetoothGatt;II)V
    .registers 4

    .line 221
    invoke-super {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothGattCallback;->onReadRemoteRssi(Landroid/bluetooth/BluetoothGatt;II)V

    const-string p1, "CsBtUtil_v11"

    const-string p2, "onReadRemoteRssi "

    .line 222
    invoke-static {p1, p2}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onServicesDiscovered(Landroid/bluetooth/BluetoothGatt;I)V
    .registers 6

    .line 170
    invoke-super {p0, p1, p2}, Landroid/bluetooth/BluetoothGattCallback;->onServicesDiscovered(Landroid/bluetooth/BluetoothGatt;I)V

    const-string v0, "CsBtUtil_v11"

    const-string v1, "onServicesDiscovered function"

    .line 171
    invoke-static {v0, v1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p2, :cond_21

    const-string p1, "connetting device sucess"

    .line 174
    invoke-static {v0, p1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$1;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-static {p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$300(Lcom/chipsea/btlib/util/CsBtUtil_v11;)Landroid/bluetooth/BluetoothGatt;

    move-result-object p1

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGatt;->getServices()Ljava/util/List;

    move-result-object p1

    .line 177
    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$1;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-static {p2, p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$400(Lcom/chipsea/btlib/util/CsBtUtil_v11;Ljava/util/List;)V

    goto :goto_53

    .line 179
    :cond_21
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onServicesDiscovered received: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$1;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    const/4 v0, 0x2

    invoke-static {p2, v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$002(Lcom/chipsea/btlib/util/CsBtUtil_v11;I)I

    .line 181
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGatt;->close()V

    .line 182
    invoke-static {}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$100()Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    move-result-object p1

    if-eqz p1, :cond_53

    .line 183
    invoke-static {}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$100()Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    move-result-object p1

    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$1;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-static {p2}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$000(Lcom/chipsea/btlib/util/CsBtUtil_v11;)I

    move-result p2

    invoke-interface {p1, p2}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->bluetoothStateChange(I)V

    :cond_53
    :goto_53
    return-void
.end method
