.class Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$6;
.super Ljava/util/TimerTask;
.source "BluetoothUpScaleActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->startSchedule()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field sum:I

.field final synthetic this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)V
    .registers 2

    .line 454
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$6;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    const/16 p1, 0x3c

    .line 455
    iput p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$6;->sum:I

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 459
    :cond_0
    :goto_0
    iget v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$6;->sum:I

    if-ltz v0, :cond_3c

    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$6;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3c

    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$6;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$800(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Z

    move-result v0

    if-nez v0, :cond_3c

    const-wide/16 v0, 0x3e8

    .line 461
    :try_start_16
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 462
    iget v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$6;->sum:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$6;->sum:I

    const/16 v2, 0x37

    if-ne v0, v2, :cond_2b

    .line 464
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$6;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->timeHandler:Landroid/os/Handler;

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 466
    :cond_2b
    iget v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$6;->sum:I

    if-nez v0, :cond_0

    .line 467
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$6;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->timeHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z
    :try_end_36
    .catch Ljava/lang/InterruptedException; {:try_start_16 .. :try_end_36} :catch_37

    goto :goto_0

    :catch_37
    move-exception v0

    .line 470
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :cond_3c
    return-void
.end method
