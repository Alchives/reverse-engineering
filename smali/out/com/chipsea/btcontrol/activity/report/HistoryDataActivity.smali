.class public Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;
.super Lcom/chipsea/btcontrol/activity/CommonActivity;
.source "HistoryDataActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field public static final TAG:Ljava/lang/String; = "HistoryDataActivity"


# instance fields
.field private addBt:Lcom/chipsea/view/text/CustomTextView;

.field private back:Landroid/widget/ImageView;

.field private count:I

.field private emailShare:Landroid/widget/LinearLayout;

.field private historyDataAdpter:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

.field private historyHttp:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

.field private isLoading:Z

.field private mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

.field private mWeightAddDialog:Lcom/chipsea/view/dialog/WeightAddDialog;

.field private newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

.field onLReclerLoad:Lcom/chipsea/view/complexlistview/LRecyclerView$OnLReclerLoad;

.field private recyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

.field private roleInfo:Lcom/chipsea/mode/RoleInfo;

.field private titleHead:Landroid/widget/FrameLayout;

.field upDateApi:Lcom/chipsea/code/listener/ApiImplListener;

.field private upLoadData:Lcom/chipsea/btcontrol/helper/HttpsBusiness;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 50
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;-><init>()V

    const/16 v0, 0x14

    .line 61
    iput v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->count:I

    const/4 v0, 0x0

    .line 126
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->isLoading:Z

    .line 171
    new-instance v0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$3;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$3;-><init>(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->onLReclerLoad:Lcom/chipsea/view/complexlistview/LRecyclerView$OnLReclerLoad;

    .line 343
    new-instance v0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$4;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$4;-><init>(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->upDateApi:Lcom/chipsea/code/listener/ApiImplListener;

    return-void
.end method

.method static synthetic access$002(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;Z)Z
    .registers 2

    .line 50
    iput-boolean p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->isLoading:Z

    return p1
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)Lcom/chipsea/view/complexlistview/LRecyclerView;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->recyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->historyDataAdpter:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    return-object p0
.end method

.method static synthetic access$300(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)Lcom/chipsea/mode/RoleInfo;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    return-object p0
.end method

.method static synthetic access$400(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)V
    .registers 1

    .line 50
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->dataSet()V

    return-void
.end method

.method static synthetic access$500(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)Lcom/chipsea/view/dialog/STWeightSelectDialog;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

    return-object p0
.end method

.method static synthetic access$600(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;FLjava/lang/String;B)V
    .registers 4

    .line 50
    invoke-direct {p0, p1, p2, p3}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->onAddWeight(FLjava/lang/String;B)V

    return-void
.end method

.method static synthetic access$700(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)Lcom/chipsea/view/dialog/WeightAddDialog;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->mWeightAddDialog:Lcom/chipsea/view/dialog/WeightAddDialog;

    return-object p0
.end method

.method private closeSTWeightAddDialog()V
    .registers 2

    .line 402
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->mWeightAddDialog:Lcom/chipsea/view/dialog/WeightAddDialog;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/WeightAddDialog;->dismiss()V

    :cond_7
    const/4 v0, 0x0

    .line 403
    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->mWeightAddDialog:Lcom/chipsea/view/dialog/WeightAddDialog;

    return-void
.end method

.method private closeWeightAddDialog()V
    .registers 2

    .line 397
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->dismiss()V

    :cond_7
    const/4 v0, 0x0

    .line 398
    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

    return-void
.end method

.method private dataSet()V
    .registers 6

    .line 113
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->historyDataAdpter:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->getData()Ljava/util/List;

    move-result-object v0

    .line 114
    invoke-static {}, Lcom/chipsea/code/util/TimeUtil;->getCurDateAndTime()Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_22

    .line 115
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_22

    .line 116
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    .line 118
    :cond_22
    invoke-static {p0}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v0

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v2

    int-to-long v2, v2

    iget v4, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->count:I

    invoke-virtual {v0, v2, v3, v1, v4}, Lcom/chipsea/code/db/RoleDataDBUtil;->findCountDataWithTime(JLjava/lang/String;I)Ljava/util/List;

    move-result-object v0

    .line 119
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_43

    invoke-static {p0}, Lcom/chipsea/code/util/NetWorkUtil;->isNetworkConnected(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_43

    .line 120
    invoke-direct {p0, v1}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->requestHttps(Ljava/lang/String;)V

    goto :goto_49

    .line 122
    :cond_43
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->historyDataAdpter:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->setData(Ljava/util/List;Z)V

    :goto_49
    return-void
.end method

.method private onAddWeight(FLjava/lang/String;B)V
    .registers 6

    .line 310
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getCurRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    .line 311
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v1

    invoke-virtual {v1, p1, p2, p3, v0}, Lcom/chipsea/code/engine/DataEngine;->onAddWeight(FLjava/lang/String;BLcom/chipsea/mode/RoleInfo;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p1

    .line 312
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->historyDataAdpter:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    invoke-virtual {p2, p1}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->updata(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 313
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p2

    invoke-virtual {p2}, Lcom/chipsea/code/engine/DataEngine;->isAccountLogined()Z

    move-result p2

    if-eqz p2, :cond_22

    .line 314
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->updateRoleData(Lcom/chipsea/mode/RoleDataInfo;)V

    :cond_22
    return-void
.end method

.method private requestHttps(Ljava/lang/String;)V
    .registers 10

    .line 134
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->isAccountLogined()Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 135
    :cond_b
    iget-boolean v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->isLoading:Z

    if-eqz v0, :cond_10

    return-void

    :cond_10
    const/4 v0, 0x1

    .line 138
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->isLoading:Z

    .line 139
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->historyHttp:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v2

    iget v3, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->count:I

    const-wide/16 v4, 0x0

    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->getTimestamp(Ljava/lang/String;)J

    move-result-wide v6

    invoke-virtual/range {v1 .. v7}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->getRoleData(IIJJ)V

    .line 140
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->historyHttp:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    new-instance v0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$2;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$2;-><init>(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)V

    invoke-virtual {p1, v0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    return-void
.end method

.method private showWeightAddDialog()V
    .registers 5

    .line 370
    invoke-static {p0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getIntWeightUnit()I

    move-result v0

    const/16 v1, 0x57b

    if-ne v0, v1, :cond_35

    .line 372
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->closeSTWeightAddDialog()V

    .line 373
    new-instance v0, Lcom/chipsea/view/dialog/STWeightSelectDialog;

    sget v1, Lcom/chipsea/view/dialog/STWeightSelectDialog;->MODE_DYNAMIC_ADD_WEIGHT:I

    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/code/engine/DataEngine;->getCurRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v2

    const-string v3, ""

    invoke-direct {v0, p0, v3, v1, v2}, Lcom/chipsea/view/dialog/STWeightSelectDialog;-><init>(Landroid/content/Context;Ljava/lang/String;ILcom/chipsea/mode/RoleInfo;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

    .line 374
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->recyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    const/16 v2, 0x50

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, v3}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->showAtLocation(Landroid/view/View;III)V

    .line 375
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

    new-instance v1, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$5;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$5;-><init>(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_58

    .line 384
    :cond_35
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->closeWeightAddDialog()V

    .line 385
    new-instance v0, Lcom/chipsea/view/dialog/WeightAddDialog;

    invoke-static {p0}, Lcom/chipsea/code/util/ScreenUtils;->getScreenWidth(Landroid/content/Context;)I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f666666    # 0.9f

    mul-float v1, v1, v2

    float-to-int v1, v1

    const/4 v2, -0x2

    invoke-direct {v0, p0, v1, v2}, Lcom/chipsea/view/dialog/WeightAddDialog;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->mWeightAddDialog:Lcom/chipsea/view/dialog/WeightAddDialog;

    .line 386
    new-instance v1, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$6;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$6;-><init>(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/view/dialog/WeightAddDialog;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 392
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->mWeightAddDialog:Lcom/chipsea/view/dialog/WeightAddDialog;

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/WeightAddDialog;->showDialog()V

    :goto_58
    return-void
.end method

.method private updateRoleData(Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 6

    .line 326
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v0

    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/code/engine/DataEngine;->getMainRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v1

    if-ne v0, v1, :cond_32

    .line 327
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->isAccountLogined()Z

    move-result v0

    if-eqz v0, :cond_32

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    invoke-virtual {v0}, Lcom/chipsea/code/business/NewGoogleFit;->isGoogleFitEnable()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 328
    sget-object v0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->TAG:Ljava/lang/String;

    const-string v1, "++HistoryDataActivity\u4e0a\u4f20\u5230\u670d\u52a1\u5668+"

    invoke-static {v0, v1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 329
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/business/NewGoogleFit;->buildFitnessBody(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 331
    :cond_32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 332
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "yyyy-MM-dd HH:mm:ss"

    const-string v3, "yyyy-MM-dd"

    invoke-static {v1, v2, v3}, Lcom/chipsea/code/util/TimeUtil;->dateFormatChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 333
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v1

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v2

    invoke-virtual {v1, v2, v0}, Lcom/chipsea/code/engine/DataEngine;->parseLocalRoleData(ILjava/util/ArrayList;)V

    .line 334
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 335
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 336
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->upLoadData:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->upDateApi:Lcom/chipsea/code/listener/ApiImplListener;

    invoke-virtual {p1, v1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    .line 337
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->upLoadData:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-virtual {p1, v0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->updateRoleData(Ljava/util/ArrayList;)V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    .line 408
    invoke-super {p0, p1, p2, p3}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 p3, 0x0

    const/4 v0, -0x1

    if-ne p2, v0, :cond_1a

    .line 410
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    iget p2, p2, Lcom/chipsea/code/business/NewGoogleFit;->GOOGLE_FIT_PERMISSIONS_REQUEST_CODE:I

    if-ne p1, p2, :cond_14

    .line 412
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/chipsea/code/business/NewGoogleFit;->setGoogleFitEnable(Z)V

    goto :goto_1f

    .line 415
    :cond_14
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    invoke-virtual {p1, p3}, Lcom/chipsea/code/business/NewGoogleFit;->setGoogleFitEnable(Z)V

    goto :goto_1f

    .line 419
    :cond_1a
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    invoke-virtual {p1, p3}, Lcom/chipsea/code/business/NewGoogleFit;->setGoogleFitEnable(Z)V

    :goto_1f
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 180
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->back:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_8

    .line 181
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->finish()V

    goto :goto_20

    .line 182
    :cond_8
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->emailShare:Landroid/widget/LinearLayout;

    if-ne p1, v0, :cond_19

    .line 183
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->historyDataAdpter:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->getData()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_20

    return-void

    .line 187
    :cond_19
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->addBt:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v0, :cond_20

    .line 188
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->showWeightAddDialog()V

    :cond_20
    :goto_20
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 10

    .line 66
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onCreate(Landroid/os/Bundle;)V

    .line 67
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_history_data:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->setContentView(I)V

    .line 68
    sget p1, Lcom/leaone/btcontrol/main/R$id;->history_add:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/chipsea/view/text/CustomTextView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->addBt:Lcom/chipsea/view/text/CustomTextView;

    .line 69
    sget p1, Lcom/leaone/btcontrol/main/R$id;->histoy_data_email:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->emailShare:Landroid/widget/LinearLayout;

    .line 70
    sget p1, Lcom/leaone/btcontrol/main/R$id;->history_back:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->back:Landroid/widget/ImageView;

    .line 71
    sget p1, Lcom/leaone/btcontrol/main/R$id;->histoy_data_list:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/chipsea/view/complexlistview/LRecyclerView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->recyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    .line 72
    sget p1, Lcom/leaone/btcontrol/main/R$id;->history_ll:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->titleHead:Landroid/widget/FrameLayout;

    .line 73
    invoke-static {p0}, Lcom/chipsea/code/util/ScreenUtils;->getStatusBarHeight(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0, v1, v1}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 74
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->back:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 75
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->emailShare:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 76
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->addBt:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {p1, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 78
    new-instance p1, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-direct {p1, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->historyHttp:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    .line 79
    new-instance p1, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    iget-object v4, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->recyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p1

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;-><init>(Landroid/content/Context;Lcom/chipsea/view/complexlistview/LRecyclerView;Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$DynamicStateSet;Landroid/widget/TextView;Landroid/widget/ImageView;)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->historyDataAdpter:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    .line 80
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->recyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    const/4 v2, 0x1

    invoke-direct {v0, p0, v2, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {p1, v0}, Lcom/chipsea/view/complexlistview/LRecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 83
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->recyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    new-instance v0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$1;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$1;-><init>(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)V

    invoke-virtual {p1, v0}, Lcom/chipsea/view/complexlistview/LRecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    .line 92
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->recyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->onLReclerLoad:Lcom/chipsea/view/complexlistview/LRecyclerView$OnLReclerLoad;

    invoke-virtual {p1, v0}, Lcom/chipsea/view/complexlistview/LRecyclerView;->addOnLReclerLoad(Lcom/chipsea/view/complexlistview/LRecyclerView$OnLReclerLoad;)V

    .line 93
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->recyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->historyDataAdpter:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    invoke-virtual {p1, v0}, Lcom/chipsea/view/complexlistview/LRecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 96
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/engine/DataEngine;->getCurRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    .line 97
    new-instance p1, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-direct {p1, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->upLoadData:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    .line 98
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->dataSet()V

    .line 99
    new-instance p1, Lcom/chipsea/code/business/NewGoogleFit;

    invoke-direct {p1, p0}, Lcom/chipsea/code/business/NewGoogleFit;-><init>(Landroidx/fragment/app/FragmentActivity;)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    return-void
.end method

.method protected onPause()V
    .registers 1

    .line 104
    invoke-super {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onPause()V

    .line 105
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->closeSTWeightAddDialog()V

    .line 106
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->closeWeightAddDialog()V

    return-void
.end method
