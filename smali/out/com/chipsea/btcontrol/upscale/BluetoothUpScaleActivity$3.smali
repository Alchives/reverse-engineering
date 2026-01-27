.class Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$3;
.super Ljava/lang/Object;
.source "BluetoothUpScaleActivity.java"

# interfaces
.implements Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$OnDataMatchCallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->onWeight(Lcom/chipsea/mode/RoleDataInfo;)V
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

    .line 300
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$3;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public matched(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)V
    .registers 4

    .line 304
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$3;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {v0, p1, p2}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$1000(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)V

    return-void
.end method

.method public unMatch(Lcom/chipsea/mode/RoleDataInfo;Ljava/util/ArrayList;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chipsea/mode/RoleDataInfo;",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;)V"
        }
    .end annotation

    .line 310
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$3;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-virtual {v0, p2, p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->showMatchDailog(Ljava/util/ArrayList;Lcom/chipsea/mode/RoleDataInfo;)V

    return-void
.end method
