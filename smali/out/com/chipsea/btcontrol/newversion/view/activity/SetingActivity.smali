.class public Lcom/chipsea/btcontrol/newversion/view/activity/SetingActivity;
.super Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;
.source "SetingActivity.java"


# instance fields
.field private mDataEngine:Lcom/chipsea/code/engine/DataEngine;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;-><init>()V

    return-void
.end method

.method private initValue()V
    .registers 4

    .line 32
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/SetingActivity;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    .line 33
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/SetingActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 34
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/SetingActivity;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v1}, Lcom/chipsea/code/engine/DataEngine;->isBluetoothBounded()Z

    move-result v1

    if-eqz v1, :cond_21

    .line 35
    sget v1, Lcom/leaone/btcontrol/main/R$id;->device_fl:I

    new-instance v2, Lcom/chipsea/btcontrol/fragment/DeviceFragment;

    invoke-direct {v2}, Lcom/chipsea/btcontrol/fragment/DeviceFragment;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    goto :goto_2b

    .line 37
    :cond_21
    sget v1, Lcom/leaone/btcontrol/main/R$id;->device_fl:I

    new-instance v2, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;

    invoke-direct {v2}, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 38
    :goto_2b
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 25
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;->onCreate(Landroid/os/Bundle;)V

    .line 26
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_device_setting:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/activity/SetingActivity;->setContentView(I)V

    .line 28
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/SetingActivity;->initValue()V

    return-void
.end method
