.class Lcom/chipsea/btlib/util/CsBtUtil_v11$2;
.super Landroid/content/BroadcastReceiver;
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

    .line 305
    iput-object p1, p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$2;->this$0:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 309
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.location.MODE_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1a

    .line 310
    invoke-static {}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$100()Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    move-result-object p1

    if-eqz p1, :cond_65

    .line 311
    invoke-static {}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$100()Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->LocationModeChanged()V

    goto :goto_65

    :cond_1a
    const/4 p1, 0x0

    const-string v0, "android.bluetooth.adapter.extra.STATE"

    .line 314
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const-string p2, "CsBtUtil_v11"

    packed-switch p1, :pswitch_data_66

    goto :goto_65

    :pswitch_27
    const-string p1, "blueState: STATE_TURNING_OFF"

    .line 332
    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 333
    invoke-static {}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$100()Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    move-result-object p1

    if-eqz p1, :cond_65

    .line 334
    invoke-static {}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$100()Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->BluetoothTurningOff()V

    goto :goto_65

    :pswitch_3a
    const-string p1, "blueState: STATE_ON"

    .line 326
    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    invoke-static {}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$100()Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    move-result-object p1

    if-eqz p1, :cond_65

    .line 328
    invoke-static {}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$100()Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->BluetoothTurnOn()V

    goto :goto_65

    :pswitch_4d
    const-string p1, "blueState: STATE_TURNING_ON"

    .line 323
    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_65

    :pswitch_53
    const-string p1, "blueState: STATE_OFF"

    .line 317
    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    invoke-static {}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$100()Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    move-result-object p1

    if-eqz p1, :cond_65

    .line 319
    invoke-static {}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->access$100()Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;->BluetoothTurnOff()V

    :cond_65
    :goto_65
    return-void

    :pswitch_data_66
    .packed-switch 0xa
        :pswitch_53
        :pswitch_4d
        :pswitch_3a
        :pswitch_27
    .end packed-switch
.end method
