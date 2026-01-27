.class public Lcom/chipsea/btcontrol/fragment/TrendFragment;
.super Landroidx/fragment/app/Fragment;
.source "TrendFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/chipsea/view/SelecteScrollView$OnScrollingListener;
.implements Lcom/chipsea/code/listener/OnChangedListener;
.implements Lcom/chipsea/code/listener/OnGridItemClicklisenter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "TrendFragment"


# instance fields
.field private curDateType:I

.field private curEndTDate:Ljava/lang/String;

.field private curItemType:I

.field private curLastEndTDate:Ljava/lang/String;

.field private curLastStartDate:Ljava/lang/String;

.field private curRole:Lcom/chipsea/mode/RoleInfo;

.field private curStartDate:Ljava/lang/String;

.field private mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

.field private mDataEngine:Lcom/chipsea/code/engine/DataEngine;

.field private mDataTtems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private mRoleGridDialog:Lcom/chipsea/view/dialog/RoleGridDialog;

.field private mRoleInfos:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

.field private markerView:Lcom/chipsea/view/ChartMarkerView;

.field private roleDataItenMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "[F>;>;>;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 47
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/fragment/TrendFragment;)Lcom/chipsea/mode/RoleInfo;
    .registers 1

    .line 47
    iget-object p0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curRole:Lcom/chipsea/mode/RoleInfo;

    return-object p0
.end method

.method static synthetic access$200(Lcom/chipsea/btcontrol/fragment/TrendFragment;)Ljava/util/Map;
    .registers 1

    .line 47
    iget-object p0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->roleDataItenMap:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$300(Lcom/chipsea/btcontrol/fragment/TrendFragment;)I
    .registers 1

    .line 47
    iget p0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curDateType:I

    return p0
.end method

.method static synthetic access$400(Lcom/chipsea/btcontrol/fragment/TrendFragment;)Lcom/chipsea/code/engine/DataEngine;
    .registers 1

    .line 47
    iget-object p0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    return-object p0
.end method

.method private getCompareValueEx(F)Ljava/lang/String;
    .registers 8

    .line 262
    new-instance v0, Ljava/text/DecimalFormatSymbols;

    invoke-direct {v0}, Ljava/text/DecimalFormatSymbols;-><init>()V

    const/16 v1, 0x2e

    .line 263
    invoke-virtual {v0, v1}, Ljava/text/DecimalFormatSymbols;->setDecimalSeparator(C)V

    .line 264
    iget v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curItemType:I

    const-string v2, "+"

    const/4 v3, 0x0

    const-string v4, "##0.00"

    const/4 v5, 0x5

    if-eqz v1, :cond_42

    if-ne v1, v5, :cond_17

    goto :goto_42

    :cond_17
    cmpl-float v1, p1, v3

    if-lez v1, :cond_37

    .line 275
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/text/DecimalFormat;

    invoke-direct {v2, v4, v0}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    float-to-double v3, p1

    invoke-virtual {v2, v3, v4}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 277
    :cond_37
    new-instance v1, Ljava/text/DecimalFormat;

    invoke-direct {v1, v4, v0}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    float-to-double v2, p1

    invoke-virtual {v1, v2, v3}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_42
    :goto_42
    const-string v1, ""

    cmpl-float v3, p1, v3

    if-lez v3, :cond_60

    .line 266
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v2, p1, v1, v5}, Lcom/chipsea/code/engine/DataEngine;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_9b

    :cond_60
    if-nez v3, :cond_7e

    .line 268
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/text/DecimalFormat;

    invoke-direct {v2, v4, v0}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    float-to-double v3, p1

    invoke-virtual {v2, v3, v4}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_9b

    .line 270
    :cond_7e
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 271
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "-"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v2, p1, v1, v5}, Lcom/chipsea/code/engine/DataEngine;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_9b
    return-object p1
.end method

.method private getDataMap(II)Ljava/util/Map;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "[F>;>;"
        }
    .end annotation

    .line 173
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-nez p2, :cond_32

    .line 175
    invoke-static {}, Lcom/chipsea/code/util/TimeUtil;->getCurDate()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/util/TimeUtil;->getWeekDateRange(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 176
    aget-object v1, v0, v8

    invoke-static {v1}, Lcom/chipsea/code/util/TimeUtil;->minusOneDay(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/chipsea/code/util/TimeUtil;->getWeekDateRange(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 177
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    aget-object v4, v0, v8

    aget-object v5, v0, v7

    move-object v0, v1

    move-object v1, v6

    move v2, p2

    move v3, p1

    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/code/engine/DataEngine;->findRoleDataWithArgs(Ljava/util/Map;IILjava/lang/String;Ljava/lang/String;)Ljava/util/List;

    .line 178
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    aget-object v4, v9, v8

    aget-object v5, v9, v7

    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/code/engine/DataEngine;->findRoleDataWithArgs(Ljava/util/Map;IILjava/lang/String;Ljava/lang/String;)Ljava/util/List;

    goto :goto_88

    :cond_32
    if-ne v7, p2, :cond_5d

    .line 180
    invoke-static {}, Lcom/chipsea/code/util/TimeUtil;->getCurDate()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/util/TimeUtil;->getMonthDateRange(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 181
    aget-object v1, v0, v8

    invoke-static {v1}, Lcom/chipsea/code/util/TimeUtil;->minusOneDay(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/chipsea/code/util/TimeUtil;->getMonthDateRange(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 182
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    aget-object v4, v0, v8

    aget-object v5, v0, v7

    move-object v0, v1

    move-object v1, v6

    move v2, p2

    move v3, p1

    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/code/engine/DataEngine;->findRoleDataWithArgs(Ljava/util/Map;IILjava/lang/String;Ljava/lang/String;)Ljava/util/List;

    .line 183
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    aget-object v4, v9, v8

    aget-object v5, v9, v7

    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/code/engine/DataEngine;->findRoleDataWithArgs(Ljava/util/Map;IILjava/lang/String;Ljava/lang/String;)Ljava/util/List;

    goto :goto_88

    :cond_5d
    const/4 v0, 0x2

    if-ne v0, p2, :cond_88

    .line 185
    invoke-static {}, Lcom/chipsea/code/util/TimeUtil;->getCurDate()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/util/TimeUtil;->getQuarterDateRange(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 186
    aget-object v1, v0, v8

    invoke-static {v1}, Lcom/chipsea/code/util/TimeUtil;->minusOneDay(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/chipsea/code/util/TimeUtil;->getQuarterDateRange(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 187
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    aget-object v4, v0, v8

    aget-object v5, v0, v7

    move-object v0, v1

    move-object v1, v6

    move v2, p2

    move v3, p1

    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/code/engine/DataEngine;->findRoleDataWithArgs(Ljava/util/Map;IILjava/lang/String;Ljava/lang/String;)Ljava/util/List;

    .line 188
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    aget-object v4, v9, v8

    aget-object v5, v9, v7

    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/code/engine/DataEngine;->findRoleDataWithArgs(Ljava/util/Map;IILjava/lang/String;Ljava/lang/String;)Ljava/util/List;

    :cond_88
    :goto_88
    return-object v6
.end method

.method private getDateMap(I)Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "[F>;>;>;"
        }
    .end annotation

    .line 165
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x0

    .line 166
    invoke-direct {p0, p1, v1}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getDataMap(II)Ljava/util/Map;

    move-result-object v1

    const-string v2, "0"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    .line 167
    invoke-direct {p0, p1, v1}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getDataMap(II)Ljava/util/Map;

    move-result-object v1

    const-string v2, "1"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x2

    .line 168
    invoke-direct {p0, p1, v1}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getDataMap(II)Ljava/util/Map;

    move-result-object p1

    const-string v1, "2"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private getProfile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    .line 331
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/util/NetWorkUtil;->isNetworkConnected(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 332
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curRole:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v0

    int-to-long v2, v0

    const-string v0, "yyyy-MM-dd"

    const-string v4, "yyyyMMdd"

    invoke-static {p2, v0, v4}, Lcom/chipsea/code/util/TimeUtil;->dateFormatChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p3, v0, v4}, Lcom/chipsea/code/util/TimeUtil;->dateFormatChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x8

    move-object v4, p1

    invoke-virtual/range {v1 .. v7}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->getProfile(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 333
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    new-instance p2, Lcom/chipsea/btcontrol/fragment/TrendFragment$1;

    invoke-direct {p2, p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment$1;-><init>(Lcom/chipsea/btcontrol/fragment/TrendFragment;)V

    invoke-virtual {p1, p2}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    :cond_2f
    return-void
.end method

.method private initRoleDataIetmMap()V
    .registers 6

    .line 158
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->findRoleALL()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mRoleInfos:Ljava/util/ArrayList;

    .line 159
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/RoleInfo;

    .line 160
    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->roleDataItenMap:Ljava/util/Map;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getDateMap(I)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c

    :cond_3d
    return-void
.end method

.method private initValue()V
    .registers 3

    .line 150
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->initRoleDataIetmMap()V

    const/4 v0, 0x0

    .line 151
    iput v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curItemType:I

    .line 152
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->dateSelecte:Lcom/chipsea/view/button/ThreeSwitchButton;

    invoke-virtual {v1, v0}, Lcom/chipsea/view/button/ThreeSwitchButton;->setChecked(I)V

    .line 153
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getMainRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curRole:Lcom/chipsea/mode/RoleInfo;

    .line 154
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->setIcon()V

    return-void
.end method

.method private initView(Landroid/view/View;)V
    .registers 5

    .line 94
    new-instance v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;-><init>(Lcom/chipsea/btcontrol/fragment/TrendFragment;Lcom/chipsea/btcontrol/fragment/TrendFragment$1;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    .line 95
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataTtems:Ljava/util/List;

    .line 96
    sget v1, Lcom/leaone/btcontrol/main/R$id;->point1:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 97
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataTtems:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->point2:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 98
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataTtems:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->point3:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 99
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataTtems:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->point4:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 100
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataTtems:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->point5:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataTtems:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->point6:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 102
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataTtems:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->point7:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 103
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataTtems:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->point8:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 104
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->back:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->back:Landroid/widget/ImageView;

    .line 105
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->trend_head_image:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/CircleImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->role:Lcom/chipsea/view/CircleImageView;

    .line 106
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->trend_share:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->share:Landroid/widget/ImageView;

    .line 107
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->trend_date_selecte_left:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->left:Landroid/widget/ImageView;

    .line 108
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->trend_date_selecte_right:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->right:Landroid/widget/ImageView;

    .line 109
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->trend_date_time:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->selecteDate:Lcom/chipsea/view/text/CustomTextView;

    .line 110
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->trend_date_type:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->dateType:Lcom/chipsea/view/text/CustomTextView;

    .line 111
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->ternd_average:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->avageValue:Lcom/chipsea/view/text/CustomTextView;

    .line 112
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->trend_average_unit:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->avageUnit:Lcom/chipsea/view/text/CustomTextView;

    .line 113
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->trend_value_heigh:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->heightValue:Lcom/chipsea/view/text/CustomTextView;

    .line 114
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->trend_velue_low:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->lowValue:Lcom/chipsea/view/text/CustomTextView;

    .line 115
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->trend_compare_name:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->compareName:Lcom/chipsea/view/text/CustomTextView;

    .line 116
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->trend_compare_value:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->compareValue:Lcom/chipsea/view/text/CustomTextView;

    .line 117
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->trend_date:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->weightWalue:Lcom/chipsea/view/text/CustomTextView;

    .line 118
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->trend_weight_unit:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->weightValueUnit:Lcom/chipsea/view/text/CustomTextView;

    .line 119
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->trend_date_selecte:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/button/ThreeSwitchButton;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->dateSelecte:Lcom/chipsea/view/button/ThreeSwitchButton;

    .line 120
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->trend_role_name:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/SelecteScrollView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->roleNameScrollView:Lcom/chipsea/view/SelecteScrollView;

    .line 121
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->trend_chart:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/chipsea/view/CustomBarChart;

    iput-object p1, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->barChart:Lcom/chipsea/view/CustomBarChart;

    .line 122
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->back:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 123
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->role:Lcom/chipsea/view/CircleImageView;

    invoke-virtual {p1, p0}, Lcom/chipsea/view/CircleImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 124
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->share:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 125
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->left:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 126
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->right:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 127
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->roleNameScrollView:Lcom/chipsea/view/SelecteScrollView;

    invoke-virtual {p1, p0}, Lcom/chipsea/view/SelecteScrollView;->setOnScrollingListener(Lcom/chipsea/view/SelecteScrollView$OnScrollingListener;)V

    .line 128
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->dateSelecte:Lcom/chipsea/view/button/ThreeSwitchButton;

    invoke-virtual {p1, p0}, Lcom/chipsea/view/button/ThreeSwitchButton;->setOnChangedListener(Lcom/chipsea/code/listener/OnChangedListener;)V

    .line 130
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    .line 131
    new-instance p1, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    .line 133
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 134
    sget v0, Lcom/leaone/btcontrol/main/R$string;->trendWeightRecord:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 135
    sget v0, Lcom/leaone/btcontrol/main/R$string;->trendBMIRecord:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 136
    sget v0, Lcom/leaone/btcontrol/main/R$string;->trendFatRateRecord:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 137
    sget v0, Lcom/leaone/btcontrol/main/R$string;->trendVisceralFatRecord:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 138
    sget v0, Lcom/leaone/btcontrol/main/R$string;->trendMuscleRecord:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 139
    sget v0, Lcom/leaone/btcontrol/main/R$string;->trendBoneRecord:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 140
    sget v0, Lcom/leaone/btcontrol/main/R$string;->trendWaterRecord:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 141
    sget v0, Lcom/leaone/btcontrol/main/R$string;->trendMetabolismRecord:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 142
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->roleNameScrollView:Lcom/chipsea/view/SelecteScrollView;

    invoke-virtual {v0, p1}, Lcom/chipsea/view/SelecteScrollView;->setTexts(Ljava/util/ArrayList;)V

    .line 143
    new-instance p1, Lcom/chipsea/view/ChartMarkerView;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$layout;->custom_marker_view:I

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v2}, Lcom/chipsea/code/engine/DataEngine;->getWeightExchangeUnit()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v0, v1, v2}, Lcom/chipsea/view/ChartMarkerView;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->markerView:Lcom/chipsea/view/ChartMarkerView;

    .line 144
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->barChart:Lcom/chipsea/view/CustomBarChart;

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->markerView:Lcom/chipsea/view/ChartMarkerView;

    invoke-virtual {p1, v0}, Lcom/chipsea/view/CustomBarChart;->setMarkerView(Lcom/github/mikephil/charting/components/MarkerView;)V

    .line 145
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->roleDataItenMap:Ljava/util/Map;

    .line 146
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->initValue()V

    return-void
.end method

.method private setChartData()V
    .registers 8

    .line 408
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 410
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->roleDataItenMap:Ljava/util/Map;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curRole:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v3}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curDateType:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curStartDate:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 411
    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->roleDataItenMap:Ljava/util/Map;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curRole:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v5}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curDateType:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curLastStartDate:Ljava/lang/String;

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 412
    iget v4, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curDateType:I

    const/4 v5, 0x0

    if-nez v4, :cond_cd

    const/4 v5, 0x7

    .line 414
    sget v3, Lcom/leaone/btcontrol/main/R$string;->sun:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 415
    sget v3, Lcom/leaone/btcontrol/main/R$string;->mon:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 416
    sget v3, Lcom/leaone/btcontrol/main/R$string;->tue:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 417
    sget v3, Lcom/leaone/btcontrol/main/R$string;->wed:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 418
    sget v3, Lcom/leaone/btcontrol/main/R$string;->thu:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 419
    sget v3, Lcom/leaone/btcontrol/main/R$string;->fri:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 420
    sget v3, Lcom/leaone/btcontrol/main/R$string;->sat:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_111

    :cond_cd
    const/4 v6, 0x1

    if-ne v6, v4, :cond_f1

    .line 422
    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curStartDate:Ljava/lang/String;

    invoke-static {v4}, Lcom/chipsea/code/util/TimeUtil;->getDaysWithDate(Ljava/lang/String;)I

    move-result v4

    :goto_d6
    if-ge v5, v4, :cond_ef

    .line 424
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d6

    :cond_ef
    move v5, v4

    goto :goto_111

    :cond_f1
    const/4 v6, 0x2

    if-ne v6, v4, :cond_111

    const/16 v4, 0xd

    :goto_f6
    if-ge v5, v4, :cond_10f

    .line 429
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f6

    :cond_10f
    const/16 v5, 0xd

    :cond_111
    :goto_111
    if-eqz v1, :cond_11c

    .line 435
    iget v3, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curItemType:I

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    goto :goto_11e

    .line 437
    :cond_11c
    new-array v1, v5, [F

    :goto_11e
    if-eqz v2, :cond_129

    .line 440
    iget v3, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curItemType:I

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    goto :goto_12b

    .line 442
    :cond_129
    new-array v2, v5, [F

    .line 444
    :goto_12b
    iget-object v3, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v3, v3, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->barChart:Lcom/chipsea/view/CustomBarChart;

    invoke-virtual {v3, v1, v0}, Lcom/chipsea/view/CustomBarChart;->setItemData([FLjava/util/ArrayList;)V

    .line 445
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->barChart:Lcom/chipsea/view/CustomBarChart;

    invoke-virtual {v0, v2}, Lcom/chipsea/view/CustomBarChart;->setLastItemData([F)V

    return-void
.end method

.method private setIcon()V
    .registers 4

    .line 198
    new-instance v0, Lcom/chipsea/code/business/ImageBusiness;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chipsea/code/business/ImageBusiness;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->role:Lcom/chipsea/view/CircleImageView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curRole:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getIcon_image_path()Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/leaone/btcontrol/main/R$mipmap;->default_head_image:I

    invoke-static {v0, v1, v2}, Lcom/chipsea/code/business/ImageBusiness;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;I)V

    return-void
.end method

.method private setRoleDataMap()Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    .line 323
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->roleDataItenMap:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curRole:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curDateType:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curStartDate:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_8c

    .line 324
    iget-object v3, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->roleDataItenMap:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curRole:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v4}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curDateType:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/util/Map;

    iget v5, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curDateType:I

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curRole:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v6

    iget-object v7, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curStartDate:Ljava/lang/String;

    iget-object v8, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curEndTDate:Ljava/lang/String;

    invoke-virtual/range {v3 .. v8}, Lcom/chipsea/code/engine/DataEngine;->findRoleDataWithArgs(Ljava/util/Map;IILjava/lang/String;Ljava/lang/String;)Ljava/util/List;

    .line 325
    :cond_8c
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->roleDataItenMap:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curRole:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v3}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curDateType:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curLastStartDate:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_118

    .line 326
    iget-object v3, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->roleDataItenMap:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curRole:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v4}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curDateType:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/util/Map;

    iget v5, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curDateType:I

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curRole:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v6

    iget-object v7, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curLastStartDate:Ljava/lang/String;

    iget-object v8, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curLastEndTDate:Ljava/lang/String;

    invoke-virtual/range {v3 .. v8}, Lcom/chipsea/code/engine/DataEngine;->findRoleDataWithArgs(Ljava/util/Map;IILjava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_118
    const/4 v0, 0x0

    return-object v0
.end method

.method private setView()V
    .registers 10

    .line 206
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->setChartData()V

    .line 208
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    if-eqz v0, :cond_1ec

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curRole:Lcom/chipsea/mode/RoleInfo;

    if-nez v0, :cond_d

    goto/16 :goto_1ec

    .line 210
    :cond_d
    new-instance v0, Ljava/text/DecimalFormatSymbols;

    invoke-direct {v0}, Ljava/text/DecimalFormatSymbols;-><init>()V

    const/16 v1, 0x2e

    .line 211
    invoke-virtual {v0, v1}, Ljava/text/DecimalFormatSymbols;->setDecimalSeparator(C)V

    .line 213
    new-instance v1, Ljava/text/DecimalFormat;

    const-string v2, "##0.0"

    invoke-direct {v1, v2, v0}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    .line 214
    iget v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curItemType:I

    const/4 v2, 0x1

    const-string v3, ""

    if-eqz v0, :cond_b0

    const/4 v4, 0x5

    if-ne v0, v4, :cond_2a

    goto/16 :goto_b0

    .line 225
    :cond_2a
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->avageValue:Lcom/chipsea/view/text/CustomTextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v5, v5, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->barChart:Lcom/chipsea/view/CustomBarChart;

    invoke-virtual {v5}, Lcom/chipsea/view/CustomBarChart;->getAverage()F

    move-result v5

    float-to-double v5, v5

    invoke-virtual {v1, v5, v6}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 226
    iget v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curItemType:I

    const/4 v4, 0x7

    const-string v5, "%"

    if-ne v0, v4, :cond_60

    .line 227
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->avageUnit:Lcom/chipsea/view/text/CustomTextView;

    sget v4, Lcom/leaone/btcontrol/main/R$string;->metabolismUnit:I

    invoke-virtual {v0, v4}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    goto :goto_71

    :cond_60
    if-ne v0, v2, :cond_6a

    .line 229
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->avageUnit:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, v3}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_71

    .line 231
    :cond_6a
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->avageUnit:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, v5}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 233
    :goto_71
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->heightValue:Lcom/chipsea/view/text/CustomTextView;

    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v4, v4, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->barChart:Lcom/chipsea/view/CustomBarChart;

    invoke-virtual {v4}, Lcom/chipsea/view/CustomBarChart;->getYMMax()F

    move-result v4

    float-to-double v6, v4

    invoke-virtual {v1, v6, v7}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 234
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->lowValue:Lcom/chipsea/view/text/CustomTextView;

    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v4, v4, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->barChart:Lcom/chipsea/view/CustomBarChart;

    invoke-virtual {v4}, Lcom/chipsea/view/CustomBarChart;->getYMMin()F

    move-result v4

    float-to-double v6, v4

    invoke-virtual {v1, v6, v7}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 235
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->compareName:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getCompareName()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    .line 236
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->compareValue:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {p0, v5}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getCompareValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_120

    .line 215
    :cond_b0
    :goto_b0
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->avageValue:Lcom/chipsea/view/text/CustomTextView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v4, v4, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->barChart:Lcom/chipsea/view/CustomBarChart;

    invoke-virtual {v4}, Lcom/chipsea/view/CustomBarChart;->getAverage()F

    move-result v4

    invoke-virtual {v1, v4, v3, v2}, Lcom/chipsea/code/engine/DataEngine;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 217
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->avageUnit:Lcom/chipsea/view/text/CustomTextView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v1}, Lcom/chipsea/code/engine/DataEngine;->getWeightExchangeUnit()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 219
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->heightValue:Lcom/chipsea/view/text/CustomTextView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v4, v4, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->barChart:Lcom/chipsea/view/CustomBarChart;

    invoke-virtual {v4}, Lcom/chipsea/view/CustomBarChart;->getYMMax()F

    move-result v4

    invoke-virtual {v1, v4, v3, v2}, Lcom/chipsea/code/engine/DataEngine;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 221
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->lowValue:Lcom/chipsea/view/text/CustomTextView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v4, v4, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->barChart:Lcom/chipsea/view/CustomBarChart;

    invoke-virtual {v4}, Lcom/chipsea/view/CustomBarChart;->getYMMin()F

    move-result v4

    invoke-virtual {v1, v4, v3, v2}, Lcom/chipsea/code/engine/DataEngine;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 222
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->compareName:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getCompareName()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    .line 223
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->compareValue:Lcom/chipsea/view/text/CustomTextView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v1}, Lcom/chipsea/code/engine/DataEngine;->getWeightExchangeUnit()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getCompareValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 238
    :goto_120
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->weightWalue:Lcom/chipsea/view/text/CustomTextView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->barChart:Lcom/chipsea/view/CustomBarChart;

    invoke-virtual {v1}, Lcom/chipsea/view/CustomBarChart;->valid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 241
    iget v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curDateType:I

    const-string v1, "yyyy-MM-dd"

    if-nez v0, :cond_170

    .line 242
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/leaone/btcontrol/main/R$string;->time_format_style1:I

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 243
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curStartDate:Ljava/lang/String;

    invoke-static {v4, v1, v0}, Lcom/chipsea/code/util/TimeUtil;->dateFormatChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " ~ "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curEndTDate:Ljava/lang/String;

    invoke-static {v4, v1, v0}, Lcom/chipsea/code/util/TimeUtil;->dateFormatChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 244
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->weightValueUnit:Lcom/chipsea/view/text/CustomTextView;

    sget v2, Lcom/leaone/btcontrol/main/R$string;->day:I

    invoke-virtual {p0, v2}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1de

    :cond_170
    if-ne v0, v2, :cond_199

    .line 246
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/leaone/btcontrol/main/R$string;->time_format_style2:I

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 247
    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curStartDate:Ljava/lang/String;

    invoke-static {v2, v1, v0}, Lcom/chipsea/code/util/TimeUtil;->dateFormatChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 248
    sget v0, Lcom/leaone/btcontrol/main/R$string;->day:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 249
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->weightValueUnit:Lcom/chipsea/view/text/CustomTextView;

    sget v2, Lcom/leaone/btcontrol/main/R$string;->day:I

    invoke-virtual {p0, v2}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    :goto_195
    move-object v8, v3

    move-object v3, v0

    move-object v0, v8

    goto :goto_1de

    :cond_199
    const/4 v2, 0x2

    if-ne v0, v2, :cond_1dd

    .line 251
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/leaone/btcontrol/main/R$string;->time_format_style2:I

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 252
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curStartDate:Ljava/lang/String;

    invoke-static {v3, v1, v0}, Lcom/chipsea/code/util/TimeUtil;->dateFormatChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curEndTDate:Ljava/lang/String;

    invoke-static {v3, v1, v0}, Lcom/chipsea/code/util/TimeUtil;->dateFormatChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 253
    sget v0, Lcom/leaone/btcontrol/main/R$string;->week:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 254
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->weightValueUnit:Lcom/chipsea/view/text/CustomTextView;

    sget v2, Lcom/leaone/btcontrol/main/R$string;->week:I

    invoke-virtual {p0, v2}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_195

    :cond_1dd
    move-object v0, v3

    .line 256
    :goto_1de
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->dateType:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v1, v3}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 257
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->selecteDate:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v1, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1ec
    :goto_1ec
    return-void
.end method

.method private update()V
    .registers 1

    .line 202
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->setView()V

    return-void
.end method


# virtual methods
.method public OnChanged(Landroid/view/View;I)V
    .registers 5

    .line 449
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curDateType:I

    const/4 p2, 0x0

    const/4 v0, 0x1

    if-nez p1, :cond_2f

    .line 452
    invoke-static {}, Lcom/chipsea/code/util/TimeUtil;->getCurDate()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->getWeekDateRange(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 453
    aget-object v1, p1, p2

    iput-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curStartDate:Ljava/lang/String;

    .line 454
    aget-object p1, p1, v0

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curEndTDate:Ljava/lang/String;

    .line 455
    invoke-static {v1}, Lcom/chipsea/code/util/TimeUtil;->minusOneDay(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->getWeekDateRange(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 456
    aget-object p2, p1, p2

    iput-object p2, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curLastStartDate:Ljava/lang/String;

    .line 457
    aget-object p1, p1, v0

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curLastEndTDate:Ljava/lang/String;

    goto :goto_78

    :cond_2f
    if-ne v0, p1, :cond_52

    .line 459
    invoke-static {}, Lcom/chipsea/code/util/TimeUtil;->getCurDate()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->getMonthDateRange(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 460
    aget-object v1, p1, p2

    iput-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curStartDate:Ljava/lang/String;

    .line 461
    aget-object p1, p1, v0

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curEndTDate:Ljava/lang/String;

    .line 462
    invoke-static {v1}, Lcom/chipsea/code/util/TimeUtil;->minusOneDay(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->getMonthDateRange(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 463
    aget-object p2, p1, p2

    iput-object p2, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curLastStartDate:Ljava/lang/String;

    .line 464
    aget-object p1, p1, v0

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curLastEndTDate:Ljava/lang/String;

    goto :goto_78

    :cond_52
    const/4 v1, 0x2

    if-ne v1, p1, :cond_78

    .line 467
    invoke-static {}, Lcom/chipsea/code/util/TimeUtil;->getCurDate()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->getQuarterDateRange(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 468
    aget-object v1, p1, p2

    iput-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curStartDate:Ljava/lang/String;

    .line 469
    aget-object p1, p1, v0

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curEndTDate:Ljava/lang/String;

    .line 470
    invoke-static {v1}, Lcom/chipsea/code/util/TimeUtil;->minusOneDay(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->getQuarterDateRange(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 471
    aget-object p2, p1, p2

    iput-object p2, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curLastStartDate:Ljava/lang/String;

    .line 472
    aget-object p1, p1, v0

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curLastEndTDate:Ljava/lang/String;

    const-string p1, "week"

    goto :goto_7a

    :cond_78
    :goto_78
    const-string p1, "day"

    .line 475
    :goto_7a
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->setRoleDataMap()Ljava/util/List;

    move-result-object p2

    if-eqz p2, :cond_86

    .line 476
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-nez p2, :cond_8d

    .line 477
    :cond_86
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curLastStartDate:Ljava/lang/String;

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curLastEndTDate:Ljava/lang/String;

    invoke-direct {p0, p1, p2, v0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getProfile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 479
    :cond_8d
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->update()V

    return-void
.end method

.method public getCompareName()I
    .registers 3

    .line 309
    iget v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curDateType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    .line 310
    sget v0, Lcom/leaone/btcontrol/main/R$string;->trendCompareLastMonth:I

    return v0

    :cond_8
    const/4 v1, 0x2

    if-ne v0, v1, :cond_e

    .line 312
    sget v0, Lcom/leaone/btcontrol/main/R$string;->trendCompareLastQuarter:I

    return v0

    .line 314
    :cond_e
    sget v0, Lcom/leaone/btcontrol/main/R$string;->trendCompareLastWeek:I

    return v0
.end method

.method public getCompareValue(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 285
    new-instance v0, Ljava/text/DecimalFormatSymbols;

    invoke-direct {v0}, Ljava/text/DecimalFormatSymbols;-><init>()V

    const/16 v1, 0x2e

    .line 286
    invoke-virtual {v0, v1}, Ljava/text/DecimalFormatSymbols;->setDecimalSeparator(C)V

    .line 288
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->barChart:Lcom/chipsea/view/CustomBarChart;

    invoke-virtual {v1}, Lcom/chipsea/view/CustomBarChart;->getAverage()F

    move-result v1

    .line 289
    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v2, v2, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->barChart:Lcom/chipsea/view/CustomBarChart;

    invoke-virtual {v2}, Lcom/chipsea/view/CustomBarChart;->getLasAverage()F

    move-result v2

    sub-float v3, v1, v2

    const/4 v4, 0x0

    cmpl-float v5, v2, v4

    if-eqz v5, :cond_7d

    .line 291
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v5

    invoke-static {v5, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_7d

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-nez v1, :cond_36

    goto :goto_7d

    :cond_36
    const-string v1, "##0.0"

    const-string v2, "%"

    cmpl-float v4, v3, v4

    if-lez v4, :cond_67

    .line 294
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_62

    .line 295
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "+"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    new-instance v2, Ljava/text/DecimalFormat;

    invoke-direct {v2, v1, v0}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    float-to-double v0, v3

    invoke-virtual {v2, v0, v1}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 297
    :cond_62
    invoke-direct {p0, v3}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getCompareValueEx(F)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 300
    :cond_67
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_78

    .line 301
    new-instance p1, Ljava/text/DecimalFormat;

    invoke-direct {p1, v1, v0}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    float-to-double v0, v3

    invoke-virtual {p1, v0, v1}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 303
    :cond_78
    invoke-direct {p0, v3}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getCompareValueEx(F)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7d
    :goto_7d
    const-string p1, "- -"

    return-object p1
.end method

.method public onChanged(Lcom/chipsea/view/SelecteScrollView;I)V
    .registers 5

    .line 556
    iput p2, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curItemType:I

    .line 557
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->markerView:Lcom/chipsea/view/ChartMarkerView;

    invoke-virtual {p1, p2}, Lcom/chipsea/view/ChartMarkerView;->setCurItem(I)V

    .line 558
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->setRoleDataMap()Ljava/util/List;

    .line 559
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->update()V

    const/4 p1, 0x0

    .line 560
    :goto_e
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataTtems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_36

    if-ne p1, p2, :cond_26

    .line 562
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataTtems:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    sget v1, Lcom/leaone/btcontrol/main/R$drawable;->trend_item_on:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_33

    .line 564
    :cond_26
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mDataTtems:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    sget v1, Lcom/leaone/btcontrol/main/R$drawable;->trend_item_off:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    :goto_33
    add-int/lit8 p1, p1, 0x1

    goto :goto_e

    :cond_36
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 10

    const-wide/16 v0, 0x1f4

    .line 489
    invoke-static {v0, v1}, Lcom/chipsea/code/util/ScreenUtils;->isFastClick(J)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 492
    :cond_9
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->back:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_18

    .line 493
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->finish()V

    goto/16 :goto_147

    .line 494
    :cond_18
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->share:Landroid/widget/ImageView;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_2a

    .line 495
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {p1, v0, v1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->onShare(Landroid/app/Activity;Landroid/widget/ScrollView;)V

    goto/16 :goto_147

    .line 496
    :cond_2a
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->role:Lcom/chipsea/view/CircleImageView;

    if-ne p1, v0, :cond_59

    .line 497
    iput-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mRoleGridDialog:Lcom/chipsea/view/dialog/RoleGridDialog;

    .line 498
    new-instance p1, Lcom/chipsea/view/dialog/RoleGridDialog;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mRoleInfos:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v2, v2, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->roleNameScrollView:Lcom/chipsea/view/SelecteScrollView;

    invoke-virtual {v2}, Lcom/chipsea/view/SelecteScrollView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3f666666    # 0.9f

    mul-float v2, v2, v3

    float-to-int v2, v2

    const/4 v3, -0x2

    invoke-direct {p1, v0, v1, v2, v3}, Lcom/chipsea/view/dialog/RoleGridDialog;-><init>(Landroid/content/Context;Ljava/util/ArrayList;II)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mRoleGridDialog:Lcom/chipsea/view/dialog/RoleGridDialog;

    .line 499
    invoke-virtual {p1, p0}, Lcom/chipsea/view/dialog/RoleGridDialog;->setOnGridItemClicklisenter(Lcom/chipsea/code/listener/OnGridItemClicklisenter;)V

    .line 500
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mRoleGridDialog:Lcom/chipsea/view/dialog/RoleGridDialog;

    invoke-virtual {p1}, Lcom/chipsea/view/dialog/RoleGridDialog;->showDialog()V

    goto/16 :goto_147

    .line 501
    :cond_59
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->left:Landroid/widget/ImageView;

    const/4 v1, 0x2

    const-wide/16 v2, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne p1, v0, :cond_e0

    .line 503
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curStartDate:Ljava/lang/String;

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curRole:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getCreate_time()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/chipsea/code/util/TimeUtil;->compareTime(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v6

    cmp-long p1, v6, v2

    if-gtz p1, :cond_82

    .line 504
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/main/R$string;->trendNoDataMore:I

    invoke-static {p1, v0, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 507
    :cond_82
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curLastStartDate:Ljava/lang/String;

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curStartDate:Ljava/lang/String;

    .line 508
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curLastEndTDate:Ljava/lang/String;

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curEndTDate:Ljava/lang/String;

    .line 510
    iget v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curDateType:I

    if-nez v0, :cond_9f

    .line 511
    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->minusOneDay(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->getWeekDateRange(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 512
    aget-object v0, p1, v5

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curLastStartDate:Ljava/lang/String;

    .line 513
    aget-object p1, p1, v4

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curLastEndTDate:Ljava/lang/String;

    goto :goto_c7

    :cond_9f
    if-ne v4, v0, :cond_b2

    .line 515
    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->minusOneDay(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->getMonthDateRange(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 516
    aget-object v0, p1, v5

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curLastStartDate:Ljava/lang/String;

    .line 517
    aget-object p1, p1, v4

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curLastEndTDate:Ljava/lang/String;

    goto :goto_c7

    :cond_b2
    if-ne v1, v0, :cond_c7

    .line 520
    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->minusOneDay(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->getQuarterDateRange(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 521
    aget-object v0, p1, v5

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curLastStartDate:Ljava/lang/String;

    .line 522
    aget-object p1, p1, v4

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curLastEndTDate:Ljava/lang/String;

    const-string p1, "week"

    goto :goto_c9

    :cond_c7
    :goto_c7
    const-string p1, "day"

    .line 525
    :goto_c9
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->setRoleDataMap()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_d5

    .line 526
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_dc

    .line 527
    :cond_d5
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curLastStartDate:Ljava/lang/String;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curLastEndTDate:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v1}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getProfile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 529
    :cond_dc
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->update()V

    goto :goto_147

    .line 530
    :cond_e0
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->right:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_147

    .line 532
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curEndTDate:Ljava/lang/String;

    invoke-static {}, Lcom/chipsea/code/util/TimeUtil;->getCurDate()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/chipsea/code/util/TimeUtil;->compareTime(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v6

    cmp-long p1, v6, v2

    if-ltz p1, :cond_102

    .line 533
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/main/R$string;->trendNoDataMore:I

    invoke-static {p1, v0, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 536
    :cond_102
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curStartDate:Ljava/lang/String;

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curLastStartDate:Ljava/lang/String;

    .line 537
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curEndTDate:Ljava/lang/String;

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curLastEndTDate:Ljava/lang/String;

    .line 538
    iget v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curDateType:I

    if-nez v0, :cond_11f

    .line 539
    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->addOneDay(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->getWeekDateRange(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 540
    aget-object v0, p1, v5

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curStartDate:Ljava/lang/String;

    .line 541
    aget-object p1, p1, v4

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curEndTDate:Ljava/lang/String;

    goto :goto_144

    :cond_11f
    if-ne v4, v0, :cond_132

    .line 543
    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->addOneDay(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->getMonthDateRange(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 544
    aget-object v0, p1, v5

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curStartDate:Ljava/lang/String;

    .line 545
    aget-object p1, p1, v4

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curEndTDate:Ljava/lang/String;

    goto :goto_144

    :cond_132
    if-ne v1, v0, :cond_144

    .line 547
    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->addOneDay(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->getQuarterDateRange(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 548
    aget-object v0, p1, v5

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curStartDate:Ljava/lang/String;

    .line 549
    aget-object p1, p1, v4

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curEndTDate:Ljava/lang/String;

    .line 551
    :cond_144
    :goto_144
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->update()V

    :cond_147
    :goto_147
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5

    .line 88
    sget p3, Lcom/leaone/btcontrol/main/R$layout;->fragment_trend:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 89
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->initView(Landroid/view/View;)V

    return-object p1
.end method

.method public onItemClick(Lcom/chipsea/mode/RoleInfo;I)V
    .registers 4

    .line 483
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;

    iget-object p2, p2, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->dateSelecte:Lcom/chipsea/view/button/ThreeSwitchButton;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lcom/chipsea/view/button/ThreeSwitchButton;->setChecked(I)V

    .line 484
    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment;->curRole:Lcom/chipsea/mode/RoleInfo;

    .line 485
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->setIcon()V

    return-void
.end method

.method public onScrollingFinished(Lcom/chipsea/view/SelecteScrollView;I)V
    .registers 3

    return-void
.end method

.method public onScrollingStarted(Lcom/chipsea/view/SelecteScrollView;)V
    .registers 2

    return-void
.end method
