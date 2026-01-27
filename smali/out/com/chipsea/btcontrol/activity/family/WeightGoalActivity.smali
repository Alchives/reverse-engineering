.class public Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;
.super Lcom/chipsea/btcontrol/activity/CommonActivity;
.source "WeightGoalActivity.java"

# interfaces
.implements Lcom/chipsea/view/ruler/RulerWheel$OnWheelScrollListener;
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;
    }
.end annotation


# instance fields
.field private mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

.field private mRoleInfo:Lcom/chipsea/mode/RoleInfo;

.field private mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

.field private mViewHolder:Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;-><init>()V

    return-void
.end method

.method private initValue()V
    .registers 14

    .line 57
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    sget-object v1, Lcom/chipsea/mode/RoleInfo;->ROLE_KEY:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RoleInfo;

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    .line 59
    invoke-static {p0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/chipsea/code/util/StandardUtil;->getWeightStandard(F)[F

    move-result-object v0

    .line 61
    new-instance v1, Ljava/text/DecimalFormatSymbols;

    invoke-direct {v1}, Ljava/text/DecimalFormatSymbols;-><init>()V

    const/16 v2, 0x2e

    .line 62
    invoke-virtual {v1, v2}, Ljava/text/DecimalFormatSymbols;->setDecimalSeparator(C)V

    .line 63
    new-instance v2, Ljava/text/DecimalFormat;

    const-string v3, "##0.0"

    invoke-direct {v2, v3, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    .line 65
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    aget v4, v0, v3

    float-to-double v4, v4

    invoke-virtual {v2, v4, v5}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "-"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v5, 0x1

    aget v6, v0, v5

    float-to-double v6, v6

    invoke-virtual {v2, v6, v7}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 66
    invoke-static {p0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v6

    invoke-virtual {v6}, Lcom/chipsea/code/util/PrefsUtil;->getIntWeightUnit()I

    move-result v6

    .line 68
    iget-object v7, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v7}, Lcom/chipsea/mode/RoleInfo;->getWeight_goal()F

    move-result v7

    const/high16 v8, 0x41200000    # 10.0f

    mul-float v7, v7, v8

    const/4 v9, 0x0

    cmpl-float v9, v7, v9

    if-nez v9, :cond_72

    .line 69
    aget v7, v0, v3

    float-to-int v7, v7

    mul-int/lit8 v7, v7, 0xa

    int-to-float v7, v7

    :cond_72
    const/16 v9, 0x57a

    if-ne v6, v9, :cond_a7

    const/16 v1, 0xfa0

    const/high16 v6, 0x40000000    # 2.0f

    mul-float v7, v7, v6

    .line 73
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    aget v10, v0, v3

    mul-float v10, v10, v6

    float-to-double v10, v10

    invoke-virtual {v2, v10, v11}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget v0, v0, v5

    mul-float v0, v0, v6

    float-to-double v9, v0

    .line 74
    invoke-virtual {v2, v9, v10}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    const/16 v0, 0xfa0

    goto :goto_ec

    :cond_a7
    const/16 v9, 0x579

    if-ne v6, v9, :cond_ea

    const/16 v1, 0x1194

    .line 77
    iget-object v6, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    const-string v9, "KG"

    const-string v10, "LB"

    invoke-virtual {v6, v7, v9, v10}, Lcom/chipsea/code/util/StandardUtil;->getExchangeWeight(FLjava/lang/String;Ljava/lang/String;)F

    move-result v7

    .line 78
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    aget v12, v0, v3

    invoke-virtual {v11, v12, v9, v10}, Lcom/chipsea/code/util/StandardUtil;->getExchangeWeight(FLjava/lang/String;Ljava/lang/String;)F

    move-result v11

    float-to-double v11, v11

    invoke-virtual {v2, v11, v12}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v6, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    aget v0, v0, v5

    .line 81
    invoke-virtual {v6, v0, v9, v10}, Lcom/chipsea/code/util/StandardUtil;->getExchangeWeight(FLjava/lang/String;Ljava/lang/String;)F

    move-result v0

    float-to-double v9, v0

    invoke-virtual {v2, v9, v10}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    const/16 v0, 0x1194

    goto :goto_ec

    :cond_ea
    const/16 v0, 0x7d0

    .line 85
    :goto_ec
    iget-object v4, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;

    iget-object v4, v4, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;->standarWeighttValue:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v4, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 86
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;->standarUnit:Lcom/chipsea/view/text/CustomTextView;

    iget-object v4, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {v4}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 89
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;->goalUnit:Lcom/chipsea/view/text/CustomTextView;

    sget v4, Lcom/leaone/btcontrol/main/R$string;->aboutGoalUnit:I

    invoke-virtual {p0, v4}, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-array v5, v5, [Ljava/lang/Object;

    iget-object v6, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {v6}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v6

    invoke-virtual {p0, v6}, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v3

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 90
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;->rulerWheel:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v1, v3, v0}, Lcom/chipsea/view/ruler/RulerWheel;->setValue(II)V

    .line 91
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;->goalValue:Lcom/chipsea/view/text/CustomTextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    div-float/2addr v7, v8

    float-to-double v3, v7

    invoke-virtual {v2, v3, v4}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private initView()V
    .registers 3

    .line 95
    new-instance v0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$1;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;

    .line 96
    sget v1, Lcom/leaone/btcontrol/main/R$id;->goal_stander_weight_value:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;->standarWeighttValue:Lcom/chipsea/view/text/CustomTextView;

    .line 97
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->goal_stander_weight_unit:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;->standarUnit:Lcom/chipsea/view/text/CustomTextView;

    .line 98
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->goal_weight_ruler_value:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;->goalValue:Lcom/chipsea/view/text/CustomTextView;

    .line 99
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->goal_weight_ruler_unit:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;->goalUnit:Lcom/chipsea/view/text/CustomTextView;

    .line 100
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->goal_weight_ruler:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/ruler/RulerWheel;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;->rulerWheel:Lcom/chipsea/view/ruler/RulerWheel;

    .line 101
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->goal_cancle:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;->canel:Landroid/widget/ImageView;

    .line 102
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->goal_sure:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;->sure:Landroid/widget/ImageView;

    .line 104
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;->sure:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;->canel:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 106
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;->rulerWheel:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/ruler/RulerWheel;->setScrollingListener(Lcom/chipsea/view/ruler/RulerWheel$OnWheelScrollListener;)V

    .line 108
    new-instance v0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    .line 109
    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    return-void
.end method

.method private upLoadRole(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 134
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    if-eqz v0, :cond_d

    .line 135
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v1

    invoke-virtual {v0, p1, p2, v1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->updateRole(Ljava/lang/String;Ljava/lang/String;I)V

    :cond_d
    return-void
.end method


# virtual methods
.method public onChanged(Lcom/chipsea/view/ruler/RulerWheel;II)V
    .registers 4

    int-to-float p1, p3

    const/high16 p2, 0x41200000    # 10.0f

    div-float/2addr p1, p2

    .line 167
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;

    iget-object p2, p2, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;->goalValue:Lcom/chipsea/view/text/CustomTextView;

    invoke-static {p1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 47
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onCreate(Landroid/os/Bundle;)V

    .line 48
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_goal:I

    sget v0, Lcom/leaone/btcontrol/main/R$string;->aboutWeightGoal:I

    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->setContentSubView(II)V

    .line 49
    invoke-static {p0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    .line 50
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->initView()V

    .line 51
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->initValue()V

    return-void
.end method

.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    .line 161
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->showToast(Ljava/lang/String;)V

    return-void
.end method

.method protected onOtherClick(Landroid/view/View;)V
    .registers 5

    .line 114
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;->sure:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_5e

    .line 115
    invoke-static {p0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/util/PrefsUtil;->getIntWeightUnit()I

    move-result p1

    .line 116
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;->goalValue:Lcom/chipsea/view/text/CustomTextView;

    .line 117
    invoke-virtual {v0}, Lcom/chipsea/view/text/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-nez v0, :cond_1b

    const-string v0, "0"

    goto :goto_27

    :cond_1b
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;->goalValue:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0}, Lcom/chipsea/view/text/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_27
    invoke-static {v0}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    .line 116
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/16 v1, 0x57a

    if-ne p1, v1, :cond_37

    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr v0, p1

    goto :goto_45

    :cond_37
    const/16 v1, 0x579

    if-ne p1, v1, :cond_45

    .line 121
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    const-string v1, "LB"

    const-string v2, "KG"

    invoke-virtual {p1, v0, v1, v2}, Lcom/chipsea/code/util/StandardUtil;->getExchangeWeight(FLjava/lang/String;Ljava/lang/String;)F

    move-result v0

    .line 124
    :cond_45
    :goto_45
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "weight_goal"

    invoke-direct {p0, v0, p1}, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->upLoadRole(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_61

    .line 126
    :cond_5e
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->finish()V

    :goto_61
    return-void
.end method

.method public onScrollingFinished(Lcom/chipsea/view/ruler/RulerWheel;)V
    .registers 2

    return-void
.end method

.method public onScrollingStarted(Lcom/chipsea/view/ruler/RulerWheel;)V
    .registers 2

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 5

    .line 140
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    if-nez p1, :cond_d

    .line 141
    invoke-static {}, Lcom/chipsea/mode/json/JsonRoleInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    if-eq p2, v1, :cond_d

    return-void

    .line 144
    :cond_d
    new-instance p2, Lcom/google/gson/Gson;

    invoke-direct {p2}, Lcom/google/gson/Gson;-><init>()V

    .line 145
    invoke-virtual {p2, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 146
    const-class v1, Lcom/chipsea/mode/json/JsonRoleInfo;

    invoke-virtual {p2, p1, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/json/JsonRoleInfo;

    .line 147
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getModify_time()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/chipsea/mode/RoleInfo;->setModify_time(Ljava/lang/String;)V

    .line 148
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getWeight_goal()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_3a

    .line 149
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getWeight_goal()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    invoke-virtual {p2, p1}, Lcom/chipsea/mode/RoleInfo;->setWeight_goal(F)V

    .line 151
    :cond_3a
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/engine/DataEngine;->updateRole(Lcom/chipsea/mode/RoleInfo;)V

    .line 152
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/engine/DataEngine;->isMainRole(Lcom/chipsea/mode/RoleInfo;)Z

    move-result p1

    if-eqz p1, :cond_4c

    .line 153
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/engine/DataEngine;->setMainRole(Lcom/chipsea/mode/RoleInfo;)V

    :cond_4c
    const/4 p1, -0x1

    .line 155
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    sget-object v0, Lcom/chipsea/mode/RoleInfo;->ROLE_KEY:Ljava/lang/String;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->setResult(ILandroid/content/Intent;)V

    .line 156
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;->finish()V

    return-void
.end method
