.class public Lcom/chipsea/btcontrol/receiver/BluetoothReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BluetoothReceiver.java"


# instance fields
.field private bluetoothListener:Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    const-string p1, "android.bluetooth.adapter.extra.STATE"

    const/4 v0, -0x1

    .line 21
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    packed-switch p1, :pswitch_data_2e

    const/4 p1, 0x0

    goto :goto_27

    :pswitch_c
    const-string p1, "turning off"

    goto :goto_27

    .line 29
    :pswitch_f
    iget-object p1, p0, Lcom/chipsea/btcontrol/receiver/BluetoothReceiver;->bluetoothListener:Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;

    if-eqz p1, :cond_17

    const/4 p2, 0x1

    .line 30
    invoke-interface {p1, p2}, Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;->bluetoothStateChange(I)V

    :cond_17
    const-string p1, "on"

    goto :goto_27

    :pswitch_1a
    const-string p1, "turning on"

    goto :goto_27

    .line 38
    :pswitch_1d
    iget-object p1, p0, Lcom/chipsea/btcontrol/receiver/BluetoothReceiver;->bluetoothListener:Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;

    if-eqz p1, :cond_25

    const/4 p2, 0x2

    .line 39
    invoke-interface {p1, p2}, Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;->bluetoothStateChange(I)V

    :cond_25
    const-string p1, "off"

    .line 43
    :goto_27
    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p2, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_2e
    .packed-switch 0xa
        :pswitch_1d
        :pswitch_1a
        :pswitch_f
        :pswitch_c
    .end packed-switch
.end method

.method public setOnBluetoothListener(Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;)V
    .registers 2

    .line 16
    iput-object p1, p0, Lcom/chipsea/btcontrol/receiver/BluetoothReceiver;->bluetoothListener:Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;

    return-void
.end method
