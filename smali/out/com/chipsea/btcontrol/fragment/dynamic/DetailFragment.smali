.class public Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;
.super Landroidx/fragment/app/Fragment;
.source "DetailFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;
    }
.end annotation


# instance fields
.field private mHolder:Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method protected getProgressView()Lcom/chipsea/view/WeightParamProgressView;
    .registers 2

    .line 71
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->mHolder:Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;->standardProgress:Lcom/chipsea/view/WeightParamProgressView;

    return-object v0
.end method

.method protected getUnit()Ljava/lang/String;
    .registers 2

    .line 61
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v0

    .line 62
    invoke-virtual {v0}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v0

    .line 61
    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getUnitWeight(FLjava/lang/String;B)Ljava/lang/String;
    .registers 5

    .line 52
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 7

    .line 30
    sget p3, Lcom/leaone/btcontrol/main/R$layout;->fragment_detail:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 31
    new-instance p2, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p3}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;-><init>(Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$1;)V

    iput-object p2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->mHolder:Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;

    .line 32
    sget p3, Lcom/leaone/btcontrol/main/R$id;->detail_standard_progress:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/chipsea/view/WeightParamProgressView;

    iput-object p3, p2, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;->standardProgress:Lcom/chipsea/view/WeightParamProgressView;

    .line 33
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->mHolder:Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;

    sget p3, Lcom/leaone/btcontrol/main/R$id;->detail_name:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p2, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;->detailName:Landroid/widget/TextView;

    .line 34
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->mHolder:Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;

    sget p3, Lcom/leaone/btcontrol/main/R$id;->detail_name_explain:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p2, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;->detailNameExplain:Landroid/widget/TextView;

    .line 36
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const/4 p3, 0x1

    new-array v1, p3, [Landroid/widget/TextView;

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->mHolder:Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;

    iget-object v2, v2, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;->detailNameExplain:Landroid/widget/TextView;

    aput-object v2, v1, v0

    invoke-static {p2, v1}, Lcom/chipsea/btcontrol/newversion/utils/FontUtils;->setTextTypeFace(Landroid/content/Context;[Landroid/widget/TextView;)V

    .line 37
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    new-array p3, p3, [Landroid/widget/TextView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->mHolder:Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;->detailName:Landroid/widget/TextView;

    aput-object v1, p3, v0

    invoke-static {p2, p3}, Lcom/chipsea/btcontrol/newversion/utils/FontUtils;->setNumTypeFace(Landroid/content/Context;[Landroid/widget/TextView;)V

    return-object p1
.end method

.method protected setDataName(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 89
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->mHolder:Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;->detailName:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 90
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->mHolder:Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;->detailNameExplain:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setEmpryView()V
    .registers 3

    .line 43
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;->mHolder:Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;->standardProgress:Lcom/chipsea/view/WeightParamProgressView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/chipsea/view/WeightParamProgressView;->setPosinVisibility(I)V

    return-void
.end method

.method protected setTipState(ILjava/lang/String;)V
    .registers 3

    return-void
.end method
