.class public Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;
.super Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;
.source "HistoryDataAdpter.java"

# interfaces
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "HistoryDataAdpter"

.field private static final TYPE_CHILD:I = 0x5a3f51c

.field private static final TYPE_DATA:I = 0x2eefaa

.field private static final TYPE_TOP:I = 0x9


# instance fields
.field private baseInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chipsea/mode/BaseInfo;",
            ">;"
        }
    .end annotation
.end field

.field private context:Landroid/content/Context;

.field private dataInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation
.end field

.field public dynamicHeadViewHolder:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

.field private dynamicStateSet:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$DynamicStateSet;

.field private headImg:Landroid/widget/ImageView;

.field private httpsBusiness:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

.field private isfist:Z

.field private name:Landroid/widget/TextView;

.field private recyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

.field private roleInfo:Lcom/chipsea/mode/RoleInfo;

.field private saveData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation
.end field

.field private topPosition:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/chipsea/view/complexlistview/LRecyclerView;Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$DynamicStateSet;Landroid/widget/TextView;Landroid/widget/ImageView;)V
    .registers 6

    .line 68
    invoke-direct {p0}, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;-><init>()V

    .line 69
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->context:Landroid/content/Context;

    .line 70
    iput-object p2, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->recyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    .line 71
    invoke-static {p1}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p2

    invoke-virtual {p2}, Lcom/chipsea/code/engine/DataEngine;->getCurRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object p2

    iput-object p2, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    .line 72
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    .line 73
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->dataInfos:Ljava/util/List;

    .line 74
    iput-object p3, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->dynamicStateSet:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$DynamicStateSet;

    .line 75
    iput-object p4, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->name:Landroid/widget/TextView;

    .line 76
    iput-object p5, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->headImg:Landroid/widget/ImageView;

    .line 77
    new-instance p2, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-direct {p2, p1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->httpsBusiness:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    .line 78
    invoke-virtual {p2, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    return-void
.end method

.method static synthetic access$002(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;I)I
    .registers 2

    .line 49
    iput p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->topPosition:I

    return p1
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;)Landroid/content/Context;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$400(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;I)V
    .registers 2

    .line 49
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->expanded(I)V

    return-void
.end method

.method static synthetic access$500(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;)Ljava/util/List;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$600(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 2

    .line 49
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->removeRoleData(Lcom/chipsea/mode/RoleDataInfo;)V

    return-void
.end method

.method static synthetic access$700(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;)Lcom/chipsea/btcontrol/helper/HttpsBusiness;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->httpsBusiness:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    return-object p0
.end method

.method private deleteLastExpanded(I)V
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 200
    :goto_2
    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2c

    .line 201
    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Lcom/chipsea/btcontrol/helper/RoleDataItemParamSet;

    if-eqz v2, :cond_29

    if-eq v1, p1, :cond_29

    .line 203
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    add-int/lit8 v2, v1, -0x1

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleDataInfo;->setExpanded(Z)V

    .line 204
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_2c

    :cond_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_2c
    :goto_2c
    return-void
.end method

.method private expanded(I)V
    .registers 5

    .line 164
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 165
    :cond_9
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le p1, v0, :cond_12

    return-void

    .line 168
    :cond_12
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/RoleDataInfo;

    add-int/lit8 v0, v0, -0x1

    if-ne p1, v0, :cond_2d

    add-int/lit8 p1, p1, 0x1

    .line 171
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    invoke-direct {p0, v1}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->paseRoleData(Lcom/chipsea/mode/RoleDataInfo;)Lcom/chipsea/mode/BaseInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 172
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->deleteLastExpanded(I)V

    goto :goto_4e

    .line 174
    :cond_2d
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    add-int/lit8 v2, p1, 0x1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/BaseInfo;

    .line 175
    instance-of v0, v0, Lcom/chipsea/mode/RoleDataInfo;

    if-eqz v0, :cond_49

    .line 177
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    invoke-direct {p0, v1}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->paseRoleData(Lcom/chipsea/mode/RoleDataInfo;)Lcom/chipsea/mode/BaseInfo;

    move-result-object v0

    invoke-interface {p1, v2, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 178
    invoke-direct {p0, v2}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->deleteLastExpanded(I)V

    move p1, v2

    goto :goto_4e

    .line 181
    :cond_49
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 184
    :goto_4e
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->notifyDataSetChanged()V

    .line 185
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->scrollTo(I)V

    return-void
.end method

.method private init(Z)V
    .registers 4

    if-eqz p1, :cond_1a

    .line 143
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->dataInfos:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1a

    .line 144
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/RoleDataInfo;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lcom/chipsea/mode/RoleDataInfo;->setExpanded(Z)V

    .line 145
    invoke-direct {p0, v0}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->expanded(I)V

    :cond_1a
    return-void
.end method

.method private pareRoleData(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_3

    return-void

    .line 152
    :cond_3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    return-void

    :cond_a
    const/4 v0, 0x0

    .line 153
    :goto_b
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1d

    .line 154
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    :cond_1d
    return-void
.end method

.method private paseRoleData(Lcom/chipsea/mode/RoleDataInfo;)Lcom/chipsea/mode/BaseInfo;
    .registers 5

    .line 212
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->context:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->weightParse(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;)Ljava/util/List;

    move-result-object v0

    .line 213
    invoke-static {p1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->judgeRlAndBw(Lcom/chipsea/mode/RoleDataInfo;)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 214
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-static {v1, p1, v2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->r1Parse(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_2c

    .line 216
    :cond_18
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2c

    .line 217
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-static {v1, p1, v2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->fatParse(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 220
    :cond_2c
    :goto_2c
    new-instance v1, Lcom/chipsea/btcontrol/helper/RoleDataItemParamSet;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParamSet;-><init>()V

    .line 221
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParamSet;->setTime(Ljava/lang/String;)V

    .line 222
    invoke-virtual {v1, v0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParamSet;->setItemParams(Ljava/util/List;)V

    return-object v1
.end method

.method private removeRoleData(Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 8

    .line 91
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->dataInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 92
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->dataInfos:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/RoleDataInfo;

    .line 93
    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/chipsea/code/util/TimeUtil;->getTimestamp(Ljava/lang/String;)J

    move-result-wide v1

    .line 94
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/chipsea/code/util/TimeUtil;->getTimestamp(Ljava/lang/String;)J

    move-result-wide v3

    cmp-long v5, v1, v3

    if-nez v5, :cond_30

    .line 96
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->dataInfos:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_79

    :cond_30
    if-gez v5, :cond_54

    const/4 v1, 0x0

    :goto_33
    if-ge v1, v0, :cond_79

    .line 99
    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->dataInfos:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_51

    .line 100
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->dataInfos:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_79

    :cond_51
    add-int/lit8 v1, v1, 0x1

    goto :goto_33

    :cond_54
    add-int/lit8 v0, v0, 0x1

    .line 105
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->dataInfos:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_79

    .line 106
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->dataInfos:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_54

    .line 107
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->dataInfos:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_79
    :goto_79
    return-void
.end method

.method private scrollTo(I)V
    .registers 3

    .line 189
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->recyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    if-eqz v0, :cond_7

    .line 190
    invoke-virtual {v0, p1}, Lcom/chipsea/view/complexlistview/LRecyclerView;->smoothScrollToPosition(I)V

    :cond_7
    return-void
.end method


# virtual methods
.method public clearData()V
    .registers 2

    .line 86
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 87
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->dataInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public getData()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    .line 82
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->dataInfos:Ljava/util/List;

    return-object v0
.end method

.method public getItemId(I)J
    .registers 4

    .line 278
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/BaseInfo;

    invoke-interface {p1}, Lcom/chipsea/mode/BaseInfo;->getTime()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->getTimestamp(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method protected getLItemCount()I
    .registers 2

    .line 258
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_c

    :cond_6
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    :goto_c
    return v0
.end method

.method protected getLItemViewType(I)I
    .registers 3

    if-nez p1, :cond_5

    const/16 p1, 0x9

    return p1

    .line 267
    :cond_5
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    add-int/lit8 p1, p1, -0x1

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/chipsea/mode/RoleDataInfo;

    if-eqz v0, :cond_14

    .line 268
    sget p1, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->TYPE_DATA:I

    return p1

    .line 269
    :cond_14
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    instance-of p1, p1, Lcom/chipsea/btcontrol/helper/RoleDataItemParamSet;

    if-eqz p1, :cond_21

    .line 270
    sget p1, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->TYPE_CHILD:I

    return p1

    :cond_21
    const/4 p1, -0x1

    return p1
.end method

.method public getTopPosition()I
    .registers 2

    .line 282
    iget v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->topPosition:I

    return v0
.end method

.method protected onBindLViewHolder(Lcom/chipsea/view/complexlistview/BaseHolder;I)V
    .registers 4

    .line 243
    instance-of v0, p1, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;

    if-eqz v0, :cond_14

    .line 244
    check-cast p1, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    add-int/lit8 p2, p2, -0x1

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p1, v0, p2}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->refreshData(Lcom/chipsea/mode/RoleDataInfo;I)V

    goto :goto_4c

    .line 245
    :cond_14
    instance-of v0, p1, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildGridViewHolder;

    if-eqz v0, :cond_2c

    .line 246
    check-cast p1, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildGridViewHolder;

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    add-int/lit8 p2, p2, -0x1

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/btcontrol/helper/RoleDataItemParamSet;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParamSet;->getItemParams()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildGridViewHolder;->refreshData(Ljava/util/List;I)V

    goto :goto_4c

    .line 247
    :cond_2c
    instance-of v0, p1, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

    if-eqz v0, :cond_4c

    .line 248
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_46

    .line 249
    check-cast p1, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p1, v0, p2}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->refreshData(Ljava/lang/Object;I)V

    goto :goto_4c

    .line 251
    :cond_46
    check-cast p1, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->refreshData(Ljava/lang/Object;I)V

    :cond_4c
    :goto_4c
    return-void
.end method

.method public onCreateLViewHolder(Landroid/view/ViewGroup;I)Lcom/chipsea/view/complexlistview/BaseHolder;
    .registers 6

    const/16 v0, 0x9

    if-ne p2, v0, :cond_12

    .line 229
    new-instance p2, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->dynamicStateSet:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$DynamicStateSet;

    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->name:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->headImg:Landroid/widget/ImageView;

    invoke-direct {p2, p1, v0, v1, v2}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;-><init>(Landroid/view/ViewGroup;Lcom/chipsea/btcontrol/helper/HeadParm;Landroid/widget/TextView;Landroid/widget/ImageView;)V

    iput-object p2, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->dynamicHeadViewHolder:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

    return-object p2

    .line 232
    :cond_12
    sget v0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->TYPE_DATA:I

    if-ne p2, v0, :cond_1c

    .line 233
    new-instance p2, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;

    invoke-direct {p2, p0, p1}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;-><init>(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;Landroid/view/ViewGroup;)V

    return-object p2

    .line 234
    :cond_1c
    sget v0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->TYPE_CHILD:I

    if-ne p2, v0, :cond_26

    .line 235
    new-instance p2, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildGridViewHolder;

    invoke-direct {p2, p1}, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildGridViewHolder;-><init>(Landroid/view/ViewGroup;)V

    return-object p2

    :cond_26
    const/4 p1, 0x0

    return-object p1
.end method

.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 3

    return-void
.end method

.method public setData(Ljava/util/List;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;Z)V"
        }
    .end annotation

    if-eqz p1, :cond_7

    .line 128
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->dataInfos:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 130
    :cond_7
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->notifyDataSetChanged()V

    .line 131
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->pareRoleData(Ljava/util/List;)V

    .line 132
    invoke-direct {p0, p2}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->init(Z)V

    return-void
.end method

.method public updata(Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 4

    const/4 v0, 0x1

    .line 115
    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleDataInfo;->setExpanded(Z)V

    .line 116
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->dataInfos:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 117
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->baseInfos:Ljava/util/List;

    invoke-interface {v0, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 118
    invoke-direct {p0, v1}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->expanded(I)V

    return-void
.end method

.method public updataHead(Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 4

    const/4 v0, 0x1

    .line 122
    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleDataInfo;->setExpanded(Z)V

    .line 123
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->dynamicHeadViewHolder:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->refreshData(Ljava/lang/Object;I)V

    return-void
.end method
