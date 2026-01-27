.class public Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;
.super Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;
.source "BluetoothUpScaleActivity.java"


# static fields
.field private static final ADD_ROLE_REQUEST:I = 0xc

.field private static final TAG:Ljava/lang/String; = "BluetoothUpScaleActivity"

.field private static final TIME_END:I = 0x1

.field private static final TIME_FIVE_TYPE:I = 0x2


# instance fields
.field bluetoothState:Landroid/widget/TextView;

.field private checker:Lcom/chipsea/code/business/DelayTimer;

.field private currState:I

.field jiantou:Landroid/widget/ImageView;

.field jiantouScale:Landroid/widget/ImageView;

.field private mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

.field private mScaleInfo:Lcom/chipsea/mode/ScaleInfo;

.field private mV14MatchingUser:Z

.field private matchRoleDialog:Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;

.field private onBlEChangeListener:Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;

.field speakUpScaleTage:Z

.field state1Layout:Landroid/widget/LinearLayout;

.field state2Layout:Landroid/widget/FrameLayout;

.field state2Tip:Landroid/widget/TextView;

.field state2Unit:Landroid/widget/TextView;

.field state2Value:Landroid/widget/TextView;

.field state3AgainBto:Landroid/widget/TextView;

.field state3Layout:Landroid/widget/LinearLayout;

.field stateAnim:Lcom/chipsea/btcontrol/upscale/widget/WaveView;

.field private stopSchedule:Z

.field timeHandler:Landroid/os/Handler;

.field user_logo_clv:Lcom/chipsea/view/CircleImageView;

.field user_name:Landroid/widget/TextView;

.field private weightEntity:Lcom/chipsea/mode/RoleDataInfo;


# direct methods
.method public constructor <init>()V
    .registers 6

    .line 53
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;-><init>()V

    const/4 v0, 0x1

    .line 70
    iput v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->currState:I

    const/4 v1, 0x0

    .line 74
    iput-boolean v1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->mV14MatchingUser:Z

    .line 160
    new-instance v2, Lcom/chipsea/code/business/DelayTimer;

    new-instance v3, Landroid/os/Handler;

    new-instance v4, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$1;

    invoke-direct {v4, p0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$1;-><init>(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)V

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    invoke-direct {v2, v3}, Lcom/chipsea/code/business/DelayTimer;-><init>(Landroid/os/Handler;)V

    iput-object v2, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->checker:Lcom/chipsea/code/business/DelayTimer;

    .line 173
    new-instance v2, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;

    invoke-direct {v2, p0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$2;-><init>(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)V

    iput-object v2, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->onBlEChangeListener:Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;

    .line 427
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->speakUpScaleTage:Z

    .line 451
    iput-boolean v1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->stopSchedule:Z

    .line 477
    new-instance v0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$7;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$7;-><init>(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->timeHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;
    .registers 1

    .line 53
    iget-object p0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->matchRoleDialog:Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;

    return-object p0
.end method

.method static synthetic access$002(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;)Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;
    .registers 2

    .line 53
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->matchRoleDialog:Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;

    return-object p1
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Lcom/chipsea/btcontrol/helper/BLEController;
    .registers 1

    .line 53
    iget-object p0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)V
    .registers 3

    .line 53
    invoke-direct {p0, p1, p2}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->addNewRoleData(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)V
    .registers 1

    .line 53
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->pauseBlutooth()V

    return-void
.end method

.method static synthetic access$200(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Z
    .registers 1

    .line 53
    iget-boolean p0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->mV14MatchingUser:Z

    return p0
.end method

.method static synthetic access$202(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;Z)Z
    .registers 2

    .line 53
    iput-boolean p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->mV14MatchingUser:Z

    return p1
.end method

.method static synthetic access$400(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Lcom/chipsea/mode/RoleDataInfo;
    .registers 1

    .line 53
    iget-object p0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->weightEntity:Lcom/chipsea/mode/RoleDataInfo;

    return-object p0
.end method

.method static synthetic access$402(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;Lcom/chipsea/mode/RoleDataInfo;)Lcom/chipsea/mode/RoleDataInfo;
    .registers 2

    .line 53
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->weightEntity:Lcom/chipsea/mode/RoleDataInfo;

    return-object p1
.end method

.method static synthetic access$500(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;Ljava/util/ArrayList;)Ljava/util/List;
    .registers 2

    .line 53
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->findRolesbyID(Ljava/util/ArrayList;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Lcom/chipsea/code/business/DelayTimer;
    .registers 1

    .line 53
    iget-object p0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->checker:Lcom/chipsea/code/business/DelayTimer;

    return-object p0
.end method

.method static synthetic access$700(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)I
    .registers 1

    .line 53
    iget p0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->currState:I

    return p0
.end method

.method static synthetic access$702(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;I)I
    .registers 2

    .line 53
    iput p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->currState:I

    return p1
.end method

.method static synthetic access$800(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)Z
    .registers 1

    .line 53
    iget-boolean p0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->stopSchedule:Z

    return p0
.end method

.method static synthetic access$802(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;Z)Z
    .registers 2

    .line 53
    iput-boolean p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->stopSchedule:Z

    return p1
.end method

.method static synthetic access$900(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 2

    .line 53
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->onWeight(Lcom/chipsea/mode/RoleDataInfo;)V

    return-void
.end method

.method private addNewRoleData(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)V
    .registers 5

    .line 357
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/chipsea/code/engine/DataEngine;->setRole(Lcom/chipsea/mode/RoleInfo;)V

    .line 358
    invoke-static {p0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/chipsea/code/util/StandardUtil;->fillFatWithImpedance(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)V

    .line 359
    invoke-static {p0}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->createRoleData(Lcom/chipsea/mode/RoleDataInfo;)J

    const/4 v0, 0x1

    .line 360
    sput-boolean v0, Lcom/chipsea/btcontrol/newversion/config/Config;->upScaleSuccess:Z

    .line 363
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$5;

    invoke-direct {v1, p0, p2, p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$5;-><init>(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)V

    const-wide/16 p1, 0x3e8

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private findRolesbyID(Ljava/util/ArrayList;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;"
        }
    .end annotation

    .line 148
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_3d

    .line 149
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3d

    .line 150
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_11
    :goto_11
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 151
    invoke-static {p0}, Lcom/chipsea/code/db/RoleDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDBUtil;

    move-result-object v2

    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v3

    invoke-virtual {v3}, Lcom/chipsea/code/engine/DataEngine;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v3

    int-to-long v3, v3

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-long v5, v1

    invoke-virtual {v2, v3, v4, v5, v6}, Lcom/chipsea/code/db/RoleDBUtil;->findRoleById(JJ)Lcom/chipsea/mode/RoleInfo;

    move-result-object v1

    if-eqz v1, :cond_11

    .line 153
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_3d
    return-object v0
.end method

.method private initBlutooth()V
    .registers 3

    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "====initBlutooth:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothUpScaleActivity"

    invoke-static {v1, v0}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/BLEController;->registerReceiver(Landroid/content/Context;)V

    .line 134
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/helper/BLEController;->connectBluetooth()V

    .line 135
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/BLEController;->setBound(Z)V

    .line 136
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/BLEController;->setReConnectable(Z)V

    .line 137
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/helper/BLEController;->initState()V

    return-void
.end method

.method private initViews()V
    .registers 2

    .line 102
    sget v0, Lcom/leaone/btcontrol/main/R$id;->bluetoothState:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->bluetoothState:Landroid/widget/TextView;

    .line 103
    sget v0, Lcom/leaone/btcontrol/main/R$id;->user_logo_clv:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/CircleImageView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->user_logo_clv:Lcom/chipsea/view/CircleImageView;

    .line 104
    sget v0, Lcom/leaone/btcontrol/main/R$id;->user_name:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->user_name:Landroid/widget/TextView;

    .line 105
    sget v0, Lcom/leaone/btcontrol/main/R$id;->jiantou:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->jiantou:Landroid/widget/ImageView;

    .line 106
    sget v0, Lcom/leaone/btcontrol/main/R$id;->jiantouScale:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->jiantouScale:Landroid/widget/ImageView;

    .line 107
    sget v0, Lcom/leaone/btcontrol/main/R$id;->state1Layout:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state1Layout:Landroid/widget/LinearLayout;

    .line 108
    sget v0, Lcom/leaone/btcontrol/main/R$id;->state2Value:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state2Value:Landroid/widget/TextView;

    .line 109
    sget v0, Lcom/leaone/btcontrol/main/R$id;->state2Unit:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state2Unit:Landroid/widget/TextView;

    .line 110
    sget v0, Lcom/leaone/btcontrol/main/R$id;->state2Tip:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state2Tip:Landroid/widget/TextView;

    .line 111
    sget v0, Lcom/leaone/btcontrol/main/R$id;->state2Layout:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state2Layout:Landroid/widget/FrameLayout;

    .line 112
    sget v0, Lcom/leaone/btcontrol/main/R$id;->stateAnim:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/btcontrol/upscale/widget/WaveView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->stateAnim:Lcom/chipsea/btcontrol/upscale/widget/WaveView;

    .line 113
    sget v0, Lcom/leaone/btcontrol/main/R$id;->state3AgainBto:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state3AgainBto:Landroid/widget/TextView;

    .line 114
    sget v0, Lcom/leaone/btcontrol/main/R$id;->state3Layout:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state3Layout:Landroid/widget/LinearLayout;

    return-void
.end method

.method private onWeight(Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 3

    .line 296
    invoke-static {p0}, Lcom/chipsea/code/business/ScaleParser;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/business/ScaleParser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/business/ScaleParser;->isOKOKV15()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 300
    new-instance v0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$3;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$3;-><init>(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)V

    invoke-static {p0, p1, v0}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData;->onDataMatch(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$OnDataMatchCallBack;)V

    goto :goto_1e

    .line 314
    :cond_13
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getCurRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    .line 315
    invoke-direct {p0, p1, v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->addNewRoleData(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)V

    :goto_1e
    return-void
.end method

.method private pauseBlutooth()V
    .registers 3

    .line 141
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/BLEController;->unregisterReceiver(Landroid/content/Context;)V

    .line 142
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/BLEController;->setBound(Z)V

    .line 143
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/BLEController;->setReConnectable(Z)V

    .line 144
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/helper/BLEController;->disconnectBluetooth()V

    return-void
.end method

.method private startAnimation()V
    .registers 6

    .line 419
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->stateAnim:Lcom/chipsea/btcontrol/upscale/widget/WaveView;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->start()V

    .line 420
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->jiantou:Landroid/widget/ImageView;

    const/4 v1, 0x3

    new-array v1, v1, [F

    const/4 v2, 0x0

    const/4 v3, 0x0

    aput v3, v1, v2

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-static {p0, v2}, Lcom/chipsea/code/util/ScreenUtils;->dip2px(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    const/4 v4, 0x1

    aput v2, v1, v4

    const/4 v2, 0x2

    aput v3, v1, v2

    const-string v2, "translationY"

    invoke-static {v0, v2, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    .line 421
    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    const/4 v1, -0x1

    .line 422
    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 423
    invoke-virtual {v0, v4}, Landroid/animation/ObjectAnimator;->setRepeatMode(I)V

    .line 424
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    const/4 v0, -0x1

    if-ne p2, v0, :cond_1b

    const/16 p2, 0xc

    if-ne p1, p2, :cond_1b

    if-eqz p3, :cond_1b

    .line 501
    sget-object p1, Lcom/chipsea/mode/RoleInfo;->ROLE_KEY:Ljava/lang/String;

    invoke-virtual {p3, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/RoleInfo;

    .line 502
    iget-object p2, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->weightEntity:Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {p0, p2, p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->addNewRoleData(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)V

    .line 503
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/helper/BLEController;->reSendAllRoleInfoV11()V

    :cond_1b
    return-void
.end method

.method public onBackPressed()V
    .registers 3

    .line 510
    iget v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->currState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    .line 511
    invoke-super {p0}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->onBackPressed()V

    :cond_8
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    .line 81
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->onCreate(Landroid/os/Bundle;)V

    .line 82
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_bluetooth_up_scale:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->setContentSubView(I)V

    const/16 p1, 0x8

    .line 83
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->setHandBtoVisibity(I)V

    .line 84
    sget v0, Lcom/leaone/btcontrol/main/R$color;->activityBackground:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->setBaseLlBg(I)V

    .line 85
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->initViews()V

    .line 86
    invoke-static {p0}, Lcom/chipsea/btcontrol/helper/BLEController;->create(Landroid/content/Context;)Lcom/chipsea/btcontrol/helper/BLEController;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    .line 87
    invoke-static {p0}, Lcom/chipsea/code/business/ScaleParser;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/business/ScaleParser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->mScaleInfo:Lcom/chipsea/mode/ScaleInfo;

    .line 88
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->user_logo_clv:Lcom/chipsea/view/CircleImageView;

    invoke-static {p0}, Lcom/chipsea/code/business/ScaleParser;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/business/ScaleParser;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/code/business/ScaleParser;->isOKOKV15()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_35

    const/16 v1, 0x8

    goto :goto_36

    :cond_35
    const/4 v1, 0x0

    :goto_36
    invoke-virtual {v0, v1}, Lcom/chipsea/view/CircleImageView;->setVisibility(I)V

    .line 89
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->user_name:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/chipsea/code/business/ScaleParser;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/business/ScaleParser;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/code/business/ScaleParser;->isOKOKV15()Z

    move-result v1

    if-eqz v1, :cond_46

    goto :goto_47

    :cond_46
    const/4 p1, 0x0

    :goto_47
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 90
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->user_logo_clv:Lcom/chipsea/view/CircleImageView;

    invoke-virtual {p1}, Lcom/chipsea/view/CircleImageView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_65

    .line 91
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->user_logo_clv:Lcom/chipsea/view/CircleImageView;

    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getCurRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getIcon_image_path()Ljava/lang/String;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->default_head_image:I

    invoke-static {p1, v0, v1}, Lcom/chipsea/code/business/ImageBusiness;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 92
    :cond_65
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->user_name:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_7e

    .line 93
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->user_name:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getCurRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 94
    :cond_7e
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->startAnimation()V

    .line 95
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->refreshState()V

    .line 96
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->initBlutooth()V

    .line 97
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->onBlEChangeListener:Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;->syncHistoryEnd(Ljava/util/List;)V

    .line 98
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state3AgainBto:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .line 519
    invoke-super {p0}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->onDestroy()V

    .line 520
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "====onDestroy:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothUpScaleActivity"

    invoke-static {v1, v0}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 521
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->mV14MatchingUser:Z

    .line 522
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->pauseBlutooth()V

    .line 523
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/helper/BLEController;->awayScale()V

    return-void
.end method

.method protected onOtherClick(Landroid/view/View;)V
    .registers 3

    .line 379
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->onOtherClick(Landroid/view/View;)V

    .line 380
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state3AgainBto:Landroid/widget/TextView;

    if-ne p1, v0, :cond_13

    const/4 p1, 0x1

    .line 381
    iput p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->currState:I

    .line 382
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->refreshState()V

    .line 383
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->initBlutooth()V

    .line 384
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->startSchedule()V

    :cond_13
    return-void
.end method

.method protected onPause()V
    .registers 3

    .line 126
    invoke-super {p0}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->onPause()V

    .line 127
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/BLEController;->setOnBLEChangeListener(Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;)V

    return-void
.end method

.method protected onResume()V
    .registers 3

    .line 120
    invoke-super {p0}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->onResume()V

    .line 121
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->onBlEChangeListener:Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/BLEController;->setOnBLEChangeListener(Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;)V

    return-void
.end method

.method public refreshState()V
    .registers 5

    .line 430
    iget v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->currState:I

    const/4 v1, 0x0

    const/16 v2, 0x8

    const/4 v3, 0x1

    if-ne v0, v3, :cond_1b

    .line 431
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state1Layout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 432
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state2Layout:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 433
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state3Layout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 434
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->setBlueToothState()V

    goto :goto_53

    :cond_1b
    const/4 v3, 0x2

    if-ne v0, v3, :cond_41

    .line 436
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state2Layout:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 437
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state2Value:Landroid/widget/TextView;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->jiantou_scale:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 438
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state2Value:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 439
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state2Unit:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 440
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state1Layout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 441
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state3Layout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_53

    :cond_41
    const/4 v3, 0x3

    if-ne v0, v3, :cond_53

    .line 443
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state3Layout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 444
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state1Layout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 445
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state2Layout:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_53
    :goto_53
    return-void
.end method

.method public setBlueToothState()V
    .registers 6

    const/4 v0, 0x0

    .line 389
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->stopSchedule:Z

    .line 390
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->startSchedule()V

    .line 391
    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {v1}, Lcom/chipsea/btcontrol/helper/BLEController;->isBluetoothEnable()Z

    move-result v1

    .line 392
    iget-object v2, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {v2, p0}, Lcom/chipsea/btcontrol/helper/BLEController;->isLocationEnable(Landroid/content/Context;)Z

    move-result v2

    const/16 v3, 0x8

    const/4 v4, 0x1

    if-nez v1, :cond_26

    .line 394
    iput-boolean v4, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->stopSchedule:Z

    .line 395
    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->bluetoothState:Landroid/widget/TextView;

    sget v2, Lcom/leaone/btcontrol/main/R$string;->bound_open_bluetooth:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 396
    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->bluetoothState:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_40

    :cond_26
    if-nez v2, :cond_3b

    .line 398
    iput-boolean v4, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->stopSchedule:Z

    .line 399
    sget v1, Lcom/leaone/btcontrol/main/R$string;->locationServiceNotOpen:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 400
    iget-object v2, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->bluetoothState:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 401
    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->bluetoothState:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_40

    .line 403
    :cond_3b
    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->bluetoothState:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 405
    :goto_40
    iget-boolean v1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->speakUpScaleTage:Z

    if-eqz v1, :cond_4e

    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->bluetoothState:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getVisibility()I

    move-result v1

    if-ne v1, v3, :cond_4e

    .line 406
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->speakUpScaleTage:Z

    :cond_4e
    return-void
.end method

.method public setState2Value(Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 6

    .line 411
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state2Value:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v1

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v2

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result p1

    const-string v3, ""

    invoke-virtual {v1, v2, v3, p1}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 412
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state2Value:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 413
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state2Unit:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 414
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->state2Unit:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method public showMatchDailog(Ljava/util/ArrayList;Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ")V"
        }
    .end annotation

    .line 321
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->matchRoleDialog:Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;

    if-eqz v0, :cond_12

    .line 322
    invoke-virtual {v0}, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 323
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->matchRoleDialog:Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->dismiss()V

    :cond_f
    const/4 v0, 0x0

    .line 325
    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->matchRoleDialog:Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;

    .line 327
    :cond_12
    new-instance v0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p2, p1, v1}, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;-><init>(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Ljava/util/List;Z)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->matchRoleDialog:Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;

    .line 328
    new-instance p1, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$4;

    invoke-direct {p1, p0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$4;-><init>(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)V

    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->setOnGridItemClicklisenter(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 341
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->matchRoleDialog:Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->showDialog()V

    return-void
.end method

.method public startSchedule()V
    .registers 5

    .line 454
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    new-instance v1, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$6;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity$6;-><init>(Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    return-void
.end method

.method public statrtAddRoleActivity()V
    .registers 4

    .line 345
    invoke-static {p0}, Lcom/chipsea/code/db/RoleDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDBUtil;

    move-result-object v0

    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/code/engine/DataEngine;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/code/db/RoleDBUtil;->getRoleCount(J)I

    move-result v0

    const/16 v1, 0x8

    if-lt v0, v1, :cond_24

    .line 346
    sget v0, Lcom/leaone/btcontrol/main/R$string;->myselfNoAdd:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    return-void

    .line 351
    :cond_24
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v1, 0x1

    const-string v2, "isMatch"

    .line 352
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const/16 v1, 0xc

    .line 353
    invoke-virtual {p0, v0, v1}, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
