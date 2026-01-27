.class Lcom/chipsea/btlib/util/CsBtUtil$2;
.super Landroid/bluetooth/BluetoothGattCallback;
.source "CsBtUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btlib/util/CsBtUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btlib/util/CsBtUtil;


# direct methods
.method constructor <init>(Lcom/chipsea/btlib/util/CsBtUtil;)V
    .registers 2

    .line 115
    iput-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil$2;->this$0:Lcom/chipsea/btlib/util/CsBtUtil;

    invoke-direct {p0}, Landroid/bluetooth/BluetoothGattCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCharacteristicChanged(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .registers 3

    .line 174
    invoke-super {p0, p1, p2}, Landroid/bluetooth/BluetoothGattCallback;->onCharacteristicChanged(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;)V

    .line 176
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil$2;->this$0:Lcom/chipsea/btlib/util/CsBtUtil;

    invoke-static {p1, p2}, Lcom/chipsea/btlib/util/CsBtUtil;->access$600(Lcom/chipsea/btlib/util/CsBtUtil;Landroid/bluetooth/BluetoothGattCharacteristic;)V

    return-void
.end method

.method public onCharacteristicRead(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V
    .registers 4

    .line 159
    invoke-super {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothGattCallback;->onCharacteristicRead(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V

    const-string p1, "CsBtUtil"

    const-string p2, "onCharacteristicRead "

    .line 160
    invoke-static {p1, p2}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onCharacteristicWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V
    .registers 4

    .line 166
    invoke-super {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothGattCallback;->onCharacteristicWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V

    const-string p1, "CsBtUtil"

    const-string p2, " onCharacteristicWrite "

    .line 167
    invoke-static {p1, p2}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onConnectionStateChange(Landroid/bluetooth/BluetoothGatt;II)V
    .registers 5

    .line 120
    invoke-super {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothGattCallback;->onConnectionStateChange(Landroid/bluetooth/BluetoothGatt;II)V

    const-string p1, "CsBtUtil"

    const-string p2, " onConnectionStateChange "

    .line 121
    invoke-static {p1, p2}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x2

    if-ne p3, p2, :cond_33

    const-string p2, "Connected to GATT server. "

    .line 123
    invoke-static {p1, p2}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil$2;->this$0:Lcom/chipsea/btlib/util/CsBtUtil;

    invoke-static {p2}, Lcom/chipsea/btlib/util/CsBtUtil;->access$200(Lcom/chipsea/btlib/util/CsBtUtil;)Landroid/bluetooth/BluetoothGatt;

    move-result-object p2

    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGatt;->discoverServices()Z

    move-result p2

    .line 126
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Attempting to start service discovery:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_55

    :cond_33
    if-nez p3, :cond_55

    const-string p2, "Disconnected from GATT server."

    .line 130
    invoke-static {p1, p2}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 131
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil$2;->this$0:Lcom/chipsea/btlib/util/CsBtUtil;

    const/4 p2, -0x1

    invoke-static {p1, p2}, Lcom/chipsea/btlib/util/CsBtUtil;->access$302(Lcom/chipsea/btlib/util/CsBtUtil;I)I

    .line 132
    invoke-static {}, Lcom/chipsea/btlib/util/CsBtUtil;->access$400()Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;

    move-result-object p1

    if-eqz p1, :cond_55

    .line 133
    invoke-static {}, Lcom/chipsea/btlib/util/CsBtUtil;->access$400()Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;->disconnectBluetooth()V

    .line 134
    invoke-static {}, Lcom/chipsea/btlib/util/CsBtUtil;->access$400()Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;

    move-result-object p1

    const/4 p2, 0x1

    invoke-interface {p1, p2}, Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;->bluetoothStateChange(I)V

    :cond_55
    :goto_55
    return-void
.end method

.method public onReadRemoteRssi(Landroid/bluetooth/BluetoothGatt;II)V
    .registers 4

    .line 182
    invoke-super {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothGattCallback;->onReadRemoteRssi(Landroid/bluetooth/BluetoothGatt;II)V

    const-string p1, "CsBtUtil"

    const-string p2, "onReadRemoteRssi "

    .line 183
    invoke-static {p1, p2}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onServicesDiscovered(Landroid/bluetooth/BluetoothGatt;I)V
    .registers 5

    .line 142
    invoke-super {p0, p1, p2}, Landroid/bluetooth/BluetoothGattCallback;->onServicesDiscovered(Landroid/bluetooth/BluetoothGatt;I)V

    const-string p1, "CsBtUtil"

    const-string v0, "onServicesDiscovered function"

    .line 143
    invoke-static {p1, v0}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p2, :cond_21

    const-string p2, "connetting device sucess"

    .line 146
    invoke-static {p1, p2}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    iget-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil$2;->this$0:Lcom/chipsea/btlib/util/CsBtUtil;

    invoke-static {p1}, Lcom/chipsea/btlib/util/CsBtUtil;->access$200(Lcom/chipsea/btlib/util/CsBtUtil;)Landroid/bluetooth/BluetoothGatt;

    move-result-object p1

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGatt;->getServices()Ljava/util/List;

    move-result-object p1

    .line 149
    iget-object p2, p0, Lcom/chipsea/btlib/util/CsBtUtil$2;->this$0:Lcom/chipsea/btlib/util/CsBtUtil;

    invoke-static {p2, p1}, Lcom/chipsea/btlib/util/CsBtUtil;->access$500(Lcom/chipsea/btlib/util/CsBtUtil;Ljava/util/List;)V

    goto :goto_37

    .line 152
    :cond_21
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onServicesDiscovered received: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    :goto_37
    return-void
.end method
