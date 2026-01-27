.class public Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;
.super Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;
.source "DetailBmiFragment.java"


# instance fields
.field private dataInfo:Lcom/chipsea/mode/RoleDataInfo;

.field private leve:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 12

    .line 20
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 21
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

    .line 22
    invoke-virtual {v1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getRoleDataInfo()Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    if-nez p1, :cond_13

    return-void

    .line 26
    :cond_13
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/chipsea/code/util/StandardUtil;->getBmiLevel(Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;->leve:I

    .line 27
    sget p1, Lcom/leaone/btcontrol/main/R$string;->detailBmi:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportBMITip:I

    .line 28
    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 27
    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;->setDataName(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;->getProgressView()Lcom/chipsea/view/WeightParamProgressView;

    move-result-object v0

    .line 32
    sget p1, Lcom/leaone/btcontrol/main/R$mipmap;->progress4:I

    invoke-virtual {v0, p1}, Lcom/chipsea/view/WeightParamProgressView;->setProgressBackgound(I)V

    .line 35
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result p1

    const-string v9, "18.5"

    if-eqz p1, :cond_6d

    .line 36
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v3

    const/high16 v4, 0x41600000    # 14.0f

    const/high16 v5, 0x41940000    # 18.5f

    const v6, 0x41bf3333    # 23.9f

    const/high16 v7, 0x41e00000    # 28.0f

    const/high16 v8, 0x42200000    # 40.0f

    move-object v2, v0

    invoke-virtual/range {v2 .. v8}, Lcom/chipsea/view/WeightParamProgressView;->setProgress4(FFFFFF)V

    const-string p1, "23.9"

    const-string v2, "28"

    .line 37
    invoke-virtual {v0, v9, p1, v2}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x4

    .line 38
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v3

    const/4 v9, 0x0

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    goto :goto_93

    .line 40
    :cond_6d
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v3

    const/high16 v4, 0x41600000    # 14.0f

    const/high16 v5, 0x41940000    # 18.5f

    const/high16 v6, 0x41c80000    # 25.0f

    const/high16 v7, 0x41f00000    # 30.0f

    const/high16 v8, 0x42200000    # 40.0f

    move-object v2, v0

    invoke-virtual/range {v2 .. v8}, Lcom/chipsea/view/WeightParamProgressView;->setProgress4(FFFFFF)V

    const-string p1, "25"

    const-string v2, "30"

    .line 41
    invoke-virtual {v0, v9, p1, v2}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x4

    .line 42
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v3

    const/4 v9, 0x0

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    :goto_93
    return-void
.end method
