.class Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;
.super Ljava/lang/Object;
.source "BluetoothUpScaleActivity.java"

# interfaces
.implements Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;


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

    .line 173
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$300(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;Lcom/chipsea/mode/RoleDataInfo;Ljava/util/ArrayList;)V
    .registers 3

    .line 173
    invoke-direct {p0, p1, p2}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->onMachWeightEntity(Lcom/chipsea/mode/RoleDataInfo;Ljava/util/ArrayList;)V

    return-void
.end method

.method private onMachWeightEntity(Lcom/chipsea/mode/RoleDataInfo;Ljava/util/ArrayList;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chipsea/mode/RoleDataInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    if-nez p2, :cond_3

    return-void

    .line 197
    :cond_3
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {v0, p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$402(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;Lcom/chipsea/mode/RoleDataInfo;)Lcom/chipsea/mode/RoleDataInfo;

    .line 198
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {p1, p2}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$500(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;Ljava/util/ArrayList;)Ljava/util/List;

    move-result-object v3

    .line 199
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_15

    goto :goto_4a

    .line 201
    :cond_15
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$002(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;)Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;

    .line 202
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    new-instance p2, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;

    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {v1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$400(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v2

    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$600(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Lcom/chipsea/code/business/DelayTimer;

    move-result-object v4

    const/4 v5, 0x0

    move-object v0, p2

    invoke-direct/range {v0 .. v5}, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;-><init>(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Ljava/util/List;Lcom/chipsea/code/business/DelayTimer;Z)V

    invoke-static {p1, p2}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$002(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;)Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;

    .line 203
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$000(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;

    move-result-object p1

    new-instance p2, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$2;

    invoke-direct {p2, p0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$2;-><init>(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;)V

    invoke-virtual {p1, p2}, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->setOnGridItemClicklisenter(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 210
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$000(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->showDialog()V

    :goto_4a
    return-void
.end method


# virtual methods
.method public onBound(Lcom/chipsea/mode/ScaleInfo;Ljava/lang/String;I)V
    .registers 4

    return-void
.end method

.method public onDataChange(ZLcom/chipsea/mode/RoleDataInfo;)V
    .registers 5

    .line 221
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    if-nez p1, :cond_11

    .line 223
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$202(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;Z)Z

    .line 225
    :cond_11
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    new-instance v1, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$3;

    invoke-direct {v1, p0, p2, p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$3;-><init>(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;Lcom/chipsea/mode/RoleDataInfo;Z)V

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onMachRole(Lcom/chipsea/mode/RoleDataInfo;Ljava/util/ArrayList;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chipsea/mode/RoleDataInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 182
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$200(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Z

    move-result v0

    if-nez v0, :cond_18

    .line 183
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$202(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;Z)Z

    .line 186
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    new-instance v1, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$1;-><init>(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;Lcom/chipsea/mode/RoleDataInfo;Ljava/util/ArrayList;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_18
    return-void
.end method

.method public onStateChange(ILjava/lang/String;I)V
    .registers 4

    .line 248
    iget-object p2, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    new-instance p3, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$4;

    invoke-direct {p3, p0, p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2$4;-><init>(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;I)V

    invoke-virtual {p2, p3}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public syncHistoryEnd(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;)V"
        }
    .end annotation

    return-void
.end method
