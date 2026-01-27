.class Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$1;
.super Ljava/lang/Object;
.source "BluetoothUpScaleActivity.java"

# interfaces
.implements Landroid/os/Handler$Callback;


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

    .line 160
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .registers 3

    .line 163
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$000(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;

    move-result-object p1

    if-eqz p1, :cond_34

    .line 164
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$000(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->getRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object p1

    if-eqz p1, :cond_2b

    .line 165
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$100(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Lcom/chipsea/btcontrol/helper/BLEController;

    move-result-object p1

    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$000(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->getRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/chipsea/btcontrol/helper/BLEController;->reSelecteRole(I)V

    .line 167
    :cond_2b
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->access$000(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->dismiss()V

    :cond_34
    const/4 p1, 0x1

    return p1
.end method
