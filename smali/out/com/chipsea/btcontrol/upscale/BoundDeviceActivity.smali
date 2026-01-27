.class public Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;
.super Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;
.source "BoundDeviceActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;
    }
.end annotation


# static fields
.field public static final UP_SCALE:Ljava/lang/String; = "upScale"


# instance fields
.field private animationDrawable:Landroid/graphics/drawable/AnimationDrawable;

.field private api:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

.field private isStartSearch:Z

.field private mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

.field private mScaleInfo:Lcom/chipsea/mode/ScaleInfo;

.field private mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 40
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;-><init>()V

    const/4 v0, 0x1

    .line 44
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->isStartSearch:Z

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;)Z
    .registers 1

    .line 40
    iget-boolean p0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->isStartSearch:Z

    return p0
.end method

.method static synthetic access$002(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;Z)Z
    .registers 2

    .line 40
    iput-boolean p1, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->isStartSearch:Z

    return p1
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;)V
    .registers 1

    .line 40
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->showBoundView()V

    return-void
.end method

.method static synthetic access$200(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;)V
    .registers 1

    .line 40
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->stopAnimation()V

    return-void
.end method

.method static synthetic access$300(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;)Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;
    .registers 1

    .line 40
    iget-object p0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    return-object p0
.end method

.method static synthetic access$400(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;)Lcom/chipsea/mode/ScaleInfo;
    .registers 1

    .line 40
    iget-object p0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mScaleInfo:Lcom/chipsea/mode/ScaleInfo;

    return-object p0
.end method

.method private bound()V
    .registers 3

    .line 227
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mScaleInfo:Lcom/chipsea/mode/ScaleInfo;

    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/code/engine/DataEngine;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/ScaleInfo;->setAccount_id(I)V

    .line 228
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mScaleInfo:Lcom/chipsea/mode/ScaleInfo;

    const-string v1, "yyyy-MM-dd HH:mm:ss"

    invoke-static {v1}, Lcom/chipsea/code/util/TimeUtil;->getCurrentTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/ScaleInfo;->setLast_time(Ljava/lang/String;)V

    .line 229
    invoke-static {p0}, Lcom/chipsea/code/business/ScaleParser;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/business/ScaleParser;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mScaleInfo:Lcom/chipsea/mode/ScaleInfo;

    invoke-virtual {v0, v1}, Lcom/chipsea/code/business/ScaleParser;->setScale(Lcom/chipsea/mode/ScaleInfo;)V

    .line 231
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->getProduct()V

    .line 233
    invoke-static {p0}, Lcom/chipsea/code/business/ScaleParser;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/business/ScaleParser;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/chipsea/code/business/ScaleParser;->setBluetoothState(I)V

    .line 235
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->toActivity()V

    return-void
.end method

.method private getProduct()V
    .registers 4

    .line 263
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mScaleInfo:Lcom/chipsea/mode/ScaleInfo;

    if-eqz v0, :cond_18

    .line 264
    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->api:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-virtual {v0}, Lcom/chipsea/mode/ScaleInfo;->getProduct_id()I

    move-result v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->getProductInfo(ILjava/lang/String;)V

    .line 265
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->api:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    new-instance v1, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$2;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$2;-><init>(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    :cond_18
    return-void
.end method

.method private initView()V
    .registers 3

    .line 62
    new-instance v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    .line 63
    sget v1, Lcom/leaone/btcontrol/main/R$id;->state1Layout:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->state1Layout:Landroid/widget/LinearLayout;

    .line 64
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->state2Layout:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->state2Layout:Landroid/widget/LinearLayout;

    .line 65
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->bluetooth_state:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->bluetooth_state:Landroid/widget/TextView;

    .line 66
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->bound_device_research:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->research:Landroid/widget/TextView;

    .line 67
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->bound_device_sure:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->sure:Landroid/widget/TextView;

    .line 68
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->bound_tip:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->tip:Landroid/widget/TextView;

    .line 69
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->bound_value:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->value:Landroid/widget/TextView;

    .line 70
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->bound_unit:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->unit:Landroid/widget/TextView;

    .line 71
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->bound_animation:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->animtor:Landroid/widget/ImageView;

    .line 72
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->animtor:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/main/R$drawable;->ble_bound_animation:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 73
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->research:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 74
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->sure:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 76
    invoke-static {p0}, Lcom/chipsea/btcontrol/helper/BLEController;->create(Landroid/content/Context;)Lcom/chipsea/btcontrol/helper/BLEController;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    const/4 v1, 0x1

    .line 77
    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/BLEController;->setBound(Z)V

    .line 78
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/BLEController;->setOnBLEChangeListener(Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;)V

    return-void
.end method

.method private reSearch()V
    .registers 3

    .line 243
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->state1Layout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 244
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->state2Layout:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 245
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->startAnimation()V

    .line 246
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/helper/BLEController;->reBound()V

    const/4 v0, 0x1

    .line 247
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->isStartSearch:Z

    return-void
.end method

.method private showBoundView()V
    .registers 3

    .line 206
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->state1Layout:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 207
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->state2Layout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method private startAnimation()V
    .registers 2

    .line 135
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->state1Layout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_19

    .line 136
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->animtor:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->animationDrawable:Landroid/graphics/drawable/AnimationDrawable;

    .line 137
    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    :cond_19
    return-void
.end method

.method private stopAnimation()V
    .registers 2

    .line 141
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->animationDrawable:Landroid/graphics/drawable/AnimationDrawable;

    if-eqz v0, :cond_a

    .line 142
    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    const/4 v0, 0x0

    .line 143
    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->animationDrawable:Landroid/graphics/drawable/AnimationDrawable;

    :cond_a
    return-void
.end method

.method private toActivity()V
    .registers 4

    .line 251
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "bluetoothUpScale"

    const/4 v2, 0x1

    .line 252
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 253
    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->startActivity(Landroid/content/Intent;)V

    .line 254
    invoke-static {}, Lcom/chipsea/code/util/ActivityUtil;->getInstance()Lcom/chipsea/code/util/ActivityUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/util/ActivityUtil;->finishAllActivity()V

    .line 255
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->finish()V

    return-void
.end method


# virtual methods
.method public onBound(Lcom/chipsea/mode/ScaleInfo;Ljava/lang/String;I)V
    .registers 4

    .line 174
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mScaleInfo:Lcom/chipsea/mode/ScaleInfo;

    if-eqz p1, :cond_c

    .line 176
    new-instance p1, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;

    invoke-direct {p1, p0, p2, p3}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;-><init>(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;Ljava/lang/String;I)V

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_c
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 110
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->onClick(Landroid/view/View;)V

    .line 111
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->research:Landroid/widget/TextView;

    if-ne p1, v0, :cond_d

    .line 112
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->reSearch()V

    goto :goto_16

    .line 113
    :cond_d
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->sure:Landroid/widget/TextView;

    if-ne p1, v0, :cond_16

    .line 114
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->bound()V

    :cond_16
    :goto_16
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 51
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->onCreate(Landroid/os/Bundle;)V

    .line 52
    invoke-static {}, Lcom/chipsea/code/util/ActivityUtil;->getInstance()Lcom/chipsea/code/util/ActivityUtil;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/chipsea/code/util/ActivityUtil;->addActivity(Landroid/app/Activity;)V

    .line 53
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->item_bound_device:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->setContentSubView(I)V

    .line 54
    sget p1, Lcom/leaone/btcontrol/main/R$string;->tutorialUnbound:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->setHandBtoStr(Ljava/lang/String;)V

    .line 55
    sget p1, Lcom/leaone/btcontrol/main/R$color;->activityBackground:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->setBaseLlBg(I)V

    .line 56
    sget p1, Lcom/leaone/btcontrol/main/R$color;->white:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->setHandBtoColor(I)V

    const/16 p1, 0x8

    .line 57
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->setCloseVisibity(I)V

    .line 58
    new-instance p1, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-direct {p1, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->api:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    .line 59
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->initView()V

    return-void
.end method

.method public onDataChange(ZLcom/chipsea/mode/RoleDataInfo;)V
    .registers 3

    return-void
.end method

.method protected onDestroy()V
    .registers 2

    .line 286
    invoke-super {p0}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->onDestroy()V

    .line 287
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/BLEController;->unregisterReceiver(Landroid/content/Context;)V

    .line 288
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->animtor:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 290
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 292
    :cond_15
    invoke-static {}, Ljava/lang/System;->gc()V

    return-void
.end method

.method protected onHandClick(Landroid/view/View;)V
    .registers 2

    .line 84
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->onHandClick(Landroid/view/View;)V

    .line 85
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->onFinish(Landroid/view/View;)V

    return-void
.end method

.method public onMachRole(Lcom/chipsea/mode/RoleDataInfo;Ljava/util/ArrayList;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chipsea/mode/RoleDataInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method protected onPause()V
    .registers 2

    .line 101
    invoke-super {p0}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->onPause()V

    const/4 v0, 0x1

    .line 102
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->isStartSearch:Z

    .line 103
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/BLEController;->unregisterReceiver(Landroid/content/Context;)V

    .line 104
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/helper/BLEController;->stopSeach()V

    .line 105
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/helper/BLEController;->reBound()V

    .line 106
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->stopAnimation()V

    return-void
.end method

.method protected onResume()V
    .registers 2

    .line 91
    invoke-super {p0}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->onResume()V

    .line 92
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/BLEController;->registerReceiver(Landroid/content/Context;)V

    .line 93
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->setBlueToothState()V

    .line 94
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/helper/BLEController;->startSearch()V

    .line 95
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->startAnimation()V

    return-void
.end method

.method public onStateChange(ILjava/lang/String;I)V
    .registers 4

    if-nez p1, :cond_9

    const/4 p1, 0x0

    .line 160
    iput-boolean p1, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->isStartSearch:Z

    .line 161
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->setBlueToothState()V

    goto :goto_23

    :cond_9
    const/4 p2, 0x1

    if-ne p1, p2, :cond_1c

    .line 163
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/helper/BLEController;->reBound()V

    .line 164
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/helper/BLEController;->startSearch()V

    .line 165
    iput-boolean p2, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->isStartSearch:Z

    .line 166
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->setBlueToothState()V

    goto :goto_23

    :cond_1c
    const/16 p2, 0xa

    if-ne p1, p2, :cond_23

    .line 168
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->setBlueToothState()V

    :cond_23
    :goto_23
    return-void
.end method

.method public setBlueToothState()V
    .registers 4

    .line 120
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/helper/BLEController;->isBluetoothEnable()Z

    move-result v0

    .line 121
    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {v1, p0}, Lcom/chipsea/btcontrol/helper/BLEController;->isLocationEnable(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v0, :cond_20

    .line 123
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->bluetooth_state:Landroid/widget/TextView;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->bound_open_bluetooth:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 124
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->bluetooth_state:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_3c

    :cond_20
    if-nez v1, :cond_33

    .line 126
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->bluetooth_state:Landroid/widget/TextView;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->locationServiceNotOpen:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 127
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->bluetooth_state:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_3c

    .line 129
    :cond_33
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->mViewHolder:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->bluetooth_state:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_3c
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
