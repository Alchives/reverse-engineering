.class public Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;
.super Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;
.source "DetailThinWeightFragment.java"


# instance fields
.field private dataInfo:Lcom/chipsea/mode/RoleDataInfo;

.field instance:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;

.field private leve:I

.field private roleInfo:Lcom/chipsea/mode/RoleInfo;

.field private value:F


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;-><init>()V

    return-void
.end method

.method private initProgressState()V
    .registers 14

    .line 44
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->getProgressView()Lcom/chipsea/view/WeightParamProgressView;

    move-result-object v10

    .line 45
    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->progress_thin:I

    invoke-virtual {v10, v0}, Lcom/chipsea/view/WeightParamProgressView;->setProgressBackgound(I)V

    .line 46
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    iget v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->value:F

    const-string v11, ""

    const/4 v12, 0x5

    invoke-virtual {p0, v0, v11, v12}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->getUnitWeight(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v3

    const/4 v2, 0x4

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    .line 47
    sget v0, Lcom/leaone/btcontrol/main/R$string;->thinState1:I

    sget v1, Lcom/leaone/btcontrol/main/R$string;->thinState2:I

    sget v2, Lcom/leaone/btcontrol/main/R$string;->thinState3:I

    sget v3, Lcom/leaone/btcontrol/main/R$string;->thinState4:I

    invoke-virtual {v10, v0, v1, v2, v3}, Lcom/chipsea/view/WeightParamProgressView;->setStandardName(IIII)V

    .line 48
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x41900000    # 18.0f

    mul-float v1, v1, v0

    mul-float v3, v1, v0

    .line 51
    invoke-virtual {p0, v3, v11, v12}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->getUnitWeight(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41a00000    # 20.0f

    mul-float v2, v2, v0

    mul-float v4, v2, v0

    .line 52
    invoke-virtual {p0, v4, v11, v12}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->getUnitWeight(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v2

    const/high16 v5, 0x41b80000    # 23.0f

    mul-float v5, v5, v0

    mul-float v5, v5, v0

    invoke-virtual {p0, v5, v11, v12}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->getUnitWeight(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v6

    .line 51
    invoke-virtual {v10, v1, v2, v6}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    iget v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->value:F

    const/high16 v2, 0x41800000    # 16.0f

    mul-float v2, v2, v0

    mul-float v2, v2, v0

    const/high16 v6, 0x41d00000    # 26.0f

    mul-float v6, v6, v0

    mul-float v6, v6, v0

    move-object v0, v10

    invoke-virtual/range {v0 .. v6}, Lcom/chipsea/view/WeightParamProgressView;->setProgress4(FFFFFF)V

    return-void
.end method

.method private initTip()V
    .registers 3

    .line 57
    iget v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->leve:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_33

    const/4 v1, 0x2

    if-eq v0, v1, :cond_27

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1b

    const/4 v1, 0x4

    if-eq v0, v1, :cond_f

    goto :goto_3e

    .line 71
    :cond_f
    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->detail_happy:I

    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportThinWeightStatTip4:I

    .line 72
    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 71
    invoke-virtual {p0, v0, v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->setTipState(ILjava/lang/String;)V

    goto :goto_3e

    .line 67
    :cond_1b
    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->detail_happy:I

    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportThinWeightStatTip3:I

    .line 68
    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 67
    invoke-virtual {p0, v0, v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->setTipState(ILjava/lang/String;)V

    goto :goto_3e

    .line 63
    :cond_27
    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->detail_happy:I

    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportThinWeightStatTip2:I

    .line 64
    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 63
    invoke-virtual {p0, v0, v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->setTipState(ILjava/lang/String;)V

    goto :goto_3e

    .line 59
    :cond_33
    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->detail_bad:I

    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportThinWeightStatTip1:I

    .line 60
    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 59
    invoke-virtual {p0, v0, v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->setTipState(ILjava/lang/String;)V

    :goto_3e
    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 4

    .line 22
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 23
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->instance:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;

    .line 24
    invoke-virtual {p1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getRoleDataInfo()Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    .line 25
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->instance:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getRoleInfo()Lcom/chipsea/mode/RoleInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    .line 26
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    if-nez v0, :cond_1e

    return-void

    .line 29
    :cond_1e
    invoke-static {v0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getThinWeight(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)F

    move-result p1

    iput p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->value:F

    .line 30
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-static {p1, v0, v1}, Lcom/chipsea/code/util/StandardUtil;->getThinLevel(FLcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result p1

    iput p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->leve:I

    .line 31
    sget p1, Lcom/leaone/btcontrol/main/R$string;->detailThinWeight:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportThinWeightTip:I

    .line 32
    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 31
    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->setDataName(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->initProgressState()V

    .line 35
    iget p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->value:F

    const/4 v0, 0x0

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_4b

    .line 36
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->setEmpryView()V

    goto :goto_4e

    .line 39
    :cond_4b
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailThinWeightFragment;->initTip()V

    :goto_4e
    return-void
.end method
