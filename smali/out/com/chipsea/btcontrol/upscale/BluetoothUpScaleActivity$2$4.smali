.class Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$4;
.super Ljava/lang/Object;
.source "BluetoothUpScaleActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->onStateChange(ILjava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

.field final synthetic val$state:I


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;I)V
    .registers 3

    .line 248
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$4;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iput p2, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$4;->val$state:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 251
    iget v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$4;->val$state:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_a

    if-eq v0, v2, :cond_a

    if-ne v0, v1, :cond_12

    .line 252
    :cond_a
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$4;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    const/4 v3, 0x0

    invoke-static {v0, v3}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$202(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;Z)Z

    .line 255
    :cond_12
    iget v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$4;->val$state:I

    if-nez v0, :cond_24

    .line 256
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$4;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {v0, v2}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$702(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;I)I

    .line 257
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$4;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->refreshState()V

    .line 259
    :cond_24
    iget v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$4;->val$state:I

    if-ne v0, v2, :cond_36

    .line 260
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$4;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {v0, v2}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$702(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;I)I

    .line 261
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$4;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->refreshState()V

    .line 263
    :cond_36
    iget v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$4;->val$state:I

    const/4 v3, 0x5

    if-eq v0, v3, :cond_41

    const/4 v3, 0x4

    if-eq v0, v3, :cond_41

    const/4 v3, 0x6

    if-ne v0, v3, :cond_56

    .line 264
    :cond_41
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$4;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {v0, v2}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$802(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;Z)Z

    .line 265
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$4;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$702(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;I)I

    .line 266
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$4;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->refreshState()V

    .line 268
    :cond_56
    iget v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$4;->val$state:I

    if-ne v0, v1, :cond_88

    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$4;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$100(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Lcom/chipsea/btcontrol/helper/BLEController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/helper/BLEController;->isBluetoothEnable()Z

    move-result v0

    if-eqz v0, :cond_88

    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$4;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$100(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Lcom/chipsea/btcontrol/helper/BLEController;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$4;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iget-object v1, v1, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/BLEController;->isLocationEnable(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_88

    .line 269
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$4;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {v0, v2}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$702(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;I)I

    .line 270
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$4;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->refreshState()V

    :cond_88
    return-void
.end method
