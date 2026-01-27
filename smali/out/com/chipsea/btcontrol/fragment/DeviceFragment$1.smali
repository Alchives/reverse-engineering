.class Lcom/chipsea/btcontrol/fragment/DeviceFragment$1;
.super Ljava/lang/Object;
.source "DeviceFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/fragment/DeviceFragment;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/fragment/DeviceFragment;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/fragment/DeviceFragment;)V
    .registers 2

    .line 41
    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/DeviceFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 45
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/DeviceFragment;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/chipsea/code/business/ScaleParser;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/business/ScaleParser;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/chipsea/code/business/ScaleParser;->setBluetoothState(I)V

    .line 46
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/DeviceFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->access$000(Lcom/chipsea/btcontrol/fragment/DeviceFragment;)Lcom/chipsea/code/engine/CsBtEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/engine/CsBtEngine;->stopSearch()V

    .line 47
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/DeviceFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->access$000(Lcom/chipsea/btcontrol/fragment/DeviceFragment;)Lcom/chipsea/code/engine/CsBtEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/engine/CsBtEngine;->stopAutoConnect()V

    .line 48
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/DeviceFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->access$000(Lcom/chipsea/btcontrol/fragment/DeviceFragment;)Lcom/chipsea/code/engine/CsBtEngine;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/chipsea/code/engine/CsBtEngine;->closeGATT(Z)V

    .line 49
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/DeviceFragment;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/chipsea/code/business/ScaleParser;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/business/ScaleParser;

    move-result-object p1

    new-instance v0, Lcom/chipsea/mode/ScaleInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/ScaleInfo;-><init>()V

    invoke-virtual {p1, v0}, Lcom/chipsea/code/business/ScaleParser;->setScale(Lcom/chipsea/mode/ScaleInfo;)V

    .line 50
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/DeviceFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->access$100(Lcom/chipsea/btcontrol/fragment/DeviceFragment;)Lcom/chipsea/view/dialog/TipDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/view/dialog/TipDialog;->dismiss()V

    .line 51
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/DeviceFragment;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->instance:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    return-void
.end method
