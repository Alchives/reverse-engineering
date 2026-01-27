.class public Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;
.super Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;
.source "DetailProteinFragment.java"


# instance fields
.field private dataInfo:Lcom/chipsea/mode/RoleDataInfo;

.field instance:Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

.field private leve:I

.field private roleInfo:Lcom/chipsea/mode/RoleInfo;

.field private value:F


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;-><init>()V

    return-void
.end method

.method private initProgressState()V
    .registers 12

    .line 43
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;->getProgressView()Lcom/chipsea/view/WeightParamProgressView;

    move-result-object v6

    .line 44
    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->progress3:I

    invoke-virtual {v6, v0}, Lcom/chipsea/view/WeightParamProgressView;->setProgressBackgound(I)V

    .line 45
    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportLow:I

    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportStandard:I

    sget v2, Lcom/leaone/btcontrol/main/R$string;->reportHigh:I

    invoke-virtual {v6, v0, v1, v2}, Lcom/chipsea/view/WeightParamProgressView;->setStandardName(III)V

    const-string v0, "16"

    const-string v1, "20"

    .line 46
    invoke-virtual {v6, v0, v1}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    iget v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;->value:F

    const/high16 v2, 0x41200000    # 10.0f

    const/high16 v3, 0x41800000    # 16.0f

    const/high16 v4, 0x41a00000    # 20.0f

    const/high16 v5, 0x41f00000    # 30.0f

    move-object v0, v6

    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/view/WeightParamProgressView;->setProgress3(FFFFF)V

    .line 48
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    iget v3, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;->value:F

    const/4 v2, 0x3

    const/high16 v4, 0x41200000    # 10.0f

    const/high16 v5, 0x41800000    # 16.0f

    const/high16 v7, 0x41a00000    # 20.0f

    const/high16 v8, 0x41f00000    # 30.0f

    const/4 v9, 0x0

    const/4 v10, 0x0

    move v6, v7

    move v7, v8

    move v8, v9

    move v9, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 3

    .line 24
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 25
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

    .line 26
    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getRoleDataInfo()Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    .line 27
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getRoleInfo()Lcom/chipsea/mode/RoleInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    .line 28
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    if-nez p1, :cond_1e

    return-void

    .line 31
    :cond_1e
    invoke-static {p1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->judgeRlAndBw(Lcom/chipsea/mode/RoleDataInfo;)Z

    move-result p1

    if-eqz p1, :cond_2d

    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-static {p1, v0}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getProtein(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)F

    move-result p1

    goto :goto_37

    :cond_2d
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getAxungeProteinItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/mode/DetailDataItemInfo;->getValue()F

    move-result p1

    :goto_37
    iput p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;->value:F

    .line 32
    invoke-static {p1}, Lcom/chipsea/code/util/StandardUtil;->getProteinLevel(F)I

    move-result p1

    iput p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;->leve:I

    .line 33
    sget p1, Lcom/leaone/btcontrol/main/R$string;->detailProtein:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportProteinTip:I

    .line 34
    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 33
    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;->setDataName(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;->initProgressState()V

    .line 37
    iget p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;->value:F

    const/4 v0, 0x0

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_5b

    .line 38
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;->setEmpryView()V

    :cond_5b
    return-void
.end method
