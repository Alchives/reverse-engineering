.class public Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;
.super Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;
.source "UpScaleFirstActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "UpScaleFirstActivity"

.field public static final UP_SCALE:Ljava/lang/String; = "upScale"


# instance fields
.field addFacility:Landroid/widget/TextView;

.field private connectLl:Landroid/widget/LinearLayout;

.field private mRoleGridDialog:Lcom/chipsea/view/dialog/RoleGridDialog;

.field private mScaleProperty:B

.field private mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

.field private mValue:Ljava/lang/String;

.field private mWeight:F

.field private mWeightAddDialog:Lcom/chipsea/view/dialog/WeightAddDialog;

.field private newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

.field roleSelectlisenter:Lcom/chipsea/code/listener/OnGridItemClicklisenter;

.field upDateApi:Lcom/chipsea/code/listener/ApiImplListener;

.field private upLoadData:Lcom/chipsea/btcontrol/helper/HttpsBusiness;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 42
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;-><init>()V

    .line 149
    new-instance v0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$3;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$3;-><init>(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->roleSelectlisenter:Lcom/chipsea/code/listener/OnGridItemClicklisenter;

    .line 186
    new-instance v0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$4;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$4;-><init>(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->upDateApi:Lcom/chipsea/code/listener/ApiImplListener;

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;)Lcom/chipsea/view/dialog/STWeightSelectDialog;
    .registers 1

    .line 42
    iget-object p0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

    return-object p0
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;)F
    .registers 1

    .line 42
    iget p0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->mWeight:F

    return p0
.end method

.method static synthetic access$102(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;F)F
    .registers 2

    .line 42
    iput p1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->mWeight:F

    return p1
.end method

.method static synthetic access$200(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;)Ljava/lang/String;
    .registers 1

    .line 42
    iget-object p0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->mValue:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$202(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 42
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->mValue:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$300(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;)B
    .registers 1

    .line 42
    iget-byte p0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->mScaleProperty:B

    return p0
.end method

.method static synthetic access$302(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;B)B
    .registers 2

    .line 42
    iput-byte p1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->mScaleProperty:B

    return p1
.end method

.method static synthetic access$400(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;)V
    .registers 1

    .line 42
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->showRoleDialog()V

    return-void
.end method

.method static synthetic access$500(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;)Lcom/chipsea/view/dialog/WeightAddDialog;
    .registers 1

    .line 42
    iget-object p0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->mWeightAddDialog:Lcom/chipsea/view/dialog/WeightAddDialog;

    return-object p0
.end method

.method static synthetic access$600(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 2

    .line 42
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->updateRoleData(Lcom/chipsea/mode/RoleDataInfo;)V

    return-void
.end method

.method private closeRoleDialog()V
    .registers 2

    .line 133
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->mRoleGridDialog:Lcom/chipsea/view/dialog/RoleGridDialog;

    if-eqz v0, :cond_7

    .line 134
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/RoleGridDialog;->dismiss()V

    :cond_7
    const/4 v0, 0x0

    .line 136
    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->mRoleGridDialog:Lcom/chipsea/view/dialog/RoleGridDialog;

    return-void
.end method

.method private closeSTWeightAddDialog()V
    .registers 2

    .line 123
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->mWeightAddDialog:Lcom/chipsea/view/dialog/WeightAddDialog;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/WeightAddDialog;->dismiss()V

    :cond_7
    const/4 v0, 0x0

    .line 124
    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->mWeightAddDialog:Lcom/chipsea/view/dialog/WeightAddDialog;

    return-void
.end method

.method private closeWeightAddDialog()V
    .registers 2

    .line 128
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->dismiss()V

    :cond_7
    const/4 v0, 0x0

    .line 129
    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

    return-void
.end method

.method private initViews()V
    .registers 2

    .line 67
    sget v0, Lcom/leaone/btcontrol/main/R$id;->addFacility:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->addFacility:Landroid/widget/TextView;

    .line 68
    sget v0, Lcom/leaone/btcontrol/main/R$id;->connect_ll:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->connectLl:Landroid/widget/LinearLayout;

    .line 69
    new-instance v0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->upLoadData:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    .line 70
    new-instance v0, Lcom/chipsea/code/business/NewGoogleFit;

    invoke-direct {v0, p0}, Lcom/chipsea/code/business/NewGoogleFit;-><init>(Landroidx/fragment/app/FragmentActivity;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    return-void
.end method

.method private showRoleDialog()V
    .registers 5

    .line 140
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->closeRoleDialog()V

    .line 141
    new-instance v0, Lcom/chipsea/view/dialog/RoleGridDialog;

    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/code/engine/DataEngine;->findRoleALL()Ljava/util/ArrayList;

    move-result-object v1

    invoke-static {p0}, Lcom/chipsea/code/util/ScreenUtils;->getScreenWidth(Landroid/content/Context;)I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3f666666    # 0.9f

    mul-float v2, v2, v3

    float-to-int v2, v2

    const/4 v3, -0x2

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/chipsea/view/dialog/RoleGridDialog;-><init>(Landroid/content/Context;Ljava/util/ArrayList;II)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->mRoleGridDialog:Lcom/chipsea/view/dialog/RoleGridDialog;

    .line 142
    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->roleSelectlisenter:Lcom/chipsea/code/listener/OnGridItemClicklisenter;

    invoke-virtual {v0, v1}, Lcom/chipsea/view/dialog/RoleGridDialog;->setOnGridItemClicklisenter(Lcom/chipsea/code/listener/OnGridItemClicklisenter;)V

    .line 143
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->mRoleGridDialog:Lcom/chipsea/view/dialog/RoleGridDialog;

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/RoleGridDialog;->showDialog()V

    return-void
.end method

.method private showWeightAddDialog()V
    .registers 5

    .line 90
    invoke-static {p0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getIntWeightUnit()I

    move-result v0

    const/16 v1, 0x57b

    if-ne v0, v1, :cond_35

    .line 92
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->closeSTWeightAddDialog()V

    .line 93
    new-instance v0, Lcom/chipsea/view/dialog/STWeightSelectDialog;

    sget v1, Lcom/chipsea/view/dialog/STWeightSelectDialog;->MODE_DYNAMIC_ADD_WEIGHT:I

    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/code/engine/DataEngine;->getCurRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v2

    const-string v3, ""

    invoke-direct {v0, p0, v3, v1, v2}, Lcom/chipsea/view/dialog/STWeightSelectDialog;-><init>(Landroid/content/Context;Ljava/lang/String;ILcom/chipsea/mode/RoleInfo;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

    .line 94
    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->connectLl:Landroid/widget/LinearLayout;

    const/16 v2, 0x50

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, v3}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->showAtLocation(Landroid/view/View;III)V

    .line 95
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

    new-instance v1, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$1;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$1;-><init>(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_58

    .line 107
    :cond_35
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->closeWeightAddDialog()V

    .line 108
    new-instance v0, Lcom/chipsea/view/dialog/WeightAddDialog;

    invoke-static {p0}, Lcom/chipsea/code/util/ScreenUtils;->getScreenWidth(Landroid/content/Context;)I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f666666    # 0.9f

    mul-float v1, v1, v2

    float-to-int v1, v1

    const/4 v2, -0x2

    invoke-direct {v0, p0, v1, v2}, Lcom/chipsea/view/dialog/WeightAddDialog;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->mWeightAddDialog:Lcom/chipsea/view/dialog/WeightAddDialog;

    .line 109
    new-instance v1, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$2;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$2;-><init>(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/view/dialog/WeightAddDialog;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 118
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->mWeightAddDialog:Lcom/chipsea/view/dialog/WeightAddDialog;

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/WeightAddDialog;->showDialog()V

    :goto_58
    return-void
.end method

.method private updateRoleData(Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 7

    .line 169
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getId()J

    move-result-wide v0

    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/code/engine/DataEngine;->getMainRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v2

    int-to-long v2, v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_33

    .line 170
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->isAccountLogined()Z

    move-result v0

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    invoke-virtual {v0}, Lcom/chipsea/code/business/NewGoogleFit;->isGoogleFitEnable()Z

    move-result v0

    if-eqz v0, :cond_33

    const-string v0, "UpScaleFirstActivity"

    const-string v1, "++UpScaleFirstActivity\u4e0a\u4f20\u5230\u670d\u52a1\u5668+"

    .line 171
    invoke-static {v0, v1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 172
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/business/NewGoogleFit;->buildFitnessBody(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 174
    :cond_33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 175
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "yyyy-MM-dd HH:mm:ss"

    const-string v3, "yyyy-MM-dd"

    invoke-static {v1, v2, v3}, Lcom/chipsea/code/util/TimeUtil;->dateFormatChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 176
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v1

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v2

    invoke-virtual {v1, v2, v0}, Lcom/chipsea/code/engine/DataEngine;->parseLocalRoleData(ILjava/util/ArrayList;)V

    .line 177
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 178
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 179
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->upLoadData:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->upDateApi:Lcom/chipsea/code/listener/ApiImplListener;

    invoke-virtual {p1, v1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    .line 180
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->upLoadData:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-virtual {p1, v0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->updateRoleData(Ljava/util/ArrayList;)V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    .line 213
    invoke-super {p0, p1, p2, p3}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 p3, 0x0

    const/4 v0, -0x1

    if-ne p2, v0, :cond_1a

    .line 215
    iget-object p2, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    iget p2, p2, Lcom/chipsea/code/business/NewGoogleFit;->GOOGLE_FIT_PERMISSIONS_REQUEST_CODE:I

    if-ne p1, p2, :cond_14

    .line 217
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/chipsea/code/business/NewGoogleFit;->setGoogleFitEnable(Z)V

    goto :goto_1f

    .line 220
    :cond_14
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    invoke-virtual {p1, p3}, Lcom/chipsea/code/business/NewGoogleFit;->setGoogleFitEnable(Z)V

    goto :goto_1f

    .line 224
    :cond_1a
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    invoke-virtual {p1, p3}, Lcom/chipsea/code/business/NewGoogleFit;->setGoogleFitEnable(Z)V

    :goto_1f
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 58
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->onCreate(Landroid/os/Bundle;)V

    .line 59
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_up_scale_firest:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->setContentSubView(I)V

    const/16 p1, 0x8

    .line 60
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->setHandBtoVisibity(I)V

    .line 61
    sget p1, Lcom/leaone/btcontrol/main/R$color;->activityBackground:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->setBaseLlBg(I)V

    .line 62
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->initViews()V

    .line 63
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->addFacility:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onHandClick(Landroid/view/View;)V
    .registers 2

    .line 84
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->onHandClick(Landroid/view/View;)V

    .line 86
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->showWeightAddDialog()V

    return-void
.end method

.method protected onOtherClick(Landroid/view/View;)V
    .registers 4

    .line 75
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->onOtherClick(Landroid/view/View;)V

    .line 76
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "upScale"

    const/4 v1, 0x1

    .line 77
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 78
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->startActivity(Landroid/content/Intent;)V

    .line 79
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->finish()V

    return-void
.end method
