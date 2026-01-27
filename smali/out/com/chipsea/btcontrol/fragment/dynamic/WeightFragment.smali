.class public Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;
.super Landroidx/fragment/app/Fragment;
.source "WeightFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;
    }
.end annotation


# instance fields
.field private instance:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

.field private mRoleInfo:Lcom/chipsea/mode/RoleInfo;

.field private mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

.field private mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;

.field private mcurDataInfo:Lcom/chipsea/mode/RoleDataInfo;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method private initValue()V
    .registers 2

    .line 56
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->instance:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->getCurDataInfo()Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mcurDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    .line 57
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->instance:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->getCurRoleInfo()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    .line 58
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->setCompareValue()V

    .line 59
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->setGoalValue()V

    return-void
.end method

.method private setCompareValue()V
    .registers 9

    .line 74
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mcurDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    if-nez v0, :cond_5

    return-void

    .line 76
    :cond_5
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;->weightUnit:Lcom/chipsea/view/text/CustomTextView;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportWeight:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {v5}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v5

    invoke-virtual {p0, v5}, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 78
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mcurDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/chipsea/code/util/TimeUtil;->minusDay(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 79
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getCreate_time()Ljava/lang/String;

    move-result-object v1

    .line 80
    invoke-static {v0, v1}, Lcom/chipsea/code/util/TimeUtil;->compareTime(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-gtz v7, :cond_41

    move-object v0, v1

    .line 85
    :cond_41
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1}, Lcom/chipsea/code/db/RoleDataDayDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDayDBUtil;

    move-result-object v1

    iget-object v3, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mcurDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    .line 86
    invoke-virtual {v3}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v3

    .line 85
    invoke-virtual {v1, v0, v3}, Lcom/chipsea/code/db/RoleDataDayDBUtil;->findLastRoleDataByTimeAndRoleId(Ljava/lang/String;I)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v0

    if-eqz v0, :cond_122

    .line 89
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mcurDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v1

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v0

    sub-float/2addr v1, v0

    .line 90
    new-instance v0, Ljava/math/BigDecimal;

    float-to-double v3, v1

    invoke-direct {v0, v3, v4}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 v1, 0x4

    .line 91
    invoke-virtual {v0, v2, v1}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigDecimal;->floatValue()F

    move-result v0

    const/4 v1, 0x5

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const-string v5, ""

    cmpl-float v6, v0, v4

    if-ltz v6, :cond_c6

    .line 93
    invoke-static {v0, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    const-string v6, "+"

    if-gez v3, :cond_a7

    invoke-static {v0, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-lez v3, :cond_a7

    .line 94
    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;

    iget-object v2, v2, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;->weightValue:Lcom/chipsea/view/text/CustomTextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    .line 95
    invoke-virtual {v4, v0, v5, v1}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 94
    invoke-virtual {v2, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_12b

    .line 97
    :cond_a7
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;->weightValue:Lcom/chipsea/view/text/CustomTextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    .line 98
    invoke-virtual {v4, v0, v5, v2}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 97
    invoke-virtual {v1, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_12b

    .line 101
    :cond_c6
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v6

    invoke-static {v6, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    const-string v6, "-"

    if-gez v3, :cond_ff

    .line 102
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v3

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-lez v3, :cond_ff

    .line 103
    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;

    iget-object v2, v2, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;->weightValue:Lcom/chipsea/view/text/CustomTextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    .line 104
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-virtual {v4, v0, v5, v1}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 103
    invoke-virtual {v2, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_12b

    .line 106
    :cond_ff
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;->weightValue:Lcom/chipsea/view/text/CustomTextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    .line 107
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-virtual {v4, v0, v5, v2}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 106
    invoke-virtual {v1, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_12b

    .line 111
    :cond_122
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;->weightValue:Lcom/chipsea/view/text/CustomTextView;

    const-string v1, "- -"

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    :goto_12b
    return-void
.end method

.method private setGoalValue()V
    .registers 8

    .line 119
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mcurDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    if-nez v0, :cond_5

    return-void

    .line 122
    :cond_5
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/db/RoleDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDBUtil;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mcurDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    .line 123
    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v1

    .line 122
    invoke-virtual {v0, v1}, Lcom/chipsea/code/db/RoleDBUtil;->findRoleById(I)Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    .line 124
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;->goalUnit:Lcom/chipsea/view/text/CustomTextView;

    sget v2, Lcom/leaone/btcontrol/main/R$string;->dynamicCompareGoal:I

    invoke-virtual {p0, v2}, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    iget-object v6, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {v6}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v6

    invoke-virtual {p0, v6}, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->getString(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-static {v2, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 125
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mcurDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_12d

    .line 126
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getWeight_goal()F

    move-result v1

    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-nez v1, :cond_51

    goto/16 :goto_12d

    .line 130
    :cond_51
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mcurDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v1

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getWeight_goal()F

    move-result v0

    sub-float/2addr v1, v0

    .line 131
    new-instance v0, Ljava/math/BigDecimal;

    float-to-double v4, v1

    invoke-direct {v0, v4, v5}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 v1, 0x4

    .line 132
    invoke-virtual {v0, v3, v1}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigDecimal;->floatValue()F

    move-result v0

    const/4 v1, 0x5

    const/high16 v4, 0x3f800000    # 1.0f

    const-string v5, ""

    cmpl-float v6, v0, v2

    if-ltz v6, :cond_d1

    .line 134
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v6

    invoke-static {v6, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v4

    const-string v6, "+"

    if-gez v4, :cond_ae

    .line 135
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static {v4, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v2

    if-lez v2, :cond_ae

    .line 136
    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;

    iget-object v2, v2, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;->goalValue:Lcom/chipsea/view/text/CustomTextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    .line 138
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-virtual {v4, v0, v5, v1}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 137
    invoke-virtual {v2, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_136

    .line 140
    :cond_ae
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;->goalValue:Lcom/chipsea/view/text/CustomTextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    .line 142
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-virtual {v4, v0, v5, v3}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 141
    invoke-virtual {v1, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_136

    .line 145
    :cond_d1
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v6

    invoke-static {v6, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v4

    const-string v6, "-"

    if-gez v4, :cond_10a

    .line 146
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static {v4, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v2

    if-lez v2, :cond_10a

    .line 147
    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;

    iget-object v2, v2, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;->goalValue:Lcom/chipsea/view/text/CustomTextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    .line 149
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-virtual {v4, v0, v5, v1}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 148
    invoke-virtual {v2, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_136

    .line 151
    :cond_10a
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;->goalValue:Lcom/chipsea/view/text/CustomTextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    .line 153
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-virtual {v4, v0, v5, v3}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 152
    invoke-virtual {v1, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_136

    .line 127
    :cond_12d
    :goto_12d
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;->goalValue:Lcom/chipsea/view/text/CustomTextView;

    const-string v1, "- -"

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    :goto_136
    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5

    .line 37
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    check-cast p3, Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    iput-object p3, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->instance:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    .line 38
    sget p3, Lcom/leaone/btcontrol/main/R$layout;->fragment_weigher_report:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 40
    new-instance p2, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p3}, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;-><init>(Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$1;)V

    iput-object p2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;

    .line 41
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-static {p2}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object p2

    iput-object p2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    .line 42
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;

    sget p3, Lcom/leaone/btcontrol/main/R$id;->weight_unit:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/chipsea/view/text/CustomTextView;

    iput-object p3, p2, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;->weightUnit:Lcom/chipsea/view/text/CustomTextView;

    .line 43
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;

    sget p3, Lcom/leaone/btcontrol/main/R$id;->weight_value:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/chipsea/view/text/CustomTextView;

    iput-object p3, p2, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;->weightValue:Lcom/chipsea/view/text/CustomTextView;

    .line 44
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;

    sget p3, Lcom/leaone/btcontrol/main/R$id;->goal_unit:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/chipsea/view/text/CustomTextView;

    iput-object p3, p2, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;->goalUnit:Lcom/chipsea/view/text/CustomTextView;

    .line 45
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;

    sget p3, Lcom/leaone/btcontrol/main/R$id;->goal_value:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/chipsea/view/text/CustomTextView;

    iput-object p3, p2, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;->goalValue:Lcom/chipsea/view/text/CustomTextView;

    return-object p1
.end method

.method public onHiddenChanged(Z)V
    .registers 2

    .line 64
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onHiddenChanged(Z)V

    if-nez p1, :cond_8

    .line 66
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->initValue()V

    :cond_8
    return-void
.end method

.method public onResume()V
    .registers 1

    .line 51
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 52
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;->initValue()V

    return-void
.end method
