.class public Lcom/chipsea/btlib/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"

# interfaces
.implements Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;


# instance fields
.field aaa:Lcom/chipsea/btlib/util/CsBtUtil;

.field mWriteCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

.field mac:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 16
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 21
    iput-object v0, p0, Lcom/chipsea/btlib/MainActivity;->aaa:Lcom/chipsea/btlib/util/CsBtUtil;

    .line 22
    iput-object v0, p0, Lcom/chipsea/btlib/MainActivity;->mac:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public bluetoothStateChange(I)V
    .registers 2

    return-void
.end method

.method public broadcastData(Ljava/lang/String;[B)V
    .registers 5

    .line 104
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MAC-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " advData-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "XXX"

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    iput-object p1, p0, Lcom/chipsea/btlib/MainActivity;->mac:Ljava/lang/String;

    return-void
.end method

.method public broadcastFatScaleInfo(Lcom/chipsea/btlib/model/device/CsFatScale;Z)V
    .registers 3

    return-void
.end method

.method public broadcastWeigherInfo(Lcom/chipsea/btlib/model/device/CsWeigher;Z)V
    .registers 4

    .line 111
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "weigher-"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "XXX"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public didConnectedGetWriteNotifyCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .registers 3

    .line 135
    iput-object p2, p0, Lcom/chipsea/btlib/MainActivity;->mWriteCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    return-void
.end method

.method public disconnectBluetooth()V
    .registers 3

    const-string v0, ""

    const-string v1, "disconnectBluetooth"

    .line 142
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 7

    .line 26
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 27
    sget p1, Lcom/leaone/btcontrol/libbt/R$layout;->activity_main:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btlib/MainActivity;->setContentView(I)V

    .line 29
    sget p1, Lcom/leaone/btcontrol/libbt/R$id;->bn:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btlib/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 30
    sget v0, Lcom/leaone/btcontrol/libbt/R$id;->bn1:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btlib/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 31
    sget v1, Lcom/leaone/btcontrol/libbt/R$id;->bn2:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btlib/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 32
    sget v2, Lcom/leaone/btcontrol/libbt/R$id;->bn3:I

    invoke-virtual {p0, v2}, Lcom/chipsea/btlib/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 33
    sget v3, Lcom/leaone/btcontrol/libbt/R$id;->bn4:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btlib/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    .line 34
    new-instance v4, Lcom/chipsea/btlib/util/CsBtUtil;

    invoke-direct {v4, p0}, Lcom/chipsea/btlib/util/CsBtUtil;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/chipsea/btlib/MainActivity;->aaa:Lcom/chipsea/btlib/util/CsBtUtil;

    .line 35
    invoke-virtual {v4, p0}, Lcom/chipsea/btlib/util/CsBtUtil;->setBluetoothListener(Lcom/chipsea/btlib/util/CsBtUtil$OnBluetoothListener;)V

    .line 37
    new-instance v4, Lcom/chipsea/btlib/MainActivity$1;

    invoke-direct {v4, p0}, Lcom/chipsea/btlib/MainActivity$1;-><init>(Lcom/chipsea/btlib/MainActivity;)V

    invoke-virtual {p1, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 47
    new-instance p1, Lcom/chipsea/btlib/MainActivity$2;

    invoke-direct {p1, p0}, Lcom/chipsea/btlib/MainActivity$2;-><init>(Lcom/chipsea/btlib/MainActivity;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 56
    new-instance p1, Lcom/chipsea/btlib/MainActivity$3;

    invoke-direct {p1, p0}, Lcom/chipsea/btlib/MainActivity$3;-><init>(Lcom/chipsea/btlib/MainActivity;)V

    invoke-virtual {v1, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 68
    new-instance p1, Lcom/chipsea/btlib/MainActivity$4;

    invoke-direct {p1, p0}, Lcom/chipsea/btlib/MainActivity$4;-><init>(Lcom/chipsea/btlib/MainActivity;)V

    invoke-virtual {v2, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 78
    new-instance p1, Lcom/chipsea/btlib/MainActivity$5;

    invoke-direct {p1, p0}, Lcom/chipsea/btlib/MainActivity$5;-><init>(Lcom/chipsea/btlib/MainActivity;)V

    invoke-virtual {v3, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onDestroy()V
    .registers 2

    .line 97
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 98
    iget-object v0, p0, Lcom/chipsea/btlib/MainActivity;->aaa:Lcom/chipsea/btlib/util/CsBtUtil;

    invoke-virtual {v0}, Lcom/chipsea/btlib/util/CsBtUtil;->stopSearching()V

    return-void
.end method

.method public specialFatScaleInfo(Lcom/chipsea/btlib/model/device/CsFatScale;Z)V
    .registers 3

    return-void
.end method
