.class public Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;
.super Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;
.source "DetailAxungeFragment.java"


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

.method private changeData()V
    .registers 4

    .line 35
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    if-nez v0, :cond_5

    return-void

    .line 38
    :cond_5
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/chipsea/code/util/StandardUtil;->getAxungeLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->leve:I

    .line 39
    sget v0, Lcom/leaone/btcontrol/main/R$string;->detailAxunge:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportAxungeTip:I

    .line 40
    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 39
    invoke-virtual {p0, v0, v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->setDataName(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->initProgressState()V

    .line 43
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_31

    .line 44
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->setEmpryView()V

    :cond_31
    return-void
.end method

.method private initProgressState()V
    .registers 13

    .line 57
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->getProgressView()Lcom/chipsea/view/WeightParamProgressView;

    move-result-object v7

    .line 58
    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->progress4:I

    invoke-virtual {v7, v0}, Lcom/chipsea/view/WeightParamProgressView;->setProgressBackgound(I)V

    .line 61
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalSex(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)Ljava/lang/String;

    move-result-object v0

    .line 62
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-static {v1, v2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalAge(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result v1

    .line 65
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result v2

    const-string v8, "11"

    const-string v9, "21"

    const-string v3, "\u7537"

    const-string v10, "23"

    const/16 v4, 0x3b

    const/16 v5, 0x27

    if-eqz v2, :cond_19f

    .line 66
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v11, "22"

    if-eqz v0, :cond_ed

    if-gt v1, v5, :cond_75

    .line 68
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x41300000    # 11.0f

    const/high16 v4, 0x41b00000    # 22.0f

    const/high16 v5, 0x41d80000    # 27.0f

    const/high16 v6, 0x42340000    # 45.0f

    move-object v0, v7

    invoke-virtual/range {v0 .. v6}, Lcom/chipsea/view/WeightParamProgressView;->setProgress4(FFFFFF)V

    const-string v0, "27"

    .line 69
    invoke-virtual {v7, v8, v11, v0}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v3

    const/high16 v4, 0x40a00000    # 5.0f

    const/high16 v5, 0x41300000    # 11.0f

    const/high16 v6, 0x41b00000    # 22.0f

    const/high16 v8, 0x41d80000    # 27.0f

    const/high16 v9, 0x42340000    # 45.0f

    const/4 v10, 0x0

    move-object v0, v7

    move v7, v8

    move v8, v9

    move v9, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    goto/16 :goto_322

    :cond_75
    if-gt v1, v4, :cond_b1

    .line 72
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x41400000    # 12.0f

    const/high16 v4, 0x41b80000    # 23.0f

    const/high16 v5, 0x41e00000    # 28.0f

    const/high16 v6, 0x42340000    # 45.0f

    move-object v0, v7

    invoke-virtual/range {v0 .. v6}, Lcom/chipsea/view/WeightParamProgressView;->setProgress4(FFFFFF)V

    const-string v0, "12"

    const-string v1, "28"

    .line 73
    invoke-virtual {v7, v0, v10, v1}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v3

    const/high16 v4, 0x40a00000    # 5.0f

    const/high16 v5, 0x41400000    # 12.0f

    const/high16 v6, 0x41b80000    # 23.0f

    const/high16 v8, 0x41e00000    # 28.0f

    const/high16 v9, 0x42340000    # 45.0f

    const/4 v10, 0x0

    move-object v0, v7

    move v7, v8

    move v8, v9

    move v9, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    goto/16 :goto_322

    .line 76
    :cond_b1
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x41600000    # 14.0f

    const/high16 v4, 0x41c80000    # 25.0f

    const/high16 v5, 0x41f00000    # 30.0f

    const/high16 v6, 0x42340000    # 45.0f

    move-object v0, v7

    invoke-virtual/range {v0 .. v6}, Lcom/chipsea/view/WeightParamProgressView;->setProgress4(FFFFFF)V

    const-string v0, "14"

    const-string v1, "25"

    const-string v2, "30"

    .line 77
    invoke-virtual {v7, v0, v1, v2}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v3

    const/high16 v4, 0x40a00000    # 5.0f

    const/high16 v5, 0x41600000    # 14.0f

    const/high16 v6, 0x41c80000    # 25.0f

    const/high16 v8, 0x41f00000    # 30.0f

    const/high16 v9, 0x42340000    # 45.0f

    const/4 v10, 0x0

    move-object v0, v7

    move v7, v8

    move v8, v9

    move v9, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    goto/16 :goto_322

    :cond_ed
    if-gt v1, v5, :cond_129

    .line 82
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x41a80000    # 21.0f

    const/high16 v4, 0x420c0000    # 35.0f

    const/high16 v5, 0x42200000    # 40.0f

    const/high16 v6, 0x42340000    # 45.0f

    move-object v0, v7

    invoke-virtual/range {v0 .. v6}, Lcom/chipsea/view/WeightParamProgressView;->setProgress4(FFFFFF)V

    const-string v0, "35"

    const-string v1, "40"

    .line 83
    invoke-virtual {v7, v9, v0, v1}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v3

    const/high16 v4, 0x40a00000    # 5.0f

    const/high16 v5, 0x41a80000    # 21.0f

    const/high16 v6, 0x420c0000    # 35.0f

    const/high16 v8, 0x42200000    # 40.0f

    const/high16 v9, 0x42340000    # 45.0f

    const/4 v10, 0x0

    move-object v0, v7

    move v7, v8

    move v8, v9

    move v9, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    goto/16 :goto_322

    :cond_129
    if-gt v1, v4, :cond_165

    .line 86
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x41b00000    # 22.0f

    const/high16 v4, 0x42100000    # 36.0f

    const/high16 v5, 0x42240000    # 41.0f

    const/high16 v6, 0x42340000    # 45.0f

    move-object v0, v7

    invoke-virtual/range {v0 .. v6}, Lcom/chipsea/view/WeightParamProgressView;->setProgress4(FFFFFF)V

    const-string v0, "36"

    const-string v1, "41"

    .line 87
    invoke-virtual {v7, v11, v0, v1}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v3

    const/high16 v4, 0x40a00000    # 5.0f

    const/high16 v5, 0x41b00000    # 22.0f

    const/high16 v6, 0x42100000    # 36.0f

    const/high16 v8, 0x42240000    # 41.0f

    const/high16 v9, 0x42340000    # 45.0f

    const/4 v10, 0x0

    move-object v0, v7

    move v7, v8

    move v8, v9

    move v9, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    goto/16 :goto_322

    .line 90
    :cond_165
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x41b80000    # 23.0f

    const/high16 v4, 0x42140000    # 37.0f

    const/high16 v5, 0x42280000    # 42.0f

    const/high16 v6, 0x42340000    # 45.0f

    move-object v0, v7

    invoke-virtual/range {v0 .. v6}, Lcom/chipsea/view/WeightParamProgressView;->setProgress4(FFFFFF)V

    const-string v0, "37"

    const-string v1, "42"

    .line 91
    invoke-virtual {v7, v10, v0, v1}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v3

    const/high16 v4, 0x40a00000    # 5.0f

    const/high16 v5, 0x41b80000    # 23.0f

    const/high16 v6, 0x42140000    # 37.0f

    const/high16 v8, 0x42280000    # 42.0f

    const/high16 v9, 0x42340000    # 45.0f

    const/4 v10, 0x0

    move-object v0, v7

    move v7, v8

    move v8, v9

    move v9, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    goto/16 :goto_322

    .line 96
    :cond_19f
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_265

    const-string v9, "24.9"

    if-gt v1, v5, :cond_1e7

    .line 98
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x41000000    # 8.0f

    const v4, 0x419f3333    # 19.9f

    const v5, 0x41c73333    # 24.9f

    const/high16 v6, 0x42340000    # 45.0f

    move-object v0, v7

    invoke-virtual/range {v0 .. v6}, Lcom/chipsea/view/WeightParamProgressView;->setProgress4(FFFFFF)V

    const-string v0, "8"

    const-string v1, "19.9"

    .line 99
    invoke-virtual {v7, v0, v1, v9}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v3

    const/high16 v4, 0x40a00000    # 5.0f

    const/high16 v5, 0x41000000    # 8.0f

    const v6, 0x419f3333    # 19.9f

    const v8, 0x41c73333    # 24.9f

    const/high16 v9, 0x42340000    # 45.0f

    const/4 v10, 0x0

    move-object v0, v7

    move v7, v8

    move v8, v9

    move v9, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    goto/16 :goto_322

    :cond_1e7
    if-gt v1, v4, :cond_227

    .line 102
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x41300000    # 11.0f

    const v4, 0x41af3333    # 21.9f

    const v5, 0x41df3333    # 27.9f

    const/high16 v6, 0x42340000    # 45.0f

    move-object v0, v7

    invoke-virtual/range {v0 .. v6}, Lcom/chipsea/view/WeightParamProgressView;->setProgress4(FFFFFF)V

    const-string v0, "21.9"

    const-string v1, "27.9"

    .line 103
    invoke-virtual {v7, v8, v0, v1}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v3

    const/high16 v4, 0x40a00000    # 5.0f

    const/high16 v5, 0x41300000    # 11.0f

    const v6, 0x41af3333    # 21.9f

    const v8, 0x41df3333    # 27.9f

    const/high16 v9, 0x42340000    # 45.0f

    const/4 v10, 0x0

    move-object v0, v7

    move v7, v8

    move v8, v9

    move v9, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    goto/16 :goto_322

    .line 106
    :cond_227
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x41500000    # 13.0f

    const v4, 0x41c73333    # 24.9f

    const v5, 0x41ef3333    # 29.9f

    const/high16 v6, 0x42340000    # 45.0f

    move-object v0, v7

    invoke-virtual/range {v0 .. v6}, Lcom/chipsea/view/WeightParamProgressView;->setProgress4(FFFFFF)V

    const-string v0, "13"

    const-string v1, "29.9"

    .line 107
    invoke-virtual {v7, v0, v9, v1}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v3

    const/high16 v4, 0x40a00000    # 5.0f

    const/high16 v5, 0x41500000    # 13.0f

    const v6, 0x41c73333    # 24.9f

    const v8, 0x41ef3333    # 29.9f

    const/high16 v9, 0x42340000    # 45.0f

    const/4 v10, 0x0

    move-object v0, v7

    move v7, v8

    move v8, v9

    move v9, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    goto/16 :goto_322

    :cond_265
    if-gt v1, v5, :cond_2a5

    .line 112
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x41a80000    # 21.0f

    const v4, 0x4203999a    # 32.9f

    const v5, 0x421b999a    # 38.9f

    const/high16 v6, 0x42340000    # 45.0f

    move-object v0, v7

    invoke-virtual/range {v0 .. v6}, Lcom/chipsea/view/WeightParamProgressView;->setProgress4(FFFFFF)V

    const-string v0, "32.9"

    const-string v1, "38.9"

    .line 113
    invoke-virtual {v7, v9, v0, v1}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v3

    const/high16 v4, 0x40a00000    # 5.0f

    const/high16 v5, 0x41a80000    # 21.0f

    const v6, 0x4203999a    # 32.9f

    const v8, 0x421b999a    # 38.9f

    const/high16 v9, 0x42340000    # 45.0f

    const/4 v10, 0x0

    move-object v0, v7

    move v7, v8

    move v8, v9

    move v9, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    goto/16 :goto_322

    :cond_2a5
    if-gt v1, v4, :cond_2e4

    .line 116
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x41b80000    # 23.0f

    const v4, 0x4207999a    # 33.9f

    const v5, 0x421f999a    # 39.9f

    const/high16 v6, 0x42340000    # 45.0f

    move-object v0, v7

    invoke-virtual/range {v0 .. v6}, Lcom/chipsea/view/WeightParamProgressView;->setProgress4(FFFFFF)V

    const-string v0, "33.9"

    const-string v1, "39.9"

    .line 117
    invoke-virtual {v7, v10, v0, v1}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v3

    const/high16 v4, 0x40a00000    # 5.0f

    const/high16 v5, 0x41b80000    # 23.0f

    const v6, 0x4207999a    # 33.9f

    const v8, 0x421f999a    # 39.9f

    const/high16 v9, 0x42340000    # 45.0f

    const/4 v10, 0x0

    move-object v0, v7

    move v7, v8

    move v8, v9

    move v9, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    goto :goto_322

    .line 120
    :cond_2e4
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x41c00000    # 24.0f

    const v4, 0x420f999a    # 35.9f

    const v5, 0x4227999a    # 41.9f

    const/high16 v6, 0x42340000    # 45.0f

    move-object v0, v7

    invoke-virtual/range {v0 .. v6}, Lcom/chipsea/view/WeightParamProgressView;->setProgress4(FFFFFF)V

    const-string v0, "24"

    const-string v1, "35.9"

    const-string v2, "41.9"

    .line 121
    invoke-virtual {v7, v0, v1, v2}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v3

    const/high16 v4, 0x40a00000    # 5.0f

    const/high16 v5, 0x41c00000    # 24.0f

    const v6, 0x420f999a    # 35.9f

    const v8, 0x4227999a    # 41.9f

    const/high16 v9, 0x42340000    # 45.0f

    const/4 v10, 0x0

    move-object v0, v7

    move v7, v8

    move v8, v9

    move v9, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    :goto_322
    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 3

    .line 24
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 25
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

    .line 26
    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getRoleDataInfo()Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    .line 27
    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getRoleInfo()Lcom/chipsea/mode/RoleInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    .line 29
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->changeData()V

    return-void
.end method

.method public toChangeData(Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 2

    .line 50
    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    .line 51
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;->changeData()V

    return-void
.end method
