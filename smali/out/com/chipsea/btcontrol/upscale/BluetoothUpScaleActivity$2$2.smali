.class Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$2;
.super Ljava/lang/Object;
.source "BluetoothUpScaleActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->onMachWeightEntity(Lcom/chipsea/mode/RoleDataInfo;Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;)V
    .registers 2

    .line 203
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$2;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 206
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$2;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iget-object p1, p1, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$100(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Lcom/chipsea/btcontrol/helper/BLEController;

    move-result-object p1

    iget-object p2, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$2;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iget-object p2, p2, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {p2}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$000(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;

    move-result-object p2

    invoke-virtual {p2, p3}, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->getRole(I)Lcom/chipsea/mode/RoleInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/chipsea/btcontrol/helper/BLEController;->reSelecteRole(I)V

    .line 207
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$2;->this$1:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    iget-object p1, p1, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$000(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->dismiss()V

    return-void
.end method
