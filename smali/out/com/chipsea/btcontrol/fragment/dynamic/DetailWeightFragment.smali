.class public Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;
.super Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;
.source "DetailWeightFragment.java"


# instance fields
.field private dataInfo:Lcom/chipsea/mode/RoleDataInfo;

.field private instance:Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

.field private leve:I

.field private mRoleInfo:Lcom/chipsea/mode/RoleInfo;

.field private mStandardUtil:Lcom/chipsea/code/util/StandardUtil;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;-><init>()V

    return-void
.end method

.method private changeData()V
    .registers 15

    .line 38
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getRoleInfo()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    .line 40
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getRoleDataInfo()Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    if-nez v0, :cond_13

    return-void

    .line 45
    :cond_13
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chipsea/code/util/StandardUtil;->getWeightLevel(Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->leve:I

    .line 47
    sget v0, Lcom/leaone/btcontrol/main/R$string;->detailWeight:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportWeightTip:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->setDataName(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->getProgressView()Lcom/chipsea/view/WeightParamProgressView;

    move-result-object v0

    .line 51
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->progress4:I

    invoke-virtual {v0, v1}, Lcom/chipsea/view/WeightParamProgressView;->setProgressBackgound(I)V

    .line 60
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-static {v1, v2}, Lcom/chipsea/code/util/StandardUtil;->getWeightInterval(Landroid/content/Context;Lcom/chipsea/mode/RoleInfo;)[F

    move-result-object v1

    const/4 v2, 0x0

    .line 62
    aget v9, v1, v2

    const/4 v2, 0x1

    .line 63
    aget v10, v1, v2

    const/4 v2, 0x2

    .line 64
    aget v11, v1, v2

    const/4 v2, 0x3

    .line 65
    aget v12, v1, v2

    const/4 v2, 0x4

    .line 66
    aget v1, v1, v2

    .line 69
    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v3

    move-object v2, v0

    move v4, v9

    move v5, v10

    move v6, v11

    move v7, v12

    move v8, v1

    invoke-virtual/range {v2 .. v8}, Lcom/chipsea/view/WeightParamProgressView;->setProgress4(FFFFFF)V

    .line 73
    new-instance v2, Ljava/text/DecimalFormatSymbols;

    invoke-direct {v2}, Ljava/text/DecimalFormatSymbols;-><init>()V

    const/16 v3, 0x2e

    .line 74
    invoke-virtual {v2, v3}, Ljava/text/DecimalFormatSymbols;->setDecimalSeparator(C)V

    .line 75
    new-instance v3, Ljava/text/DecimalFormat;

    const-string v4, "##0.0"

    invoke-direct {v3, v4, v2}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    .line 76
    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    iget-object v3, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    .line 77
    invoke-virtual {v3}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result v3

    const-string v4, ""

    invoke-virtual {v2, v10, v4, v3}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    iget-object v5, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    .line 78
    invoke-virtual {v5}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result v5

    invoke-virtual {v3, v11, v4, v5}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v3

    iget-object v5, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    iget-object v6, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    .line 79
    invoke-virtual {v6}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result v6

    invoke-virtual {v5, v12, v4, v6}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v4

    .line 76
    invoke-virtual {v0, v2, v3, v4}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    iget-object v3, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

    const/4 v4, 0x4

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v5

    const/4 v13, 0x0

    move-object v2, v0

    move v6, v9

    move v7, v10

    move v8, v11

    move v9, v12

    move v10, v1

    move v11, v13

    invoke-virtual/range {v2 .. v11}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 2

    .line 27
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 28
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

    .line 29
    invoke-static {p1}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    .line 30
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;->changeData()V

    return-void
.end method

.method public toChangeData()V
    .registers 1

    return-void
.end method
