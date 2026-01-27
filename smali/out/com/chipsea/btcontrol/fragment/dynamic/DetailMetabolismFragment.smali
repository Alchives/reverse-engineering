.class public Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;
.super Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;
.source "DetailMetabolismFragment.java"


# instance fields
.field private dataInfo:Lcom/chipsea/mode/RoleDataInfo;

.field private leve:I

.field private roleInfo:Lcom/chipsea/mode/RoleInfo;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;-><init>()V

    return-void
.end method

.method private initProgressState()V
    .registers 14

    .line 43
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->getProgressView()Lcom/chipsea/view/WeightParamProgressView;

    move-result-object v0

    .line 44
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->progress3:I

    invoke-virtual {v0, v1}, Lcom/chipsea/view/WeightParamProgressView;->setProgressBackgound(I)V

    .line 45
    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportLow:I

    sget v2, Lcom/leaone/btcontrol/main/R$string;->reportStandard:I

    sget v3, Lcom/leaone/btcontrol/main/R$string;->reportHigh:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/chipsea/view/WeightParamProgressView;->setStandardName(III)V

    .line 47
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/chipsea/code/util/TimeUtil;->getAgeThroughBirthday(Ljava/lang/String;)I

    move-result v1

    .line 48
    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u7537"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/16 v3, 0x45

    const/16 v4, 0x31

    const/16 v5, 0x1d

    const/16 v6, 0x11

    const/16 v7, 0xe

    const/16 v8, 0xb

    const/16 v9, 0x8

    const/16 v10, 0x2bc

    const/4 v11, 0x5

    const/4 v12, 0x2

    if-eqz v2, :cond_ce

    if-gt v1, v12, :cond_49

    .line 50
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    invoke-direct {p0, v0, v1, v10}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FI)V

    goto/16 :goto_157

    :cond_49
    if-gt v1, v11, :cond_58

    .line 53
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    const/16 v2, 0x384

    invoke-direct {p0, v0, v1, v2}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FI)V

    goto/16 :goto_157

    :cond_58
    if-gt v1, v9, :cond_67

    .line 56
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    const/16 v2, 0x442

    invoke-direct {p0, v0, v1, v2}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FI)V

    goto/16 :goto_157

    :cond_67
    if-gt v1, v8, :cond_76

    .line 59
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    const/16 v2, 0x50a

    invoke-direct {p0, v0, v1, v2}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FI)V

    goto/16 :goto_157

    :cond_76
    if-gt v1, v7, :cond_85

    .line 62
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    const/16 v2, 0x5c8

    invoke-direct {p0, v0, v1, v2}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FI)V

    goto/16 :goto_157

    :cond_85
    if-gt v1, v6, :cond_94

    .line 65
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    const/16 v2, 0x64a

    invoke-direct {p0, v0, v1, v2}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FI)V

    goto/16 :goto_157

    :cond_94
    if-gt v1, v5, :cond_a3

    .line 68
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    const/16 v2, 0x60e

    invoke-direct {p0, v0, v1, v2}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FI)V

    goto/16 :goto_157

    :cond_a3
    if-gt v1, v4, :cond_b2

    .line 71
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    const/16 v2, 0x5dc

    invoke-direct {p0, v0, v1, v2}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FI)V

    goto/16 :goto_157

    :cond_b2
    if-gt v1, v3, :cond_c1

    .line 74
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    const/16 v2, 0x546

    invoke-direct {p0, v0, v1, v2}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FI)V

    goto/16 :goto_157

    .line 77
    :cond_c1
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    const/16 v2, 0x4c4

    invoke-direct {p0, v0, v1, v2}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FI)V

    goto/16 :goto_157

    :cond_ce
    if-gt v1, v12, :cond_db

    .line 82
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    invoke-direct {p0, v0, v1, v10}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FI)V

    goto/16 :goto_157

    :cond_db
    if-gt v1, v11, :cond_ea

    .line 85
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    const/16 v2, 0x35c

    invoke-direct {p0, v0, v1, v2}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FI)V

    goto/16 :goto_157

    :cond_ea
    if-gt v1, v9, :cond_f8

    .line 88
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    const/16 v2, 0x3e8

    invoke-direct {p0, v0, v1, v2}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FI)V

    goto :goto_157

    :cond_f8
    if-gt v1, v8, :cond_106

    .line 91
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    const/16 v2, 0x49c

    invoke-direct {p0, v0, v1, v2}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FI)V

    goto :goto_157

    :cond_106
    if-gt v1, v7, :cond_114

    .line 94
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    const/16 v2, 0x53c

    invoke-direct {p0, v0, v1, v2}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FI)V

    goto :goto_157

    :cond_114
    if-gt v1, v6, :cond_122

    .line 97
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    const/16 v2, 0x514

    invoke-direct {p0, v0, v1, v2}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FI)V

    goto :goto_157

    :cond_122
    if-gt v1, v5, :cond_130

    .line 100
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    const/16 v2, 0x4ba

    invoke-direct {p0, v0, v1, v2}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FI)V

    goto :goto_157

    :cond_130
    if-gt v1, v4, :cond_13e

    .line 103
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    const/16 v2, 0x492

    invoke-direct {p0, v0, v1, v2}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FI)V

    goto :goto_157

    :cond_13e
    if-gt v1, v3, :cond_14c

    .line 106
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    const/16 v2, 0x456

    invoke-direct {p0, v0, v1, v2}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FI)V

    goto :goto_157

    .line 109
    :cond_14c
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    const/16 v2, 0x3f2

    invoke-direct {p0, v0, v1, v2}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FI)V

    :goto_157
    return-void
.end method

.method private setMetabolismprogress(Lcom/chipsea/view/WeightParamProgressView;FI)V
    .registers 16

    .line 117
    new-instance v0, Ljava/text/DecimalFormatSymbols;

    invoke-direct {v0}, Ljava/text/DecimalFormatSymbols;-><init>()V

    const/16 v1, 0x2e

    .line 118
    invoke-virtual {v0, v1}, Ljava/text/DecimalFormatSymbols;->setDecimalSeparator(C)V

    .line 119
    new-instance v1, Ljava/text/DecimalFormat;

    const-string v2, "##0.0"

    invoke-direct {v1, v2, v0}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    int-to-float p3, p3

    const v0, 0x3f4ccccd    # 0.8f

    mul-float v0, v0, p3

    const v2, 0x3f733333    # 0.95f

    mul-float v8, p3, v2

    const v2, 0x3f866666    # 1.05f

    mul-float v9, p3, v2

    const v2, 0x3f99999a    # 1.2f

    mul-float p3, p3, v2

    move-object v2, p1

    move v3, p2

    move v4, v0

    move v5, v8

    move v6, v9

    move v7, p3

    .line 120
    invoke-virtual/range {v2 .. v7}, Lcom/chipsea/view/WeightParamProgressView;->setProgress3(FFFFF)V

    float-to-double v2, v8

    .line 122
    invoke-virtual {v1, v2, v3}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p2

    float-to-double v2, v9

    .line 123
    invoke-virtual {v1, v2, v3}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    .line 122
    invoke-virtual {p1, p2, v1}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p2}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v5

    const/4 v4, 0x3

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v2, p1

    move v6, v0

    move v7, v8

    move v8, v9

    move v9, p3

    invoke-virtual/range {v2 .. v11}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 3

    .line 25
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 26
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

    .line 27
    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getRoleDataInfo()Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    .line 28
    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getRoleInfo()Lcom/chipsea/mode/RoleInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    .line 29
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    if-nez v0, :cond_1a

    return-void

    .line 32
    :cond_1a
    invoke-static {p1, v0}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result p1

    iput p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->leve:I

    .line 33
    sget p1, Lcom/leaone/btcontrol/main/R$string;->detailMetabolism:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportMetabolismTip:I

    .line 34
    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 33
    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->setDataName(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->initProgressState()V

    .line 37
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result p1

    const/4 v0, 0x0

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_40

    .line 38
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;->setEmpryView()V

    :cond_40
    return-void
.end method
