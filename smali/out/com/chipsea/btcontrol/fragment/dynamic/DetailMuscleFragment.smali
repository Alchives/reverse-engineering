.class public Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;
.super Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;
.source "DetailMuscleFragment.java"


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

    .line 43
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->getProgressView()Lcom/chipsea/view/WeightParamProgressView;

    move-result-object v10

    .line 44
    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->progress3:I

    invoke-virtual {v10, v0}, Lcom/chipsea/view/WeightParamProgressView;->setProgressBackgound(I)V

    .line 46
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalSex(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)Ljava/lang/String;

    move-result-object v0

    .line 47
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-static {v1, v2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalAge(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result v1

    .line 49
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result v2

    const-string v3, "\u7537"

    if-eqz v2, :cond_97

    .line 51
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_63

    const/high16 v7, 0x421c0000    # 39.0f

    .line 53
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v1

    const/high16 v2, 0x41d00000    # 26.0f

    const/high16 v3, 0x41f80000    # 31.0f

    const/high16 v4, 0x42180000    # 38.0f

    const/high16 v5, 0x421c0000    # 39.0f

    move-object v0, v10

    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/view/WeightParamProgressView;->setProgress3(FFFFF)V

    const-string v0, "31"

    const-string v1, "38"

    .line 54
    invoke-virtual {v10, v0, v1}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v3

    const/high16 v4, 0x41d00000    # 26.0f

    const/high16 v5, 0x41f80000    # 31.0f

    const/high16 v6, 0x42180000    # 38.0f

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    goto/16 :goto_1fa

    :cond_63
    const/high16 v7, 0x41f00000    # 30.0f

    .line 58
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v1

    const/high16 v2, 0x41a80000    # 21.0f

    const/high16 v3, 0x41c80000    # 25.0f

    const/high16 v4, 0x41e80000    # 29.0f

    const/high16 v5, 0x41f00000    # 30.0f

    move-object v0, v10

    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/view/WeightParamProgressView;->setProgress3(FFFFF)V

    const-string v0, "25"

    const-string v1, "29"

    .line 59
    invoke-virtual {v10, v0, v1}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v3

    const/high16 v4, 0x41a80000    # 21.0f

    const/high16 v5, 0x41c80000    # 25.0f

    const/high16 v6, 0x41e80000    # 29.0f

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    goto/16 :goto_1fa

    .line 63
    :cond_97
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v2, 0x3b

    const/16 v3, 0x27

    if-eqz v0, :cond_14f

    if-gt v1, v3, :cond_db

    .line 65
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v1

    const/high16 v2, 0x41a80000    # 21.0f

    const v3, 0x42053333    # 33.3f

    const v4, 0x421d3333    # 39.3f

    const/high16 v5, 0x425c0000    # 55.0f

    move-object v0, v10

    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/view/WeightParamProgressView;->setProgress3(FFFFF)V

    const-string v0, "33.3"

    const-string v1, "39.3"

    .line 66
    invoke-virtual {v10, v0, v1}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v3

    const/high16 v4, 0x41a80000    # 21.0f

    const v5, 0x42053333    # 33.3f

    const v6, 0x421d3333    # 39.3f

    const/high16 v7, 0x425c0000    # 55.0f

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    goto/16 :goto_1fa

    :cond_db
    if-le v1, v3, :cond_117

    if-gt v1, v2, :cond_117

    .line 69
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v1

    const/high16 v2, 0x41a80000    # 21.0f

    const v3, 0x42046666    # 33.1f

    const v4, 0x421c6666    # 39.1f

    const/high16 v5, 0x425c0000    # 55.0f

    move-object v0, v10

    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/view/WeightParamProgressView;->setProgress3(FFFFF)V

    const-string v0, "33.1"

    const-string v1, "39.1"

    .line 70
    invoke-virtual {v10, v0, v1}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v3

    const/high16 v4, 0x41a80000    # 21.0f

    const v5, 0x42046666    # 33.1f

    const v6, 0x421c6666    # 39.1f

    const/high16 v7, 0x425c0000    # 55.0f

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    goto/16 :goto_1fa

    .line 73
    :cond_117
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v1

    const/high16 v2, 0x41a80000    # 21.0f

    const v3, 0x4203999a    # 32.9f

    const v4, 0x421b999a    # 38.9f

    const/high16 v5, 0x425c0000    # 55.0f

    move-object v0, v10

    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/view/WeightParamProgressView;->setProgress3(FFFFF)V

    const-string v0, "32.9"

    const-string v1, "38.9"

    .line 74
    invoke-virtual {v10, v0, v1}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v3

    const/high16 v4, 0x41a80000    # 21.0f

    const v5, 0x4203999a    # 32.9f

    const v6, 0x421b999a    # 38.9f

    const/high16 v7, 0x425c0000    # 55.0f

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    goto/16 :goto_1fa

    :cond_14f
    if-gt v1, v3, :cond_189

    .line 79
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    const v3, 0x41c26666    # 24.3f

    const v4, 0x41f26666    # 30.3f

    const/high16 v5, 0x42340000    # 45.0f

    move-object v0, v10

    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/view/WeightParamProgressView;->setProgress3(FFFFF)V

    const-string v0, "24.3"

    const-string v1, "30.3"

    .line 80
    invoke-virtual {v10, v0, v1}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v3

    const/high16 v4, 0x41600000    # 14.0f

    const v5, 0x41c26666    # 24.3f

    const v6, 0x41f26666    # 30.3f

    const/high16 v7, 0x42340000    # 45.0f

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    goto/16 :goto_1fa

    :cond_189
    if-le v1, v3, :cond_1c4

    if-gt v1, v2, :cond_1c4

    .line 83
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    const v3, 0x41c0cccd    # 24.1f

    const v4, 0x41f0cccd    # 30.1f

    const/high16 v5, 0x42340000    # 45.0f

    move-object v0, v10

    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/view/WeightParamProgressView;->setProgress3(FFFFF)V

    const-string v0, "24.1"

    const-string v1, "30.1"

    .line 84
    invoke-virtual {v10, v0, v1}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v3

    const/high16 v4, 0x41600000    # 14.0f

    const v5, 0x41c0cccd    # 24.1f

    const v6, 0x41f0cccd    # 30.1f

    const/high16 v7, 0x42340000    # 45.0f

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    goto :goto_1fa

    .line 87
    :cond_1c4
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    const v3, 0x41bf3333    # 23.9f

    const v4, 0x41ef3333    # 29.9f

    const/high16 v5, 0x42340000    # 45.0f

    move-object v0, v10

    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/view/WeightParamProgressView;->setProgress3(FFFFF)V

    const-string v0, "23.9"

    const-string v1, "29.9"

    .line 88
    invoke-virtual {v10, v0, v1}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v3

    const/high16 v4, 0x41600000    # 14.0f

    const v5, 0x41bf3333    # 23.9f

    const v6, 0x41ef3333    # 29.9f

    const/high16 v7, 0x42340000    # 45.0f

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    .line 94
    :goto_1fa
    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportLow:I

    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportStandard:I

    .line 95
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result v2

    if-eqz v2, :cond_20f

    sget v2, Lcom/leaone/btcontrol/main/R$string;->nice_tips:I

    goto :goto_211

    :cond_20f
    sget v2, Lcom/leaone/btcontrol/main/R$string;->reportHigh:I

    .line 94
    :goto_211
    invoke-virtual {v10, v0, v1, v2}, Lcom/chipsea/view/WeightParamProgressView;->setStandardName(III)V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 4

    .line 24
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 25
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

    .line 26
    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getRoleDataInfo()Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    .line 27
    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getRoleInfo()Lcom/chipsea/mode/RoleInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    .line 28
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    if-nez v0, :cond_1a

    return-void

    .line 32
    :cond_1a
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/chipsea/code/util/StandardUtil;->getMuscleLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->leve:I

    .line 33
    sget p1, Lcom/leaone/btcontrol/main/R$string;->reportMuscle:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportMuscleTip:I

    .line 34
    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 33
    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->setDataName(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->initProgressState()V

    .line 37
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result p1

    const/4 v0, 0x0

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_44

    .line 38
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;->setEmpryView()V

    :cond_44
    return-void
.end method
