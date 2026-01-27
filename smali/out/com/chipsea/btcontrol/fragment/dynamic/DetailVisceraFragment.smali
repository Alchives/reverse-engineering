.class public Lcom/chipsea/btcontrol/fragment/dynamic/DetailVisceraFragment;
.super Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;
.source "DetailVisceraFragment.java"


# instance fields
.field private dataInfo:Lcom/chipsea/mode/RoleDataInfo;

.field private leve:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;-><init>()V

    return-void
.end method

.method private initProgressState()V
    .registers 12

    .line 39
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailVisceraFragment;->getProgressView()Lcom/chipsea/view/WeightParamProgressView;

    move-result-object v7

    .line 40
    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->progress4:I

    invoke-virtual {v7, v0}, Lcom/chipsea/view/WeightParamProgressView;->setProgressBackgound(I)V

    .line 41
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailVisceraFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getViscera()F

    move-result v1

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x41100000    # 9.0f

    const/high16 v5, 0x41600000    # 14.0f

    const/high16 v6, 0x41f00000    # 30.0f

    move-object v0, v7

    invoke-virtual/range {v0 .. v6}, Lcom/chipsea/view/WeightParamProgressView;->setProgress4(FFFFFF)V

    const-string v0, "1"

    const-string v1, "9"

    const-string v2, "14"

    .line 42
    invoke-virtual {v7, v0, v1, v2}, Lcom/chipsea/view/WeightParamProgressView;->setPercent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailVisceraFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailVisceraFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getViscera()F

    move-result v3

    const/4 v2, 0x4

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x41100000    # 9.0f

    const/high16 v8, 0x41600000    # 14.0f

    const/high16 v9, 0x41f00000    # 30.0f

    const/4 v10, 0x0

    move-object v0, v7

    move v7, v8

    move v8, v9

    move v9, v10

    invoke-virtual/range {v0 .. v9}, Lcom/chipsea/view/WeightParamProgressView;->setValueText(Landroid/content/Context;IFFFFFFF)V

    return-void
.end method


# virtual methods
.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 3

    .line 21
    invoke-super {p0, p1, p2}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 22
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailVisceraFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

    .line 23
    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getRoleDataInfo()Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailVisceraFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    if-nez p1, :cond_12

    return-void

    .line 27
    :cond_12
    invoke-static {p1}, Lcom/chipsea/code/util/StandardUtil;->getVisceraLevel(Lcom/chipsea/mode/RoleDataInfo;)I

    move-result p1

    iput p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailVisceraFragment;->leve:I

    .line 28
    sget p1, Lcom/leaone/btcontrol/main/R$string;->detailViscera:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailVisceraFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    sget p2, Lcom/leaone/btcontrol/main/R$string;->reportVisceraTip:I

    .line 29
    invoke-virtual {p0, p2}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailVisceraFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 28
    invoke-virtual {p0, p1, p2}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailVisceraFragment;->setDataName(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailVisceraFragment;->initProgressState()V

    .line 33
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailVisceraFragment;->dataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getViscera()F

    move-result p1

    const/4 p2, 0x0

    cmpg-float p1, p1, p2

    if-gtz p1, :cond_38

    .line 34
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailVisceraFragment;->setEmpryView()V

    :cond_38
    return-void
.end method
