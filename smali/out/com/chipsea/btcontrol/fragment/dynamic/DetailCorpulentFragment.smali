.class public Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;
.super Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;
.source "DetailCorpulentFragment.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "DetailCorpulentFragment"


# instance fields
.field private dataInfo:Lcom/chipsea/mode/RoleDataInfo;

.field instance:Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

.field private leve:I

.field private roleInfo:Lcom/chipsea/mode/RoleInfo;

.field private value:F


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;-><init>()V

    return-void
.end method

.method private initProgressState()V
    .registers 12

    .line 54
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;->getProgressView()Lcom/chipsea/view/WeightParamProgressView;

    move-result-object v8

    .line 55
    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->progress5:I

    invoke-virtual {v8, v0}, Lcom/chipsea/view/WeightParamProgressView;->setProgressBackgound(I)V

    .line 56
    sget v1, Lcom/leaone/btcontrol/main/R$string;->corState1:I

    sget v2, Lcom/leaone/btcontrol/main/R$string;->corState2:I

    sget v3, Lcom/leaone/btcontrol/main/R$string;->corState3:I

    sget v4, Lcom/leaone/btcontrol/main/R$string;->corState4:I

    sget v5, Lcom/leaone/btcontrol/main/R$string;->corState5:I

    move-object v0, v8

    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/view/WeightParamProgressView;->setStandardName(IIIII)V

    const-string v0, "10"

    const-string v1, "20"

    const-string v2, "30"

    const-string v3, "50"

    .line 57
    invoke-virtual {v8, v0, v1, v2, v3}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    iget v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;->value:F

    const/high16 v2, -0x3ee00000    # -10.0f

    const/high16 v3, 0x41200000    # 10.0f

    const/high16 v4, 0x41a00000    # 20.0f

    const/high16 v5, 0x41f00000    # 30.0f

    const/high16 v6, 0x42480000    # 50.0f

    const/high16 v7, 0x428c0000    # 70.0f

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Lcom/chipsea/view/WeightParamProgressView;->setProgress5(FFFFFFF)V

    .line 59
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

    iget v3, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;->value:F

    const/4 v2, 0x5

    const/high16 v4, -0x3ee00000    # -10.0f

    const/high16 v5, 0x41200000    # 10.0f

    const/high16 v6, 0x41a00000    # 20.0f

    const/high16 v7, 0x41f00000    # 30.0f

    const/high16 v9, 0x42480000    # 50.0f

    const/high16 v10, 0x428c0000    # 70.0f

    move v8, v9

    move v9, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 6

    .line 27
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 28
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

    .line 29
    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getRoleDataInfo()Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    .line 30
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getRoleInfo()Lcom/chipsea/mode/RoleInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    .line 31
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    if-nez v0, :cond_1e

    return-void

    .line 34
    :cond_1e
    invoke-static {p1, v0}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalHeight(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result p1

    .line 35
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalSex(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)Ljava/lang/String;

    move-result-object v0

    .line 36
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-static {v1, v2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalAge(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result v1

    const-string v2, "\u5973"

    .line 37
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    int-to-byte v0, v0

    .line 38
    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    int-to-float p1, p1

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v3

    invoke-static {v2, p1, v3, v0, v1}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->calOD(Lcom/chipsea/mode/RoleDataInfo;FFBI)F

    move-result p1

    iput p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;->value:F

    .line 42
    invoke-static {p1}, Lcom/chipsea/code/util/StandardUtil;->getCorpulentLevel(F)I

    move-result p1

    iput p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;->leve:I

    .line 43
    sget p1, Lcom/leaone/btcontrol/main/R$string;->detailCorpulent:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportCorpulentTip:I

    .line 44
    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 43
    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;->setDataName(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;->initProgressState()V

    return-void
.end method
