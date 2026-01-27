.class public Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;
.super Lcom/chipsea/view/complexlistview/BaseHolder;
.source "DynamicHeadViewHolder.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "DynamicHeadViewHolder"


# instance fields
.field bmiTv:Landroid/widget/TextView;

.field private bmiValue:Ljava/lang/String;

.field private bmiValue1:Landroid/widget/TextView;

.field private bmr:Landroid/widget/TextView;

.field bmrTv:Landroid/widget/TextView;

.field private circleRangeView:Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;

.field private headImg:Landroid/widget/ImageView;

.field headParm:Lcom/chipsea/btcontrol/helper/HeadParm;

.field headSet:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;

.field matchText:Landroid/widget/TextView;

.field private max:Ljava/lang/String;

.field private mix:Ljava/lang/String;

.field private name:Landroid/widget/TextView;

.field private roleInfo:Lcom/chipsea/mode/RoleInfo;

.field tiitleLL:Landroid/widget/FrameLayout;

.field private unit:Ljava/lang/String;

.field private unitValue:Ljava/lang/String;

.field private valueArray:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private weightValue:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 8

    .line 80
    invoke-direct {p0, p1}, Lcom/chipsea/view/complexlistview/BaseHolder;-><init>(Landroid/view/View;)V

    .line 81
    sget v0, Lcom/leaone/btcontrol/main/R$id;->item_dynamic_title_ll:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->tiitleLL:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    .line 82
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 83
    sget v0, Lcom/leaone/btcontrol/main/R$id;->matchText:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->matchText:Landroid/widget/TextView;

    .line 84
    sget v0, Lcom/leaone/btcontrol/main/R$id;->bmi_value_tv:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->bmiValue1:Landroid/widget/TextView;

    .line 85
    sget v0, Lcom/leaone/btcontrol/main/R$id;->bmr_value_tv:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->bmr:Landroid/widget/TextView;

    .line 86
    sget v0, Lcom/leaone/btcontrol/main/R$id;->bmi_tv:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->bmiTv:Landroid/widget/TextView;

    .line 87
    sget v0, Lcom/leaone/btcontrol/main/R$id;->bmr_tv:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->bmrTv:Landroid/widget/TextView;

    .line 90
    sget v0, Lcom/leaone/btcontrol/main/R$id;->weight_range_crv:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->circleRangeView:Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;

    .line 91
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->matchText:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 94
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v2, 0x2

    new-array v3, v2, [Landroid/widget/TextView;

    iget-object v4, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->bmiValue1:Landroid/widget/TextView;

    aput-object v4, v3, v1

    iget-object v4, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->bmr:Landroid/widget/TextView;

    const/4 v5, 0x1

    aput-object v4, v3, v5

    invoke-static {v0, v3}, Lcom/chipsea/btcontrol/newversion/utils/FontUtils;->setNumTypeFace(Landroid/content/Context;[Landroid/widget/TextView;)V

    .line 95
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const/4 v0, 0x3

    new-array v0, v0, [Landroid/widget/TextView;

    iget-object v3, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->matchText:Landroid/widget/TextView;

    aput-object v3, v0, v1

    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->bmiTv:Landroid/widget/TextView;

    aput-object v1, v0, v5

    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->bmrTv:Landroid/widget/TextView;

    aput-object v1, v0, v2

    invoke-static {p1, v0}, Lcom/chipsea/btcontrol/newversion/utils/FontUtils;->setTextTypeFace(Landroid/content/Context;[Landroid/widget/TextView;)V

    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup;Lcom/chipsea/btcontrol/helper/HeadParm;Landroid/widget/TextView;Landroid/widget/ImageView;)V
    .registers 8

    .line 71
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$layout;->item_dynamic_head:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;-><init>(Landroid/view/View;)V

    .line 72
    iput-object p2, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->headParm:Lcom/chipsea/btcontrol/helper/HeadParm;

    .line 73
    new-instance p1, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;

    invoke-direct {p1, p0}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;-><init>(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->headSet:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;

    .line 74
    invoke-virtual {p2, p1}, Lcom/chipsea/btcontrol/helper/HeadParm;->setHeadViewSet(Lcom/chipsea/btcontrol/helper/HeadViewSet;)V

    .line 75
    iput-object p3, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->name:Landroid/widget/TextView;

    .line 76
    iput-object p4, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->headImg:Landroid/widget/ImageView;

    return-void
.end method

.method static synthetic access$002(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 50
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->weightValue:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;)Ljava/lang/String;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->bmiValue:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$102(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 50
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->bmiValue:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$200(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;)Landroid/widget/TextView;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->bmiValue1:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$300(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;)Landroid/widget/TextView;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->bmr:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$400(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;Landroid/content/Context;)V
    .registers 2

    .line 50
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->setEmpty(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$500(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;)Ljava/lang/String;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->unit:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$502(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 50
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->unit:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$602(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 50
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->unitValue:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$700(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;)Landroid/widget/TextView;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->name:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$800(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;)Landroid/widget/ImageView;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->headImg:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$902(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/mode/RoleInfo;
    .registers 2

    .line 50
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    return-object p1
.end method

.method private setEmpty(Landroid/content/Context;)V
    .registers 5

    .line 110
    invoke-static {p1}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->unit:Ljava/lang/String;

    .line 111
    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportWeight:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->unit:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->unitValue:Ljava/lang/String;

    const-string p1, "0.0"

    .line 112
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->weightValue:Ljava/lang/String;

    .line 113
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->bmiValue:Ljava/lang/String;

    .line 114
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->bmiValue1:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 115
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->bmr:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    .line 116
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->setValue(Lcom/chipsea/mode/RoleDataInfo;)V

    return-void
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .registers 2

    .line 127
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->itemView:Landroid/view/View;

    return-object v0
.end method

.method public initMatchText()V
    .registers 4

    .line 131
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/engine/CsBtEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/CsBtEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/engine/CsBtEngine;->isBluetoothEnable()Z

    move-result v0

    const-string v1, "LIXUN"

    if-eqz v0, :cond_40

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->itemView:Landroid/view/View;

    .line 132
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/db/WeightTmpDB;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/WeightTmpDB;

    move-result-object v0

    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/code/util/PrefsUtil;->getAccountInfo()Lcom/chipsea/mode/AccountInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/chipsea/code/db/WeightTmpDB;->getCount(I)I

    move-result v0

    if-lez v0, :cond_40

    .line 133
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->matchText:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    const-string v0, "============= stateLayout GONE"

    .line 134
    invoke-static {v1, v0}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4c

    .line 136
    :cond_40
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->matchText:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    const-string v0, "============= stateLayout VISIBLE"

    .line 137
    invoke-static {v1, v0}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    :goto_4c
    return-void
.end method

.method public lockAnim()V
    .registers 2

    .line 105
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->headSet:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;->lockAnim()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 121
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->matchText:Landroid/widget/TextView;

    if-ne p1, v0, :cond_9

    .line 122
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->headParm:Lcom/chipsea/btcontrol/helper/HeadParm;

    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/HeadParm;->onMatchClick(Landroid/view/View;)V

    :cond_9
    return-void
.end method

.method public refreshData(Ljava/lang/Object;I)V
    .registers 3

    .line 245
    invoke-super {p0, p1, p2}, Lcom/chipsea/view/complexlistview/BaseHolder;->refreshData(Ljava/lang/Object;I)V

    .line 246
    check-cast p1, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->setData(Lcom/chipsea/mode/RoleDataInfo;)V

    return-void
.end method

.method public setData(Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 5

    .line 100
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->headSet:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;

    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;->onLockRoleData(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 101
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->headSet:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->headParm:Lcom/chipsea/btcontrol/helper/HeadParm;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/helper/HeadParm;->getState()I

    move-result v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->headParm:Lcom/chipsea/btcontrol/helper/HeadParm;

    invoke-virtual {v1}, Lcom/chipsea/btcontrol/helper/HeadParm;->getMsg()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->headParm:Lcom/chipsea/btcontrol/helper/HeadParm;

    invoke-virtual {v2}, Lcom/chipsea/btcontrol/helper/HeadParm;->getCurrentImge()I

    move-result v2

    invoke-virtual {p1, v0, v1, v2}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;->setBLEState(ILjava/lang/String;I)V

    return-void
.end method

.method public setValue(Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 18

    move-object/from16 v0, p0

    .line 198
    invoke-static {}, Lcom/chipsea/btcontrol/newversion/utils/AngleUtils;->getAngle()Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->valueArray:Ljava/util/List;

    .line 200
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 201
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 202
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 203
    iget-object v1, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->valueArray:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const v3, 0x41bf3333    # 23.9f

    const/high16 v5, 0x41940000    # 18.5f

    if-eqz v2, :cond_5e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 204
    invoke-static {v2}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    cmpg-float v6, v6, v5

    if-gtz v6, :cond_3e

    .line 205
    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    .line 206
    :cond_3e
    invoke-static {v2}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    cmpl-float v5, v6, v5

    if-lez v5, :cond_5a

    invoke-static {v2}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    cmpg-float v3, v5, v3

    if-gtz v3, :cond_5a

    .line 207
    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    .line 209
    :cond_5a
    invoke-interface {v10, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    .line 212
    :cond_5e
    iget-object v9, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->bmiValue:Ljava/lang/String;

    const-string v1, "DynamicHeadViewHolder"

    const-string v2, ""

    const v6, 0x461c4000    # 10000.0f

    if-eqz p1, :cond_150

    .line 216
    iget-object v8, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v8

    invoke-virtual {v8}, Lcom/chipsea/code/util/PrefsUtil;->getIntWeightUnit()I

    move-result v8

    .line 217
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "++\u5355\u4f4d;++"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-object v12, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->unit:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v1, v11}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v11, 0x578

    if-ne v8, v11, :cond_f1

    .line 219
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v11}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v11

    int-to-float v11, v11

    mul-float v11, v11, v5

    iget-object v12, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v12}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v12

    int-to-float v12, v12

    mul-float v11, v11, v12

    div-float/2addr v11, v6

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Float;->intValue()I

    move-result v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->mix:Ljava/lang/String;

    .line 220
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v11}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v11

    int-to-float v11, v11

    mul-float v11, v11, v3

    iget-object v12, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v12}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v12

    int-to-float v12, v12

    mul-float v11, v11, v12

    div-float/2addr v11, v6

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Float;->intValue()I

    move-result v6

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->max:Ljava/lang/String;

    goto/16 :goto_1ac

    .line 222
    :cond_f1
    iget-object v2, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v2

    iget-object v8, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v8}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v8

    int-to-float v8, v8

    mul-float v8, v8, v5

    iget-object v11, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v11}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v11

    int-to-float v11, v11

    mul-float v8, v8, v11

    div-float/2addr v8, v6

    invoke-static {v8}, Lcom/chipsea/btcontrol/newversion/utils/AngleUtils;->getOneValue(F)F

    move-result v8

    invoke-virtual/range {p1 .. p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleWeight()Ljava/lang/String;

    move-result-object v11

    invoke-virtual/range {p1 .. p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result v12

    invoke-virtual {v2, v8, v11, v12}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->mix:Ljava/lang/String;

    .line 223
    iget-object v2, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v2

    iget-object v8, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v8}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v8

    int-to-float v8, v8

    mul-float v8, v8, v3

    iget-object v11, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v11}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v11

    int-to-float v11, v11

    mul-float v8, v8, v11

    div-float/2addr v8, v6

    invoke-static {v8}, Lcom/chipsea/btcontrol/newversion/utils/AngleUtils;->getOneValue(F)F

    move-result v6

    invoke-virtual/range {p1 .. p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleWeight()Ljava/lang/String;

    move-result-object v8

    invoke-virtual/range {p1 .. p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result v11

    invoke-virtual {v2, v6, v8, v11}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->max:Ljava/lang/String;

    goto :goto_1ac

    .line 226
    :cond_150
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v11}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v11

    int-to-float v11, v11

    mul-float v11, v11, v5

    iget-object v12, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v12}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v12

    int-to-float v12, v12

    mul-float v11, v11, v12

    div-float/2addr v11, v6

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Float;->intValue()I

    move-result v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->mix:Ljava/lang/String;

    .line 227
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v11}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v11

    int-to-float v11, v11

    mul-float v11, v11, v3

    iget-object v12, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v12}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v12

    int-to-float v12, v12

    mul-float v11, v11, v12

    div-float/2addr v11, v6

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Float;->intValue()I

    move-result v6

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->max:Ljava/lang/String;

    .line 230
    :goto_1ac
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "+++mix++"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v6, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->mix:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "+++max++"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v6, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->max:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    invoke-static {v9}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpg-float v1, v1, v5

    if-gtz v1, :cond_1ed

    .line 232
    iget-object v2, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->circleRangeView:Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;

    const/4 v5, 0x1

    iget-object v6, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->weightValue:Ljava/lang/String;

    iget-object v7, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->unitValue:Ljava/lang/String;

    iget-object v8, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->mix:Ljava/lang/String;

    iget-object v1, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->max:Ljava/lang/String;

    move-object v3, v9

    move-object v9, v1

    invoke-virtual/range {v2 .. v9}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->setValueWithAnim(Ljava/lang/String;Ljava/util/List;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_224

    .line 233
    :cond_1ed
    invoke-static {v9}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpl-float v1, v1, v5

    if-lez v1, :cond_216

    invoke-static {v9}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpg-float v1, v1, v3

    if-gtz v1, :cond_216

    .line 234
    iget-object v5, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->circleRangeView:Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;

    const/4 v8, 0x2

    iget-object v1, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->weightValue:Ljava/lang/String;

    iget-object v10, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->unitValue:Ljava/lang/String;

    iget-object v11, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->mix:Ljava/lang/String;

    iget-object v12, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->max:Ljava/lang/String;

    move-object v6, v9

    move-object v9, v1

    invoke-virtual/range {v5 .. v12}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->setValueWithAnim(Ljava/lang/String;Ljava/util/List;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_224

    .line 236
    :cond_216
    iget-object v8, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->circleRangeView:Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;

    const/4 v11, 0x3

    iget-object v12, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->weightValue:Ljava/lang/String;

    iget-object v13, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->unitValue:Ljava/lang/String;

    iget-object v14, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->mix:Ljava/lang/String;

    iget-object v15, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->max:Ljava/lang/String;

    invoke-virtual/range {v8 .. v15}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->setValueWithAnim(Ljava/lang/String;Ljava/util/List;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_224
    return-void
.end method
