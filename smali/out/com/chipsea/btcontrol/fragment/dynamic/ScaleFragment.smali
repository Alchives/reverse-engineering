.class public Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;
.super Landroidx/fragment/app/Fragment;
.source "ScaleFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;
    }
.end annotation


# instance fields
.field private instance:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

.field private mDataEngine:Lcom/chipsea/code/engine/DataEngine;

.field private mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;

.field private mcurDataInfo:Lcom/chipsea/mode/RoleDataInfo;

.field private mcurRoleInfo:Lcom/chipsea/mode/RoleInfo;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method private initValue()V
    .registers 2

    .line 66
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->instance:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->getCurDataInfo()Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mcurDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    .line 67
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->instance:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->getCurRoleInfo()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mcurRoleInfo:Lcom/chipsea/mode/RoleInfo;

    .line 68
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->setCodeAndTip()V

    return-void
.end method

.method private setCodeAndTip()V
    .registers 11

    .line 76
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mcurDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mcurRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/code/engine/DataEngine;->calculateCode(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)I

    move-result v0

    .line 77
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;->fateValue:Lcom/chipsea/view/text/CustomTextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 79
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 80
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 81
    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    iget-object v5, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mcurDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    iget-object v6, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mcurRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v4, v5, v6, v1, v2}, Lcom/chipsea/code/engine/DataEngine;->calculateReachAndUnReach(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 82
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 83
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    .line 84
    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->instance:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    invoke-static {v4}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object v4

    invoke-virtual {v4}, Lcom/chipsea/code/util/LanguageUIUtil;->isTurkey()Z

    move-result v4

    const/16 v5, 0x1e

    if-eqz v4, :cond_65

    .line 85
    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;

    iget-object v4, v4, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;->unReachCount:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v4, v5}, Lcom/chipsea/view/text/CustomTextView;->setTextSize(I)V

    .line 86
    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;

    iget-object v4, v4, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;->reachCount:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v4, v5}, Lcom/chipsea/view/text/CustomTextView;->setTextSize(I)V

    .line 87
    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;

    iget-object v4, v4, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;->tip:Lcom/chipsea/view/text/CustomTextView;

    const/16 v5, 0x1c

    invoke-virtual {v4, v5}, Lcom/chipsea/view/text/CustomTextView;->setTextSize(I)V

    goto :goto_7c

    .line 89
    :cond_65
    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;

    iget-object v4, v4, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;->unReachCount:Lcom/chipsea/view/text/CustomTextView;

    const/16 v6, 0x20

    invoke-virtual {v4, v6}, Lcom/chipsea/view/text/CustomTextView;->setTextSize(I)V

    .line 90
    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;

    iget-object v4, v4, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;->reachCount:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v4, v6}, Lcom/chipsea/view/text/CustomTextView;->setTextSize(I)V

    .line 91
    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;

    iget-object v4, v4, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;->tip:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v4, v5}, Lcom/chipsea/view/text/CustomTextView;->setTextSize(I)V

    .line 94
    :goto_7c
    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;

    iget-object v4, v4, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;->unReachCount:Lcom/chipsea/view/text/CustomTextView;

    sget v5, Lcom/leaone/btcontrol/main/R$string;->reportUnreach:I

    invoke-virtual {p0, v5}, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Object;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    aput-object v8, v7, v9

    invoke-static {v5, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 95
    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;

    iget-object v4, v4, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;->reachCount:Lcom/chipsea/view/text/CustomTextView;

    sget v5, Lcom/leaone/btcontrol/main/R$string;->reportreach:I

    invoke-virtual {p0, v5}, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-array v7, v6, [Ljava/lang/Object;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v7, v9

    invoke-static {v5, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    if-nez v2, :cond_d6

    .line 97
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;->tip:Lcom/chipsea/view/text/CustomTextView;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportStandard4:I

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    goto :goto_13e

    :cond_d6
    const/16 v3, 0x3c

    const/4 v4, 0x2

    if-ge v0, v3, :cond_fb

    .line 100
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;->tip:Lcom/chipsea/view/text/CustomTextView;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->reportStandard1:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v6

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_13e

    :cond_fb
    const/16 v3, 0x4b

    if-ge v0, v3, :cond_11f

    .line 102
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;->tip:Lcom/chipsea/view/text/CustomTextView;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->reportStandard2:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v6

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_13e

    .line 104
    :cond_11f
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;->tip:Lcom/chipsea/view/text/CustomTextView;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->reportStandard3:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v6

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    :goto_13e
    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5

    .line 37
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    check-cast p3, Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    iput-object p3, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->instance:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    .line 38
    invoke-static {p3}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p3

    iput-object p3, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    .line 39
    sget p3, Lcom/leaone/btcontrol/main/R$layout;->fragment_scale_report:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 40
    new-instance p2, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p3}, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;-><init>(Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$1;)V

    iput-object p2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;

    .line 41
    sget p3, Lcom/leaone/btcontrol/main/R$id;->fate_value:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/chipsea/view/text/CustomTextView;

    iput-object p3, p2, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;->fateValue:Lcom/chipsea/view/text/CustomTextView;

    .line 42
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;

    sget p3, Lcom/leaone/btcontrol/main/R$id;->fate_unreach_count:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/chipsea/view/text/CustomTextView;

    iput-object p3, p2, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;->unReachCount:Lcom/chipsea/view/text/CustomTextView;

    .line 43
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;

    sget p3, Lcom/leaone/btcontrol/main/R$id;->fate_reach_count:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/chipsea/view/text/CustomTextView;

    iput-object p3, p2, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;->reachCount:Lcom/chipsea/view/text/CustomTextView;

    .line 44
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;

    sget p3, Lcom/leaone/btcontrol/main/R$id;->fate_tip:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/chipsea/view/text/CustomTextView;

    iput-object p3, p2, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;->tip:Lcom/chipsea/view/text/CustomTextView;

    return-object p1
.end method

.method public onHiddenChanged(Z)V
    .registers 2

    .line 56
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onHiddenChanged(Z)V

    if-nez p1, :cond_8

    .line 58
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->initValue()V

    :cond_8
    return-void
.end method

.method public onResume()V
    .registers 1

    .line 50
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 51
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;->initValue()V

    return-void
.end method
