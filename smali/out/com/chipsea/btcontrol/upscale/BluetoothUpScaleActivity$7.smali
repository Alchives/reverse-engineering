.class Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$7;
.super Landroid/os/Handler;
.source "BluetoothUpScaleActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)V
    .registers 2

    .line 478
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$7;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 5

    .line 480
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_9

    if-eq p1, v0, :cond_19

    goto :goto_2b

    .line 482
    :cond_9
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$7;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    const/4 v2, 0x3

    invoke-static {p1, v2}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$702(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;I)I

    .line 483
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$7;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->refreshState()V

    .line 484
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$7;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$1100(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)V

    .line 486
    :cond_19
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$7;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$700(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)I

    move-result p1

    if-ne p1, v1, :cond_2b

    .line 487
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$7;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {p1, v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$702(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;I)I

    .line 488
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$7;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->refreshState()V

    :cond_2b
    :goto_2b
    return-void
.end method
