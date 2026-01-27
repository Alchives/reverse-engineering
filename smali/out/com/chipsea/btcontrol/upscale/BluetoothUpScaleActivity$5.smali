.class Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$5;
.super Ljava/lang/Object;
.source "BluetoothUpScaleActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->addNewRoleData(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

.field final synthetic val$roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

.field final synthetic val$roleInfo:Lcom/chipsea/mode/RoleInfo;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 4

    .line 363
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$5;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    iput-object p2, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$5;->val$roleInfo:Lcom/chipsea/mode/RoleInfo;

    iput-object p3, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$5;->val$roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 366
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "ACTION_DATA_FINSH"

    .line 367
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 368
    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$5;->val$roleInfo:Lcom/chipsea/mode/RoleInfo;

    const-string v2, "CURE_INFO"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 369
    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$5;->val$roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    const-string v2, "CURE_DATA"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 370
    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$5;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {v1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 371
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$5;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->finish()V

    return-void
.end method
