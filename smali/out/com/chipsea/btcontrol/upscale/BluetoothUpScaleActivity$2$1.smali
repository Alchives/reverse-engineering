.class Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$1;
.super Ljava/lang/Object;
.source "BluetoothUpScaleActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->onMachRole(Lcom/chipsea/mode/RoleDataInfo;Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

.field final synthetic val$matchedRoleLists:Ljava/util/ArrayList;

.field final synthetic val$roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;Lcom/chipsea/mode/RoleDataInfo;Ljava/util/ArrayList;)V
    .registers 4

    .line 186
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$1;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iput-object p2, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$1;->val$roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    iput-object p3, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$1;->val$matchedRoleLists:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 189
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$1;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$1;->val$roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    iget-object v2, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$1;->val$matchedRoleLists:Ljava/util/ArrayList;

    invoke-static {v0, v1, v2}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->access$300(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;Lcom/chipsea/mode/RoleDataInfo;Ljava/util/ArrayList;)V

    return-void
.end method
