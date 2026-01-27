.class public Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;
.super Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;
.source "DetailBoneFragment.java"


# instance fields
.field private dataInfo:Lcom/chipsea/mode/RoleDataInfo;

.field private leve:I

.field private roleInfo:Lcom/chipsea/mode/RoleInfo;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;-><init>()V

    return-void
.end method

.method private initProgressState()V
    .registers 7

    .line 41
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->getProgressView()Lcom/chipsea/view/WeightParamProgressView;

    move-result-object v0

    .line 42
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->progress3:I

    invoke-virtual {v0, v1}, Lcom/chipsea/view/WeightParamProgressView;->setProgressBackgound(I)V

    .line 44
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v1

    .line 45
    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/chipsea/code/util/TimeUtil;->getAgeThroughBirthday(Ljava/lang/String;)I

    move-result v2

    .line 46
    iget-object v3, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v3}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result v3

    const-string v4, "\u7537"

    .line 48
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const v5, 0x4019999a    # 2.4f

    if-eqz v4, :cond_46

    const/16 v1, 0x36

    if-gt v2, v1, :cond_32

    .line 50
    invoke-direct {p0, v0, v3, v5}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FF)V

    goto :goto_69

    :cond_32
    const/16 v1, 0x4b

    if-ge v2, v1, :cond_3d

    const v1, 0x40333333    # 2.8f

    .line 52
    invoke-direct {p0, v0, v3, v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FF)V

    goto :goto_69

    :cond_3d
    if-lt v2, v1, :cond_69

    const v1, 0x40466666    # 3.1f

    .line 54
    invoke-direct {p0, v0, v3, v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FF)V

    goto :goto_69

    :cond_46
    const-string v4, "\u5973"

    .line 56
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_69

    const/16 v1, 0x27

    if-gt v2, v1, :cond_59

    const v1, 0x3fd9999a    # 1.7f

    .line 58
    invoke-direct {p0, v0, v3, v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FF)V

    goto :goto_69

    :cond_59
    const/16 v1, 0x3c

    if-gt v2, v1, :cond_64

    const v1, 0x40066666    # 2.1f

    .line 60
    invoke-direct {p0, v0, v3, v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FF)V

    goto :goto_69

    :cond_64
    if-le v2, v1, :cond_69

    .line 62
    invoke-direct {p0, v0, v3, v5}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FF)V

    .line 65
    :cond_69
    :goto_69
    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportLow:I

    sget v2, Lcom/leaone/btcontrol/main/R$string;->reportStandard:I

    .line 66
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-static {v3}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object v3

    invoke-virtual {v3}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result v3

    if-eqz v3, :cond_7e

    sget v3, Lcom/leaone/btcontrol/main/R$string;->nice_tips:I

    goto :goto_80

    :cond_7e
    sget v3, Lcom/leaone/btcontrol/main/R$string;->reportHigh:I

    .line 65
    :goto_80
    invoke-virtual {v0, v1, v2, v3}, Lcom/chipsea/view/WeightParamProgressView;->setStandardName(III)V

    return-void
.end method

.method private setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FF)V
    .registers 15

    const v0, 0x3fa66666    # 1.3f

    mul-float v8, p3, v0

    const v0, 0x3f333333    # 0.7f

    mul-float v0, v0, p3

    const v1, 0x3f666666    # 0.9f

    mul-float v7, p3, v1

    const v1, 0x3f8ccccd    # 1.1f

    mul-float p3, p3, v1

    move-object v1, p1

    move v2, p2

    move v3, v0

    move v4, v7

    move v5, p3

    move v6, v8

    .line 73
    invoke-virtual/range {v1 .. v6}, Lcom/chipsea/view/WeightParamProgressView;->setProgress3(FFFFF)V

    const-string v1, ""

    const/4 v2, 0x1

    .line 75
    invoke-virtual {p0, v7, v1, v2}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->getUnitWeight(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v3

    .line 76
    invoke-virtual {p0, p3, v1, v2}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->getUnitWeight(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v1

    .line 75
    invoke-virtual {p1, v3, v1}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const/4 v3, 0x3

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v1, p1

    move v4, p2

    move v5, v0

    move v6, v7

    move v7, p3

    invoke-virtual/range {v1 .. v10}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 3

    .line 23
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 24
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

    .line 25
    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getRoleDataInfo()Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    .line 26
    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getRoleInfo()Lcom/chipsea/mode/RoleInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    .line 27
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    if-nez v0, :cond_1a

    return-void

    .line 30
    :cond_1a
    invoke-static {p1, v0}, Lcom/chipsea/code/util/StandardUtil;->getBoneLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result p1

    iput p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->leve:I

    .line 31
    sget p1, Lcom/leaone/btcontrol/main/R$string;->detailBone:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportBoneTip:I

    .line 32
    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 31
    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->setDataName(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->initProgressState()V

    .line 35
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result p1

    const/4 v0, 0x0

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_40

    .line 36
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;->setEmpryView()V

    :cond_40
    return-void
.end method
