.class public Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;
.super Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;
.source "RepetActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/chipsea/btcontrol/newversion/intface/DataSelectCallback;


# static fields
.field private static final TAG:Ljava/lang/String; = "RepetActivity"


# instance fields
.field private back:Landroid/widget/ImageButton;

.field private bodyroundTrendView:Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;

.field private compareLl:Landroid/widget/LinearLayout;

.field private curValue:I

.field private curWeightTv:Landroid/widget/TextView;

.field private currentTip:Landroid/widget/TextView;

.field private currentValue:Landroid/widget/TextView;

.field private dataEngine:Lcom/chipsea/code/engine/DataEngine;

.field private datas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chipsea/code/bean/DataBean;",
            ">;"
        }
    .end annotation
.end field

.field private detailAxungeFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;

.field private detailBmiFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;

.field private detailBoneFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;

.field private detailCorpulentFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;

.field private detailMetabolismFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;

.field private detailMuscleFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;

.field private detailProteinFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;

.field private detailVisceraFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailVisceraFragment;

.field private detailWaterFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;

.field private detailWeightFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;

.field private distanceLastTip:Landroid/widget/TextView;

.field private distanceLastValue:Landroid/widget/TextView;

.field private distancetargetTip:Landroid/widget/TextView;

.field private distancetargetValue:Landroid/widget/TextView;

.field private heatData:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/btcontrol/newversion/utils/PointUtil;",
            ">;"
        }
    .end annotation
.end field

.field private mDataItemInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chipsea/mode/DetailDataItemInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mFragments:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/Fragment;",
            ">;"
        }
    .end annotation
.end field

.field private other:Landroid/widget/ImageButton;

.field private otherTv:Landroid/widget/TextView;

.field private parent_potion:I

.field private percentageTv:Landroid/widget/TextView;

.field private position:I

.field private roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

.field private roleDataInfoList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation
.end field

.field private roleInfo:Lcom/chipsea/mode/RoleInfo;

.field private scrollView:Landroid/widget/ScrollView;

.field private titleLl:Landroid/widget/LinearLayout;

.field private titleName:Landroid/widget/TextView;

.field private transaction:Landroidx/fragment/app/FragmentTransaction;

.field private unit:Ljava/lang/String;

.field private weightBiTipTv:Landroid/widget/TextView;

.field private weightSampleLl:Landroid/widget/LinearLayout;

.field private weightTrendView:Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 59
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;-><init>()V

    const/4 v0, 0x0

    .line 84
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->curValue:I

    return-void
.end method

.method private changePercentage(F)V
    .registers 14

    .line 206
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "++++changePercentage+++"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RepetActivity"

    invoke-static {v1, v0}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 209
    :goto_1a
    sget-object v3, Lcom/chipsea/btcontrol/newversion/config/Config;->weightValue:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_36

    .line 211
    sget-object v3, Lcom/chipsea/btcontrol/newversion/config/Config;->weightValue:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    cmpl-float v3, v3, p1

    if-ltz v3, :cond_33

    goto :goto_37

    :cond_33
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    :cond_36
    const/4 v2, 0x0

    :goto_37
    const/high16 p1, 0x41940000    # 18.5f

    .line 218
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v3}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, p1

    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result p1

    int-to-float p1, p1

    mul-float v3, v3, p1

    const p1, 0x461c4000    # 10000.0f

    div-float/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Float;->intValue()I

    move-result v3

    .line 220
    invoke-static {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object v4

    invoke-virtual {v4}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result v4

    if-eqz v4, :cond_80

    const v4, 0x41bf3333    # 23.9f

    .line 221
    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v5}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float v5, v5, v4

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v4}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float v5, v5, v4

    div-float/2addr v5, p1

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->intValue()I

    move-result p1

    goto :goto_9b

    .line 223
    :cond_80
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result p1

    mul-int/lit8 p1, p1, 0x19

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v4}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v4

    mul-int p1, p1, v4

    div-int/lit16 p1, p1, 0x2710

    int-to-float p1, p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->intValue()I

    move-result p1

    :goto_9b
    const/4 v4, 0x0

    .line 225
    :goto_9c
    sget-object v5, Lcom/chipsea/btcontrol/newversion/config/Config;->weightValue:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_ba

    .line 226
    sget-object v5, Lcom/chipsea/btcontrol/newversion/config/Config;->weightValue:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Float;

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    int-to-float v6, v3

    cmpl-float v5, v5, v6

    if-ltz v5, :cond_b7

    move v10, v4

    goto :goto_bb

    :cond_b7
    add-int/lit8 v4, v4, 0x1

    goto :goto_9c

    :cond_ba
    const/4 v10, 0x0

    :goto_bb
    const/4 v3, 0x0

    .line 231
    :goto_bc
    sget-object v4, Lcom/chipsea/btcontrol/newversion/config/Config;->weightValue:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_da

    .line 232
    sget-object v4, Lcom/chipsea/btcontrol/newversion/config/Config;->weightValue:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    int-to-float v5, p1

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_d7

    move v11, v3

    goto :goto_db

    :cond_d7
    add-int/lit8 v3, v3, 0x1

    goto :goto_bc

    :cond_da
    const/4 v11, 0x0

    .line 237
    :goto_db
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "++++curIndex+++"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result p1

    mul-int/lit8 p1, p1, 0xa

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v3}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v3

    mul-int p1, p1, v3

    div-int/lit16 p1, p1, 0x2710

    int-to-float p1, p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->intValue()I

    move-result v8

    .line 241
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result p1

    mul-int/lit8 p1, p1, 0x28

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v3}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v3

    mul-int p1, p1, v3

    div-int/lit16 p1, p1, 0x2710

    int-to-float p1, p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->intValue()I

    move-result v9

    .line 243
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->weightTrendView:Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;

    sget-object v4, Lcom/chipsea/btcontrol/newversion/config/Config;->value1:Ljava/util/Map;

    sget-object v5, Lcom/chipsea/btcontrol/newversion/config/Config;->xValue1:Ljava/util/List;

    sget-object v6, Lcom/chipsea/btcontrol/newversion/config/Config;->yValue1:Ljava/util/List;

    move v7, v2

    invoke-virtual/range {v3 .. v11}, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;->setValue(Ljava/util/Map;Ljava/util/List;Ljava/util/List;IIIII)V

    const/4 p1, 0x0

    const/4 v3, 0x0

    .line 249
    :goto_135
    sget-object v4, Lcom/chipsea/btcontrol/newversion/config/Config;->xValue1:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_154

    .line 250
    sget-object v4, Lcom/chipsea/btcontrol/newversion/config/Config;->value1:Ljava/util/Map;

    sget-object v5, Lcom/chipsea/btcontrol/newversion/config/Config;->xValue1:Ljava/util/List;

    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_135

    .line 255
    :cond_154
    sget-object v2, Lcom/chipsea/btcontrol/newversion/config/Config;->xValue1:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_15a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_175

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 256
    sget-object v5, Lcom/chipsea/btcontrol/newversion/config/Config;->value1:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr p1, v4

    goto :goto_15a

    .line 259
    :cond_175
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "++++\u5206\u5b50+++"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "+++\u5206\u6bcd++"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    div-float/2addr v3, p1

    const/high16 p1, 0x42c80000    # 100.0f

    mul-float v3, v3, p1

    float-to-int p1, v3

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ""

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 263
    sget v1, Lcom/leaone/btcontrol/main/R$string;->height_proportion_tip:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "<font color=\'#4B8CDC\' ><big>"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "100"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1d0

    const/16 p1, 0x63

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :cond_1d0
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "%</big></font>"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v0

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 264
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->percentageTv:Landroid/widget/TextView;

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private changeUnit(Lcom/chipsea/code/bean/DataBean;)Ljava/lang/String;
    .registers 5

    .line 541
    invoke-static {p0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/code/bean/DataBean;->getWeight()F

    move-result v1

    invoke-virtual {p1}, Lcom/chipsea/code/bean/DataBean;->getScaleweight()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/chipsea/code/bean/DataBean;->getScaleproperty()B

    move-result p1

    invoke-virtual {v0, v1, v2, p1}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private initData()V
    .registers 11

    .line 116
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v0

    const-string v1, "yyyy-MM-dd HH:mm:ss"

    const-string v2, "MM-dd-yyyy HH:mm"

    invoke-static {v0, v1, v2}, Lcom/chipsea/code/util/TimeUtil;->dateFormatChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 117
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->titleName:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v3}, Lcom/chipsea/mode/RoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 121
    invoke-static {p0}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->position:I

    invoke-virtual {v0, v1, v2, p0}, Lcom/chipsea/code/db/RoleDataDBUtil;->findDataIndexByRoleId(Lcom/chipsea/mode/RoleInfo;ILandroid/content/Context;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    .line 124
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->heatData:Ljava/util/ArrayList;

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 125
    :goto_47
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x8

    if-ge v1, v2, :cond_1fd

    .line 127
    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->position:I

    const/4 v4, 0x1

    const-string v5, ""

    if-nez v2, :cond_85

    .line 128
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->heatData:Ljava/util/ArrayList;

    new-instance v3, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chipsea/code/bean/DataBean;

    invoke-virtual {v6}, Lcom/chipsea/code/bean/DataBean;->getWeight()F

    move-result v6

    invoke-direct {v3, v6, v1, v5}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;-><init>(FILjava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 129
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->curWeightTv:Landroid/widget/TextView;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->detailWeightUnit:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-array v4, v4, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->unit:Ljava/lang/String;

    aput-object v5, v4, v0

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1df

    :cond_85
    if-ne v2, v4, :cond_aa

    .line 131
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->heatData:Ljava/util/ArrayList;

    new-instance v3, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/code/bean/DataBean;

    invoke-virtual {v4}, Lcom/chipsea/code/bean/DataBean;->getBmi()F

    move-result v4

    invoke-direct {v3, v4, v1, v5}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;-><init>(FILjava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 132
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->curWeightTv:Landroid/widget/TextView;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->detailBMIUnit:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1df

    :cond_aa
    const/4 v6, 0x2

    if-ne v2, v6, :cond_d0

    .line 134
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->heatData:Ljava/util/ArrayList;

    new-instance v3, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/code/bean/DataBean;

    invoke-virtual {v4}, Lcom/chipsea/code/bean/DataBean;->getAxunge()F

    move-result v4

    invoke-direct {v3, v4, v1, v5}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;-><init>(FILjava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 135
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->curWeightTv:Landroid/widget/TextView;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->detailAxungeUnit:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1df

    :cond_d0
    const/4 v6, 0x3

    if-ne v2, v6, :cond_f6

    .line 137
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->heatData:Ljava/util/ArrayList;

    new-instance v3, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/code/bean/DataBean;

    invoke-virtual {v4}, Lcom/chipsea/code/bean/DataBean;->getMuscle()F

    move-result v4

    invoke-direct {v3, v4, v1, v5}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;-><init>(FILjava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 138
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->curWeightTv:Landroid/widget/TextView;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->reportMuscle:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1df

    :cond_f6
    const/4 v6, 0x4

    if-ne v2, v6, :cond_11c

    .line 140
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->heatData:Ljava/util/ArrayList;

    new-instance v3, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/code/bean/DataBean;

    invoke-virtual {v4}, Lcom/chipsea/code/bean/DataBean;->getViscera()F

    move-result v4

    invoke-direct {v3, v4, v1, v5}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;-><init>(FILjava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 141
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->curWeightTv:Landroid/widget/TextView;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->detailVisceraUnit:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1df

    :cond_11c
    const/4 v6, 0x5

    if-ne v2, v6, :cond_14c

    .line 143
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->heatData:Ljava/util/ArrayList;

    new-instance v3, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chipsea/code/bean/DataBean;

    invoke-virtual {v6}, Lcom/chipsea/code/bean/DataBean;->getBone()F

    move-result v6

    invoke-direct {v3, v6, v1, v5}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;-><init>(FILjava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 144
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->curWeightTv:Landroid/widget/TextView;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->detailBoneUnit:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-array v4, v4, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->unit:Ljava/lang/String;

    aput-object v5, v4, v0

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1df

    :cond_14c
    const/4 v4, 0x6

    if-ne v2, v4, :cond_171

    .line 146
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->heatData:Ljava/util/ArrayList;

    new-instance v3, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/code/bean/DataBean;

    invoke-virtual {v4}, Lcom/chipsea/code/bean/DataBean;->getWater()F

    move-result v4

    invoke-direct {v3, v4, v1, v5}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;-><init>(FILjava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 147
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->curWeightTv:Landroid/widget/TextView;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->detailWaterUnit:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1df

    :cond_171
    const/4 v4, 0x7

    if-ne v2, v4, :cond_196

    .line 149
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->heatData:Ljava/util/ArrayList;

    new-instance v3, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/code/bean/DataBean;

    invoke-virtual {v4}, Lcom/chipsea/code/bean/DataBean;->getMetabolism()F

    move-result v4

    invoke-direct {v3, v4, v1, v5}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;-><init>(FILjava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 150
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->curWeightTv:Landroid/widget/TextView;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->detailMetabolismUnit:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1df

    :cond_196
    if-ne v2, v3, :cond_1ba

    .line 152
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->heatData:Ljava/util/ArrayList;

    new-instance v3, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/code/bean/DataBean;

    invoke-virtual {v4}, Lcom/chipsea/code/bean/DataBean;->getCorpulent()F

    move-result v4

    invoke-direct {v3, v4, v1, v5}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;-><init>(FILjava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 153
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->curWeightTv:Landroid/widget/TextView;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->reportCorpulent:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1df

    :cond_1ba
    const/16 v3, 0x9

    if-ne v2, v3, :cond_1df

    .line 155
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->heatData:Ljava/util/ArrayList;

    new-instance v3, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/code/bean/DataBean;

    invoke-virtual {v4}, Lcom/chipsea/code/bean/DataBean;->getProtein()F

    move-result v4

    invoke-direct {v3, v4, v1, v5}, Lcom/chipsea/btcontrol/newversion/utils/PointUtil;-><init>(FILjava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 156
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->curWeightTv:Landroid/widget/TextView;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->reportProtein:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 160
    :cond_1df
    :goto_1df
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleDataInfo;->getTime()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chipsea/code/bean/DataBean;

    invoke-virtual {v3}, Lcom/chipsea/code/bean/DataBean;->getWeight_time()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1f9

    .line 161
    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->curValue:I

    :cond_1f9
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_47

    .line 167
    :cond_1fd
    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->bodyroundTrendView:Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;

    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->heatData:Ljava/util/ArrayList;

    sget v6, Lcom/leaone/btcontrol/main/R$color;->rd_open_bg:I

    const/4 v7, 0x1

    iget v8, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->curValue:I

    move-object v9, p0

    invoke-virtual/range {v4 .. v9}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->setData(Ljava/util/ArrayList;IZILcom/chipsea/btcontrol/newversion/intface/DataSelectCallback;)V

    .line 170
    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->position:I

    if-nez v1, :cond_225

    .line 171
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->weightSampleLl:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 172
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    iget v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->curValue:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/code/bean/DataBean;

    invoke-virtual {v0}, Lcom/chipsea/code/bean/DataBean;->getWeight()F

    move-result v0

    .line 173
    invoke-direct {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->changePercentage(F)V

    goto :goto_22a

    .line 175
    :cond_225
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->weightSampleLl:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 178
    :goto_22a
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->toChangeData()V

    .line 179
    invoke-static {p0}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    iget v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->position:I

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/code/db/RoleDataDBUtil;->findAllChartDataByRoleId(Lcom/chipsea/mode/RoleInfo;I)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfoList:Ljava/util/List;

    return-void
.end method

.method private initView()V
    .registers 10

    .line 268
    sget v0, Lcom/leaone/btcontrol/main/R$id;->back_ib:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->back:Landroid/widget/ImageButton;

    .line 269
    sget v0, Lcom/leaone/btcontrol/main/R$id;->title_tv:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->titleName:Landroid/widget/TextView;

    .line 270
    sget v0, Lcom/leaone/btcontrol/main/R$id;->other_ib:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->other:Landroid/widget/ImageButton;

    .line 271
    sget v0, Lcom/leaone/btcontrol/main/R$id;->weight_trend_wtv:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->weightTrendView:Lcom/chipsea/btcontrol/newversion/view/widget/WeightTrendView;

    .line 272
    sget v0, Lcom/leaone/btcontrol/main/R$id;->current_value_tv:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->currentValue:Landroid/widget/TextView;

    .line 273
    sget v0, Lcom/leaone/btcontrol/main/R$id;->current_tip_tv:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->currentTip:Landroid/widget/TextView;

    .line 274
    sget v0, Lcom/leaone/btcontrol/main/R$id;->distance_last_value_tv:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->distanceLastValue:Landroid/widget/TextView;

    .line 275
    sget v0, Lcom/leaone/btcontrol/main/R$id;->distance_last_tip_tv:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->distanceLastTip:Landroid/widget/TextView;

    .line 276
    sget v0, Lcom/leaone/btcontrol/main/R$id;->distance_target_value_tv:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->distancetargetValue:Landroid/widget/TextView;

    .line 277
    sget v0, Lcom/leaone/btcontrol/main/R$id;->distance_target_tip_tv:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->distancetargetTip:Landroid/widget/TextView;

    .line 278
    sget v0, Lcom/leaone/btcontrol/main/R$id;->weight_sample_com_ll:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->weightSampleLl:Landroid/widget/LinearLayout;

    .line 279
    sget v0, Lcom/leaone/btcontrol/main/R$id;->weight_proportion_tv:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->percentageTv:Landroid/widget/TextView;

    .line 280
    sget v0, Lcom/leaone/btcontrol/main/R$id;->cur_weight_tv:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->curWeightTv:Landroid/widget/TextView;

    .line 281
    sget v0, Lcom/leaone/btcontrol/main/R$id;->weight_bi_tip_tv:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->weightBiTipTv:Landroid/widget/TextView;

    .line 282
    sget v0, Lcom/leaone/btcontrol/main/R$id;->trendView:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->bodyroundTrendView:Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;

    .line 283
    sget v0, Lcom/leaone/btcontrol/main/R$id;->compare_ll:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->compareLl:Landroid/widget/LinearLayout;

    .line 284
    sget v0, Lcom/leaone/btcontrol/main/R$id;->title_ll:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->titleLl:Landroid/widget/LinearLayout;

    .line 285
    sget v0, Lcom/leaone/btcontrol/main/R$id;->editer_tv:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->otherTv:Landroid/widget/TextView;

    .line 286
    sget v0, Lcom/leaone/btcontrol/main/R$id;->root_sv:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->scrollView:Landroid/widget/ScrollView;

    .line 287
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->otherTv:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 288
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->other:Landroid/widget/ImageButton;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 289
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->back:Landroid/widget/ImageButton;

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 290
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->titleLl:Landroid/widget/LinearLayout;

    invoke-static {p0}, Lcom/chipsea/code/util/ScreenUtils;->getStatusBarHeight(Landroid/content/Context;)I

    move-result v3

    const/4 v4, 0x6

    invoke-virtual {v0, v2, v3, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v0, 0x5

    new-array v3, v0, [Landroid/widget/TextView;

    .line 291
    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->titleName:Landroid/widget/TextView;

    aput-object v4, v3, v2

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->currentTip:Landroid/widget/TextView;

    const/4 v5, 0x1

    aput-object v4, v3, v5

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->distanceLastTip:Landroid/widget/TextView;

    const/4 v6, 0x2

    aput-object v4, v3, v6

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->distancetargetTip:Landroid/widget/TextView;

    const/4 v7, 0x3

    aput-object v4, v3, v7

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->weightBiTipTv:Landroid/widget/TextView;

    const/4 v8, 0x4

    aput-object v4, v3, v8

    invoke-static {p0, v3}, Lcom/chipsea/btcontrol/newversion/utils/FontUtils;->setTextTypeFace(Landroid/content/Context;[Landroid/widget/TextView;)V

    new-array v0, v0, [Landroid/widget/TextView;

    .line 292
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->currentValue:Landroid/widget/TextView;

    aput-object v3, v0, v2

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->distanceLastValue:Landroid/widget/TextView;

    aput-object v3, v0, v5

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->distancetargetValue:Landroid/widget/TextView;

    aput-object v3, v0, v6

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->percentageTv:Landroid/widget/TextView;

    aput-object v3, v0, v7

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->curWeightTv:Landroid/widget/TextView;

    aput-object v3, v0, v8

    invoke-static {p0, v0}, Lcom/chipsea/btcontrol/newversion/utils/FontUtils;->setNumTypeFace(Landroid/content/Context;[Landroid/widget/TextView;)V

    .line 293
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->back:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 294
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->other:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 297
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v3, "roledata"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RoleDataInfo;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    .line 298
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v3, "position"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->position:I

    .line 299
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "+position++"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->position:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "RepetActivity"

    invoke-static {v3, v0}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 300
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v3, "parent_position"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->parent_potion:I

    .line 301
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->back:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/leaone/btcontrol/main/R$mipmap;->head_back:I

    invoke-static {v3, v4}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 302
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->other:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/leaone/btcontrol/main/R$mipmap;->share_icon:I

    invoke-static {v3, v4}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 303
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->dataEngine:Lcom/chipsea/code/engine/DataEngine;

    .line 304
    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getCurRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    .line 305
    invoke-static {p0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->unit:Ljava/lang/String;

    .line 306
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->position:I

    if-nez v0, :cond_19d

    .line 307
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->compareLl:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_1a2

    .line 309
    :cond_19d
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->compareLl:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_1a2
    return-void
.end method

.method private tidyTypeData()V
    .registers 3

    .line 314
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mFragments:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->detailWeightFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 315
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mFragments:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->detailBmiFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 316
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mFragments:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->detailAxungeFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 317
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mFragments:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->detailMuscleFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 318
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mFragments:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->detailVisceraFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailVisceraFragment;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 319
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mFragments:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->detailBoneFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 320
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mFragments:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->detailWaterFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 321
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mFragments:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->detailMetabolismFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 322
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mFragments:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->detailCorpulentFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 323
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mFragments:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->detailProteinFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 325
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getWeightItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 326
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getBmiItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 327
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getAxungeItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 329
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getMuscleItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 330
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getVisceraItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 331
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getBoneItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 332
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getWaterItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 333
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getMetabolismItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 334
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getCorpulentItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 335
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getProteinItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private toChangeData()V
    .registers 5

    .line 185
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mDataItemInfos:Ljava/util/List;

    .line 186
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mFragments:Ljava/util/ArrayList;

    .line 187
    new-instance v0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->detailWeightFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;

    .line 188
    new-instance v0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->detailBmiFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;

    .line 189
    new-instance v0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->detailAxungeFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;

    .line 190
    new-instance v0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->detailMuscleFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;

    .line 191
    new-instance v0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailVisceraFragment;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailVisceraFragment;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->detailVisceraFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailVisceraFragment;

    .line 192
    new-instance v0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->detailBoneFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;

    .line 193
    new-instance v0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->detailWaterFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;

    .line 194
    new-instance v0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->detailMetabolismFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;

    .line 195
    new-instance v0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->detailCorpulentFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;

    .line 196
    new-instance v0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->detailProteinFragment:Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;

    .line 198
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->tidyTypeData()V

    .line 199
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->transaction:Landroidx/fragment/app/FragmentTransaction;

    .line 200
    sget v1, Lcom/leaone/btcontrol/main/R$id;->index_leve_ll:I

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mFragments:Ljava/util/ArrayList;

    iget v3, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->position:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/fragment/app/Fragment;

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 201
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->transaction:Landroidx/fragment/app/FragmentTransaction;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commitAllowingStateLoss()I

    return-void
.end method


# virtual methods
.method public getAxungeCorpulentItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;
    .registers 6

    .line 423
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalHeight(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result v0

    .line 424
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-static {v1, v2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalSex(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)Ljava/lang/String;

    move-result-object v1

    .line 425
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-static {v2, v3}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalAge(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result v2

    const-string v3, "\u5973"

    .line 426
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    int-to-byte v1, v1

    .line 427
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    int-to-float v0, v0

    invoke-virtual {v3}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v4

    invoke-static {v3, v0, v4, v1, v2}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->calOD(Lcom/chipsea/mode/RoleDataInfo;FFBI)F

    move-result v0

    invoke-static {v0}, Lcom/chipsea/code/util/DecimalFormatUtils;->getOneFloat(F)F

    move-result v0

    .line 428
    new-instance v1, Lcom/chipsea/mode/DetailDataItemInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/DetailDataItemInfo;-><init>()V

    .line 429
    sget v2, Lcom/leaone/btcontrol/main/R$mipmap;->detail_corpulent:I

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/DetailDataItemInfo;->setImageId(I)V

    .line 430
    sget v2, Lcom/leaone/btcontrol/main/R$mipmap;->detail_weigh_bg:I

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/DetailDataItemInfo;->setBgId(I)V

    .line 431
    invoke-virtual {v1, v0}, Lcom/chipsea/mode/DetailDataItemInfo;->setValue(F)V

    .line 432
    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportCorpulent:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/chipsea/mode/DetailDataItemInfo;->setUnit(Ljava/lang/String;)V

    return-object v1
.end method

.method public getAxungeItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;
    .registers 3

    .line 359
    new-instance v0, Lcom/chipsea/mode/DetailDataItemInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/DetailDataItemInfo;-><init>()V

    .line 360
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_axunge:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setImageId(I)V

    .line 361
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_axunge_bg:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setBgId(I)V

    .line 362
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setValue(F)V

    .line 363
    sget v1, Lcom/leaone/btcontrol/main/R$string;->detailAxungeUnit:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setUnit(Ljava/lang/String;)V

    return-object v0
.end method

.method public getAxungeProteinItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;
    .registers 5

    .line 446
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalSex(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u5973"

    .line 447
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    int-to-byte v0, v0

    .line 448
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v2

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v3}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v3

    invoke-static {v1, v0, v2, v3}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->calPM(FBFF)F

    move-result v0

    invoke-static {v0}, Lcom/chipsea/code/util/DecimalFormatUtils;->getOneFloat(F)F

    move-result v0

    .line 449
    new-instance v1, Lcom/chipsea/mode/DetailDataItemInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/DetailDataItemInfo;-><init>()V

    .line 450
    sget v2, Lcom/leaone/btcontrol/main/R$mipmap;->detail_protein:I

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/DetailDataItemInfo;->setImageId(I)V

    .line 451
    sget v2, Lcom/leaone/btcontrol/main/R$mipmap;->detail_axunge_bg:I

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/DetailDataItemInfo;->setBgId(I)V

    .line 452
    invoke-virtual {v1, v0}, Lcom/chipsea/mode/DetailDataItemInfo;->setValue(F)V

    .line 453
    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportProtein:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/chipsea/mode/DetailDataItemInfo;->setUnit(Ljava/lang/String;)V

    return-object v1
.end method

.method public getBmiItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;
    .registers 3

    .line 350
    new-instance v0, Lcom/chipsea/mode/DetailDataItemInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/DetailDataItemInfo;-><init>()V

    .line 351
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_bmi:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setImageId(I)V

    .line 352
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_bmi_bg:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setBgId(I)V

    .line 353
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setValue(F)V

    .line 354
    sget v1, Lcom/leaone/btcontrol/main/R$string;->detailBMIUnit:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setUnit(Ljava/lang/String;)V

    return-object v0
.end method

.method public getBoneItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;
    .registers 6

    .line 386
    new-instance v0, Lcom/chipsea/mode/DetailDataItemInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/DetailDataItemInfo;-><init>()V

    .line 387
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_bone:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setImageId(I)V

    .line 388
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_bone_bg:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setBgId(I)V

    .line 389
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->dataEngine:Lcom/chipsea/code/engine/DataEngine;

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/code/engine/DataEngine;->getWeightExchangeValue(F)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setValue(F)V

    .line 390
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->dataEngine:Lcom/chipsea/code/engine/DataEngine;

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result v2

    const-string v3, ""

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lcom/chipsea/code/engine/DataEngine;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setDisplayValue(Ljava/lang/String;)V

    .line 391
    sget v1, Lcom/leaone/btcontrol/main/R$string;->detailBoneUnit:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-array v2, v4, [Ljava/lang/Object;

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->dataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v3}, Lcom/chipsea/code/engine/DataEngine;->getWeightExchangeUnit()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setUnit(Ljava/lang/String;)V

    return-object v0
.end method

.method public getCorpulentItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;
    .registers 4

    .line 414
    new-instance v0, Lcom/chipsea/mode/DetailDataItemInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/DetailDataItemInfo;-><init>()V

    .line 415
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_corpulent:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setImageId(I)V

    .line 416
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_weigh_bg:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setBgId(I)V

    .line 417
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-static {v1, v2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getOd(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setValue(F)V

    .line 418
    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportCorpulent:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setUnit(Ljava/lang/String;)V

    return-object v0
.end method

.method public getData(I)V
    .registers 8

    .line 490
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "+++\u5f53\u524dx\u503c+++"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RepetActivity"

    invoke-static {v1, v0}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 492
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->position:I

    const/4 v1, 0x1

    const-string v2, ""

    if-nez v0, :cond_5d

    .line 493
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->currentTip:Landroid/widget/TextView;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->detailWeight:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 494
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->currentValue:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/code/bean/DataBean;

    invoke-direct {p0, v4}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->changeUnit(Lcom/chipsea/code/bean/DataBean;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 496
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/code/bean/DataBean;

    invoke-virtual {v0}, Lcom/chipsea/code/bean/DataBean;->getWeight()F

    move-result v0

    invoke-direct {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->changePercentage(F)V

    goto/16 :goto_21d

    :cond_5d
    if-ne v0, v1, :cond_8e

    .line 499
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->currentTip:Landroid/widget/TextView;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->detailBmi:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 500
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->currentValue:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/code/bean/DataBean;

    invoke-virtual {v4}, Lcom/chipsea/code/bean/DataBean;->getBmi()F

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_21d

    :cond_8e
    const/4 v3, 0x2

    if-ne v0, v3, :cond_c4

    .line 502
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->currentTip:Landroid/widget/TextView;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->detailAxunge:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 503
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->currentValue:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/code/bean/DataBean;

    invoke-virtual {v4}, Lcom/chipsea/code/bean/DataBean;->getAxunge()F

    move-result v4

    invoke-static {v4}, Lcom/chipsea/code/util/DecimalFormatUtils;->getOneFloat(F)F

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_21d

    :cond_c4
    const/4 v3, 0x3

    if-ne v0, v3, :cond_fa

    .line 505
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->currentTip:Landroid/widget/TextView;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->detailMuscle:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 506
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->currentValue:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/code/bean/DataBean;

    invoke-virtual {v4}, Lcom/chipsea/code/bean/DataBean;->getMuscle()F

    move-result v4

    invoke-static {v4}, Lcom/chipsea/code/util/DecimalFormatUtils;->getOneFloat(F)F

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_21d

    :cond_fa
    const/4 v3, 0x4

    if-ne v0, v3, :cond_12c

    .line 508
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->currentTip:Landroid/widget/TextView;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->detailViscera:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 509
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->currentValue:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/code/bean/DataBean;

    invoke-virtual {v4}, Lcom/chipsea/code/bean/DataBean;->getViscera()F

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_21d

    :cond_12c
    const/4 v3, 0x5

    if-ne v0, v3, :cond_14f

    .line 511
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->currentTip:Landroid/widget/TextView;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->detailBone:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 512
    invoke-static {p0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v0

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v3}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result v3

    invoke-virtual {v0, v3, v2, v1}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v0

    .line 513
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->currentValue:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_21d

    :cond_14f
    const/4 v3, 0x6

    if-ne v0, v3, :cond_185

    .line 515
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->currentTip:Landroid/widget/TextView;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->detailWater:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 516
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->currentValue:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/code/bean/DataBean;

    invoke-virtual {v4}, Lcom/chipsea/code/bean/DataBean;->getWater()F

    move-result v4

    invoke-static {v4}, Lcom/chipsea/code/util/DecimalFormatUtils;->getOneFloat(F)F

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_21d

    :cond_185
    const/4 v3, 0x7

    if-ne v0, v3, :cond_1b6

    .line 518
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->currentTip:Landroid/widget/TextView;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->detailMetabolism:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 519
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->currentValue:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/code/bean/DataBean;

    invoke-virtual {v4}, Lcom/chipsea/code/bean/DataBean;->getMetabolism()F

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_21d

    :cond_1b6
    const/16 v3, 0x8

    if-ne v0, v3, :cond_1ec

    .line 521
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->currentTip:Landroid/widget/TextView;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->detailCorpulent:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 522
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->currentValue:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/code/bean/DataBean;

    invoke-virtual {v4}, Lcom/chipsea/code/bean/DataBean;->getCorpulent()F

    move-result v4

    invoke-static {v4}, Lcom/chipsea/code/util/DecimalFormatUtils;->getOneFloat(F)F

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_21d

    :cond_1ec
    const/16 v3, 0x9

    if-ne v0, v3, :cond_21d

    .line 524
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->currentTip:Landroid/widget/TextView;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->detailProtein:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 525
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->currentValue:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/code/bean/DataBean;

    invoke-virtual {v4}, Lcom/chipsea/code/bean/DataBean;->getProtein()F

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 527
    :cond_21d
    :goto_21d
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/code/bean/DataBean;

    invoke-virtual {v0}, Lcom/chipsea/code/bean/DataBean;->getWeight_time()Ljava/lang/String;

    move-result-object v0

    const-string v2, "yyyy-MM-dd HH:mm:ss"

    const-string v3, "MM-dd-yyyy HH:mm"

    invoke-static {v0, v2, v3}, Lcom/chipsea/code/util/TimeUtil;->dateFormatChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 528
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->titleName:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v4}, Lcom/chipsea/mode/RoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 529
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->distanceLastTip:Landroid/widget/TextView;

    sget v2, Lcom/leaone/btcontrol/main/R$string;->dynamicCompareLastWeek:I

    invoke-virtual {p0, v2}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->unit:Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 530
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->distancetargetTip:Landroid/widget/TextView;

    sget v2, Lcom/leaone/btcontrol/main/R$string;->dynamicCompareGoal:I

    invoke-virtual {p0, v2}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->unit:Ljava/lang/String;

    aput-object v3, v1, v5

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 531
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->distancetargetValue:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/code/bean/DataBean;

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v3}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/chipsea/code/engine/DataEngine;->getGoalCompare(Lcom/chipsea/code/bean/DataBean;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 532
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->distanceLastValue:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->datas:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/code/bean/DataBean;

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v3}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/chipsea/code/engine/DataEngine;->getLastWeekCompare(Lcom/chipsea/code/bean/DataBean;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 534
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfoList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/RoleDataInfo;

    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    .line 535
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->toChangeData()V

    return-void
.end method

.method public getMetabolismItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;
    .registers 3

    .line 405
    new-instance v0, Lcom/chipsea/mode/DetailDataItemInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/DetailDataItemInfo;-><init>()V

    .line 406
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_metabolism:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setImageId(I)V

    .line 407
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_metabolism_bg:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setBgId(I)V

    .line 408
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setValue(F)V

    .line 409
    sget v1, Lcom/leaone/btcontrol/main/R$string;->detailMetabolismUnit:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setUnit(Ljava/lang/String;)V

    return-object v0
.end method

.method public getMuscleItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;
    .registers 3

    .line 377
    new-instance v0, Lcom/chipsea/mode/DetailDataItemInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/DetailDataItemInfo;-><init>()V

    .line 378
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_muscle:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setImageId(I)V

    .line 379
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_muscle_bg:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setBgId(I)V

    .line 380
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setValue(F)V

    .line 381
    sget v1, Lcom/leaone/btcontrol/main/R$string;->detailMuscleUnit:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setUnit(Ljava/lang/String;)V

    return-object v0
.end method

.method public getProteinItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;
    .registers 4

    .line 437
    new-instance v0, Lcom/chipsea/mode/DetailDataItemInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/DetailDataItemInfo;-><init>()V

    .line 438
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_protein:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setImageId(I)V

    .line 439
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_axunge_bg:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setBgId(I)V

    .line 440
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-static {v1, v2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getProtein(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setValue(F)V

    .line 441
    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportProtein:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setUnit(Ljava/lang/String;)V

    return-object v0
.end method

.method public getRoleDataInfo()Lcom/chipsea/mode/RoleDataInfo;
    .registers 2

    .line 458
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    return-object v0
.end method

.method public getRoleInfo()Lcom/chipsea/mode/RoleInfo;
    .registers 2

    .line 462
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    return-object v0
.end method

.method public getVisceraItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;
    .registers 3

    .line 368
    new-instance v0, Lcom/chipsea/mode/DetailDataItemInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/DetailDataItemInfo;-><init>()V

    .line 369
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_viscera:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setImageId(I)V

    .line 370
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_viscera_bg:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setBgId(I)V

    .line 371
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getViscera()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setValue(F)V

    .line 372
    sget v1, Lcom/leaone/btcontrol/main/R$string;->detailVisceraUnit:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setUnit(Ljava/lang/String;)V

    return-object v0
.end method

.method public getWaterItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;
    .registers 3

    .line 396
    new-instance v0, Lcom/chipsea/mode/DetailDataItemInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/DetailDataItemInfo;-><init>()V

    .line 397
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_water:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setImageId(I)V

    .line 398
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_water_bg:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setBgId(I)V

    .line 399
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setValue(F)V

    .line 400
    sget v1, Lcom/leaone/btcontrol/main/R$string;->detailWaterUnit:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setUnit(Ljava/lang/String;)V

    return-object v0
.end method

.method public getWeightItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;
    .registers 6

    .line 340
    new-instance v0, Lcom/chipsea/mode/DetailDataItemInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/DetailDataItemInfo;-><init>()V

    .line 341
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_weight:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setImageId(I)V

    .line 342
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_weigh_bg:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setBgId(I)V

    .line 343
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->dataEngine:Lcom/chipsea/code/engine/DataEngine;

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/code/engine/DataEngine;->getWeightExchangeValue(F)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setValue(F)V

    .line 344
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->dataEngine:Lcom/chipsea/code/engine/DataEngine;

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v2

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v3}, Lcom/chipsea/mode/RoleDataInfo;->getScaleWeight()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v4}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/chipsea/code/engine/DataEngine;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setDisplayValue(Ljava/lang/String;)V

    .line 345
    sget v1, Lcom/leaone/btcontrol/main/R$string;->detailWeightUnit:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->dataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v3}, Lcom/chipsea/code/engine/DataEngine;->getWeightExchangeUnit()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setUnit(Ljava/lang/String;)V

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 480
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->back:Landroid/widget/ImageButton;

    if-ne p1, v0, :cond_8

    .line 481
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->finish()V

    goto :goto_16

    .line 482
    :cond_8
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->other:Landroid/widget/ImageButton;

    if-ne p1, v0, :cond_16

    .line 484
    new-instance p1, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-direct {p1, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->scrollView:Landroid/widget/ScrollView;

    invoke-virtual {p1, p0, v0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->onShare(Landroid/app/Activity;Landroid/widget/ScrollView;)V

    :cond_16
    :goto_16
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 107
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;->onCreate(Landroid/os/Bundle;)V

    .line 108
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_repet:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->setContentView(I)V

    .line 109
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->initView()V

    .line 110
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->initData()V

    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .line 467
    invoke-super {p0}, Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;->onDestroy()V

    .line 468
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mFragments:Ljava/util/ArrayList;

    if-eqz v0, :cond_20

    const/4 v0, 0x0

    .line 469
    :goto_8
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mFragments:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_20

    .line 470
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;->mFragments:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/Fragment;

    if-eqz v1, :cond_1d

    .line 472
    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    :cond_1d
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_20
    return-void
.end method
