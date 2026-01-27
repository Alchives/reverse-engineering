.class Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$3;
.super Ljava/lang/Object;
.source "BluetoothUpScaleActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->onDataChange(ZLcom/chipsea/mode/RoleDataInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

.field final synthetic val$data:Lcom/chipsea/mode/RoleDataInfo;

.field final synthetic val$isLock:Z


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;Lcom/chipsea/mode/RoleDataInfo;Z)V
    .registers 4

    .line 225
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$3;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iput-object p2, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$3;->val$data:Lcom/chipsea/mode/RoleDataInfo;

    iput-boolean p3, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$3;->val$isLock:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 228
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$3;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$702(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;I)I

    .line 229
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$3;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$802(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;Z)Z

    .line 230
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$3;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->refreshState()V

    .line 231
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$3;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$3;->val$data:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->setState2Value(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 232
    iget-boolean v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$3;->val$isLock:Z

    if-eqz v0, :cond_3c

    .line 233
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$3;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$3;->val$data:Lcom/chipsea/mode/RoleDataInfo;

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$402(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;Lcom/chipsea/mode/RoleDataInfo;)Lcom/chipsea/mode/RoleDataInfo;

    .line 234
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$3;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$3;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iget-object v1, v1, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {v1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$400(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$900(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;Lcom/chipsea/mode/RoleDataInfo;)V

    :cond_3c
    return-void
.end method
