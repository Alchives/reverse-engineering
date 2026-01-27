.class Lcom/chipsea/btlib/MainActivity$5;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btlib/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btlib/MainActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btlib/MainActivity;)V
    .registers 2

    .line 78
    iput-object p1, p0, Lcom/chipsea/btlib/MainActivity$5;->this$0:Lcom/chipsea/btlib/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 83
    iget-object p1, p0, Lcom/chipsea/btlib/MainActivity$5;->this$0:Lcom/chipsea/btlib/MainActivity;

    iget-object p1, p1, Lcom/chipsea/btlib/MainActivity;->mWriteCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-eqz p1, :cond_18

    iget-object p1, p0, Lcom/chipsea/btlib/MainActivity$5;->this$0:Lcom/chipsea/btlib/MainActivity;

    iget-object p1, p1, Lcom/chipsea/btlib/MainActivity;->aaa:Lcom/chipsea/btlib/util/CsBtUtil;

    invoke-virtual {p1}, Lcom/chipsea/btlib/util/CsBtUtil;->isConnected()Z

    move-result p1

    if-eqz p1, :cond_18

    const/16 p1, 0x14

    new-array p1, p1, [B

    .line 84
    fill-array-data p1, :array_26

    goto :goto_19

    :cond_18
    const/4 p1, 0x0

    .line 88
    :goto_19
    iget-object v0, p0, Lcom/chipsea/btlib/MainActivity$5;->this$0:Lcom/chipsea/btlib/MainActivity;

    iget-object v0, v0, Lcom/chipsea/btlib/MainActivity;->aaa:Lcom/chipsea/btlib/util/CsBtUtil;

    iget-object v1, p0, Lcom/chipsea/btlib/MainActivity$5;->this$0:Lcom/chipsea/btlib/MainActivity;

    iget-object v1, v1, Lcom/chipsea/btlib/MainActivity;->mWriteCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-virtual {v0, v1, p1}, Lcom/chipsea/btlib/util/CsBtUtil;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;[B)V

    return-void

    nop

    :array_26
    .array-data 1
        -0x36t
        0x10t
        0xet
        0x1t
        0xet
        0xct
        0xct
        0xct
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x1t
        0xct
        0x2t
        0x1t
        0x0t
        0x0t
    .end array-data
.end method
