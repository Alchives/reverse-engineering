.class public Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;
.super Lcom/chipsea/btcontrol/activity/CommonActivity;
.source "WeightMatchingActivity.java"


# static fields
.field public static final RESULT_FALG:I = 0x3e9

.field public static final TAG:Ljava/lang/String; = "WeightMatchingActivity"


# instance fields
.field private checkBox:Landroid/widget/CheckBox;

.field private entities:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation
.end field

.field private gridAdapter:Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;

.field private gridView:Landroid/widget/LinearLayout;

.field private handler:Landroid/os/Handler;

.field private recyclerAdapter:Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;

.field private recyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private roleInfos:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;"
        }
    .end annotation
.end field

.field private tmpEntities:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/json/WeightTmpEntity;",
            ">;"
        }
    .end annotation
.end field

.field private unit:Lcom/chipsea/view/text/CustomTextView;

.field upDateApi:Lcom/chipsea/code/listener/ApiImplListener;

.field private upLoadData:Lcom/chipsea/btcontrol/helper/HttpsBusiness;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 41
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;-><init>()V

    .line 96
    new-instance v0, Landroid/os/Handler;

    new-instance v1, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$2;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$2;-><init>(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;)V

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->handler:Landroid/os/Handler;

    .line 188
    new-instance v0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$5;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$5;-><init>(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->upDateApi:Lcom/chipsea/code/listener/ApiImplListener;

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;)Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->recyclerAdapter:Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;

    return-object p0
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;)Ljava/util/ArrayList;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->tmpEntities:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$102(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 2

    .line 41
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->tmpEntities:Ljava/util/ArrayList;

    return-object p1
.end method

.method static synthetic access$200(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;)Landroid/os/Handler;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$300(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;)Ljava/util/ArrayList;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->entities:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$302(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 2

    .line 41
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->entities:Ljava/util/ArrayList;

    return-object p1
.end method

.method static synthetic access$400(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;)Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->gridAdapter:Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;

    return-object p0
.end method

.method static synthetic access$500(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;Lcom/chipsea/mode/RoleInfo;)V
    .registers 2

    .line 41
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->fillData(Lcom/chipsea/mode/RoleInfo;)V

    return-void
.end method

.method private checkChangeListener()V
    .registers 3

    .line 78
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->checkBox:Landroid/widget/CheckBox;

    new-instance v1, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$1;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$1;-><init>(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method private deleteList(Lcom/chipsea/mode/RoleInfo;)V
    .registers 3

    .line 159
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->recyclerAdapter:Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->getSelected()Ljava/util/ArrayList;

    move-result-object p1

    .line 160
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->recyclerAdapter:Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->deleteNotify()V

    const/4 v0, -0x1

    .line 161
    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->setResult(I)V

    .line 162
    invoke-static {p0}, Lcom/chipsea/code/db/WeightTmpDB;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/WeightTmpDB;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/chipsea/code/db/WeightTmpDB;->remove(Ljava/util/ArrayList;)V

    return-void
.end method

.method private fillData(Lcom/chipsea/mode/RoleInfo;)V
    .registers 4

    .line 175
    invoke-static {p0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->entities:Ljava/util/ArrayList;

    invoke-virtual {v0, v1, p1}, Lcom/chipsea/code/util/StandardUtil;->fillFatWithImpedance(Ljava/util/ArrayList;Lcom/chipsea/mode/RoleInfo;)V

    .line 176
    invoke-static {p0}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->entities:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcom/chipsea/code/db/RoleDataDBUtil;->createListRoleData(Ljava/util/ArrayList;)V

    .line 177
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->entities:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcom/chipsea/code/engine/DataEngine;->parseRoleData(Ljava/util/List;)V

    .line 178
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->entities:Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->updateRoleData(Ljava/util/ArrayList;)V

    .line 179
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->deleteList(Lcom/chipsea/mode/RoleInfo;)V

    return-void
.end method

.method private initAdapter()V
    .registers 2

    .line 105
    new-instance v0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$3;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$3;-><init>(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;)V

    invoke-static {v0}, Lcom/chipsea/btlib/util/ThreadUtil;->executeThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private initGridview()V
    .registers 6

    .line 115
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->gridView:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 116
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->gridAdapter:Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;->getCount()I

    move-result v0

    if-gtz v0, :cond_e

    return-void

    :cond_e
    const/4 v1, 0x0

    :goto_f
    if-ge v1, v0, :cond_31

    .line 119
    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->gridAdapter:Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->gridView:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1, v3, v4}, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 120
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 121
    iget-object v3, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->gridView:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 122
    new-instance v3, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$4;

    invoke-direct {v3, p0}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$4;-><init>(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_31
    return-void
.end method

.method private updateRoleData(Ljava/util/ArrayList;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;)V"
        }
    .end annotation

    .line 182
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->upLoadData:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->upDateApi:Lcom/chipsea/code/listener/ApiImplListener;

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    .line 183
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->upLoadData:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->updateRoleData(Ljava/util/ArrayList;)V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    .line 148
    invoke-super {p0, p1, p2, p3}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, -0x1

    if-ne p2, v0, :cond_33

    const/16 p2, 0x3e9

    if-ne p1, p2, :cond_33

    if-eqz p3, :cond_33

    .line 151
    sget-object p1, Lcom/chipsea/mode/RoleInfo;->ROLE_KEY:Ljava/lang/String;

    invoke-virtual {p3, p1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/RoleInfo;

    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->fillData(Lcom/chipsea/mode/RoleInfo;)V

    .line 152
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->gridAdapter:Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;

    invoke-static {p0}, Lcom/chipsea/code/db/RoleDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDBUtil;

    move-result-object p2

    invoke-static {p0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object p3

    invoke-virtual {p3}, Lcom/chipsea/code/util/PrefsUtil;->getAccountInfo()Lcom/chipsea/mode/AccountInfo;

    move-result-object p3

    invoke-virtual {p3}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/code/db/RoleDBUtil;->findRoleAllByAccountId(I)Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;->update(Ljava/util/List;)V

    .line 153
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->initGridview()V

    :cond_33
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    .line 55
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onCreate(Landroid/os/Bundle;)V

    .line 56
    invoke-static {}, Lcom/chipsea/code/business/ActivityBusiness;->getInstance()Lcom/chipsea/code/business/ActivityBusiness;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/chipsea/code/business/ActivityBusiness;->addActivity(Landroid/app/Activity;)V

    .line 57
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_weight_matching:I

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$color;->blue:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    sget v1, Lcom/leaone/btcontrol/main/R$string;->matchingWeightData:I

    sget v2, Lcom/leaone/btcontrol/main/R$string;->delete:I

    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->setContentSubView(IIII)V

    .line 58
    new-instance p1, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-direct {p1, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->upLoadData:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    .line 59
    sget p1, Lcom/leaone/btcontrol/main/R$id;->weight_match_check:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->checkBox:Landroid/widget/CheckBox;

    .line 60
    sget p1, Lcom/leaone/btcontrol/main/R$id;->weight_match_unit:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/chipsea/view/text/CustomTextView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->unit:Lcom/chipsea/view/text/CustomTextView;

    .line 61
    sget p1, Lcom/leaone/btcontrol/main/R$id;->recyclerView:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 62
    new-instance p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {p1, p0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    .line 63
    new-instance v0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->recyclerAdapter:Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;

    .line 64
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 65
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v0, Lcom/chipsea/view/complexlistview/RecyclerItemDecoration;

    sget v1, Lcom/leaone/btcontrol/main/R$drawable;->divider_layout:I

    const/4 v2, 0x1

    invoke-direct {v0, p0, v2, v1}, Lcom/chipsea/view/complexlistview/RecyclerItemDecoration;-><init>(Landroid/content/Context;II)V

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    .line 66
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->recyclerAdapter:Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 68
    sget p1, Lcom/leaone/btcontrol/main/R$id;->gridView:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->gridView:Landroid/widget/LinearLayout;

    .line 69
    invoke-static {p0}, Lcom/chipsea/code/db/RoleDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDBUtil;

    move-result-object p1

    invoke-static {p0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getAccountInfo()Lcom/chipsea/mode/AccountInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/chipsea/code/db/RoleDBUtil;->findRoleAllByAccountId(I)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->roleInfos:Ljava/util/ArrayList;

    .line 70
    new-instance p1, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->roleInfos:Ljava/util/ArrayList;

    invoke-direct {p1, p0, v0}, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->gridAdapter:Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;

    .line 71
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->unit:Lcom/chipsea/view/text/CustomTextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->initGridview()V

    .line 73
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->initAdapter()V

    .line 74
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->checkChangeListener()V

    return-void
.end method

.method protected onRightClick()V
    .registers 3

    .line 88
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->recyclerAdapter:Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->getSelected()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 89
    sget v0, Lcom/leaone/btcontrol/main/R$string;->match_data_delete_tip:I

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_17
    const/4 v0, 0x0

    .line 92
    invoke-direct {p0, v0}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->deleteList(Lcom/chipsea/mode/RoleInfo;)V

    return-void
.end method

.method public startAddRoleActivity()V
    .registers 4

    .line 165
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->roleInfos:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x8

    if-lt v0, v1, :cond_19

    .line 166
    sget v0, Lcom/leaone/btcontrol/main/R$string;->myselfNoAdd:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 169
    :cond_19
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v1, 0x1

    const-string v2, "isMatch"

    .line 170
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const/16 v1, 0x3e9

    .line 171
    invoke-virtual {p0, v0, v1}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 172
    sget v0, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget v1, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {p0, v0, v1}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->overridePendingTransition(II)V

    return-void
.end method
