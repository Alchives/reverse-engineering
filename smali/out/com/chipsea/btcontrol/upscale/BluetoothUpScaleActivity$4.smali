.class Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$4;
.super Ljava/lang/Object;
.source "BluetoothUpScaleActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->showMatchDailog(Ljava/util/ArrayList;Lcom/chipsea/mode/RoleDataInfo;)V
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

    .line 328
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$4;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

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

    .line 331
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$4;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$000(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->getRole(I)Lcom/chipsea/mode/RoleInfo;

    move-result-object p1

    if-nez p1, :cond_12

    .line 333
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$4;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->statrtAddRoleActivity()V

    goto :goto_24

    .line 335
    :cond_12
    iget-object p2, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$4;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {p2}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$400(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p3

    invoke-static {p2, p3, p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$1000(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)V

    .line 336
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$4;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$100(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Lcom/chipsea/btcontrol/helper/BLEController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/helper/BLEController;->reSendAllRoleInfoV11()V

    .line 338
    :goto_24
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$4;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$000(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->dismiss()V

    return-void
.end method
