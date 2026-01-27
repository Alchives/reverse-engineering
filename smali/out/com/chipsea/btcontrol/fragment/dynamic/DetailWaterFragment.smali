.class public Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;
.super Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;
.source "DetailWaterFragment.java"


# instance fields
.field private dataInfo:Lcom/chipsea/mode/RoleDataInfo;

.field private leve:I

.field private roleInfo:Lcom/chipsea/mode/RoleInfo;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;-><init>()V

    return-void
.end method

.method private initProgressState()V
    .registers 12

    .line 42
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->getProgressView()Lcom/chipsea/view/WeightParamProgressView;

    move-result-object v10

    .line 43
    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->progress3:I

    invoke-virtual {v10, v0}, Lcom/chipsea/view/WeightParamProgressView;->setProgressBackgound(I)V

    .line 45
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalSex(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)Ljava/lang/String;

    move-result-object v0

    .line 46
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-static {v1, v2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalAge(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result v1

    const-string v2, "\u7537"

    .line 49
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v2, 0x1e

    if-eqz v0, :cond_96

    if-gt v1, v2, :cond_5d

    .line 51
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v1

    const v2, 0x42173333    # 37.8f

    const v3, 0x42566666    # 53.6f

    const/high16 v4, 0x42640000    # 57.0f

    const/high16 v5, 0x42840000    # 66.0f

    move-object v0, v10

    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/view/WeightParamProgressView;->setProgress3(FFFFF)V

    const-string v0, "53.6"

    const-string v1, "57.0"

    .line 52
    invoke-virtual {v10, v0, v1}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v3

    const v4, 0x42173333    # 37.8f

    const v5, 0x42566666    # 53.6f

    const/high16 v6, 0x42640000    # 57.0f

    const/high16 v7, 0x42840000    # 66.0f

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    goto/16 :goto_105

    .line 55
    :cond_5d
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v1

    const v2, 0x42173333    # 37.8f

    const v3, 0x42513333    # 52.3f

    const v4, 0x425e6666    # 55.6f

    const/high16 v5, 0x42840000    # 66.0f

    move-object v0, v10

    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/view/WeightParamProgressView;->setProgress3(FFFFF)V

    const-string v0, "52.3"

    const-string v1, "55.6"

    .line 56
    invoke-virtual {v10, v0, v1}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v3

    const v4, 0x42173333    # 37.8f

    const v5, 0x42513333    # 52.3f

    const v6, 0x425e6666    # 55.6f

    const/high16 v7, 0x42840000    # 66.0f

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    goto :goto_105

    :cond_96
    if-gt v1, v2, :cond_cf

    .line 61
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v1

    const v2, 0x42173333    # 37.8f

    const/high16 v3, 0x42460000    # 49.5f

    const v4, 0x4253999a    # 52.9f

    const/high16 v5, 0x42840000    # 66.0f

    move-object v0, v10

    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/view/WeightParamProgressView;->setProgress3(FFFFF)V

    const-string v0, "49.5"

    const-string v1, "52.9"

    .line 62
    invoke-virtual {v10, v0, v1}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v3

    const v4, 0x42173333    # 37.8f

    const/high16 v5, 0x42460000    # 49.5f

    const v6, 0x4253999a    # 52.9f

    const/high16 v7, 0x42840000    # 66.0f

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    goto :goto_105

    .line 65
    :cond_cf
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v1

    const v2, 0x42173333    # 37.8f

    const v3, 0x42406666    # 48.1f

    const/high16 v4, 0x424e0000    # 51.5f

    const/high16 v5, 0x42840000    # 66.0f

    move-object v0, v10

    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/view/WeightParamProgressView;->setProgress3(FFFFF)V

    const-string v0, "48.1"

    const-string v1, "51.5"

    .line 66
    invoke-virtual {v10, v0, v1}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v3

    const v4, 0x42173333    # 37.8f

    const v5, 0x42406666    # 48.1f

    const/high16 v6, 0x424e0000    # 51.5f

    const/high16 v7, 0x42840000    # 66.0f

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    .line 70
    :goto_105
    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportLow:I

    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportStandard:I

    .line 71
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result v2

    if-eqz v2, :cond_11a

    sget v2, Lcom/leaone/btcontrol/main/R$string;->nice_tips:I

    goto :goto_11c

    :cond_11a
    sget v2, Lcom/leaone/btcontrol/main/R$string;->reportHigh:I

    .line 70
    :goto_11c
    invoke-virtual {v10, v0, v1, v2}, Lcom/chipsea/view/WeightParamProgressView;->setStandardName(III)V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 3

    .line 24
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 25
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

    .line 26
    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getRoleDataInfo()Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    .line 27
    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getRoleInfo()Lcom/chipsea/mode/RoleInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    .line 28
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    if-nez v0, :cond_1a

    return-void

    .line 31
    :cond_1a
    invoke-static {p1, v0}, Lcom/chipsea/code/util/StandardUtil;->getWaterLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result p1

    iput p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->leve:I

    .line 32
    sget p1, Lcom/leaone/btcontrol/main/R$string;->detailWater:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportWaterTip:I

    .line 33
    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 32
    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->setDataName(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->initProgressState()V

    .line 36
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result p1

    const/4 v0, 0x0

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_40

    .line 37
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;->setEmpryView()V

    :cond_40
    return-void
.end method
