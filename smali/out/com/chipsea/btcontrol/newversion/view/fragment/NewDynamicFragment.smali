.class public Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;
.super Lcom/chipsea/btcontrol/newversion/view/fragment/BaseFragment;
.source "NewDynamicFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$DynamicStateSet;
    }
.end annotation


# static fields
.field public static final FLAG_MATCH:I = 0x3ea

.field public static final FLAG_SCALEPROPERTY:Ljava/lang/String; = "ScaleProperty"

.field public static final FLAG_SCALEWEIGHT:Ljava/lang/String; = "ScaleWeight"

.field public static final FLAG_WEIGHT:Ljava/lang/String; = "DynamicFragment"

.field private static final TAG:Ljava/lang/String; = "NewDynamicFragment"


# instance fields
.field private count:I

.field private counts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private curWeightTime:J

.field private downLoadData:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

.field private dynamicStateSet:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$DynamicStateSet;

.field private finishWeightDatas:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;",
            ">;"
        }
    .end annotation
.end field

.field private headImg:Landroid/widget/ImageView;

.field private history:Landroid/widget/ImageView;

.field private historyDataAdpter:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

.field private isLoading:Z

.field private lRecyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

.field private linearLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;

.field private mDataEngine:Lcom/chipsea/code/engine/DataEngine;

.field private mLocalReceiver:Landroid/content/BroadcastReceiver;

.field private mParentView:Landroid/view/View;

.field private mRoleGridDialog:Lcom/chipsea/view/dialog/RoleGridDialog;

.field private mRoleInfo:Lcom/chipsea/mode/RoleInfo;

.field private mScaleProperty:B

.field private mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

.field private mValue:Ljava/lang/String;

.field private mWeight:F

.field private mWeightAddDialog:Lcom/chipsea/view/dialog/WeightAddDialog;

.field private maxCount:F

.field private mixCount:F

.field private name:Landroid/widget/TextView;

.field private newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

.field private oldWeightTime:J

.field onLReclerLoad:Lcom/chipsea/view/complexlistview/LRecyclerView$OnLReclerLoad;

.field roleSelectlisenter:Lcom/chipsea/code/listener/OnGridItemClicklisenter;

.field private root_new_dy_fl:Landroid/widget/FrameLayout;

.field private share:Landroid/widget/ImageView;

.field private state:Z

.field private sumdy:I

.field private titlefl:Landroid/widget/FrameLayout;

.field upDateApi:Lcom/chipsea/code/listener/ApiImplListener;

.field private upLoadData:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

.field private value1:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private weightDistributions:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;",
            ">;"
        }
    .end annotation
.end field

.field private weightValue:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private xValue1:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private yValue1:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 73
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/BaseFragment;-><init>()V

    const/4 v0, 0x0

    .line 89
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->isLoading:Z

    const/16 v1, 0xa

    .line 90
    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->count:I

    .line 91
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->state:Z

    .line 96
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->sumdy:I

    .line 100
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->xValue1:Ljava/util/List;

    .line 102
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->yValue1:Ljava/util/List;

    .line 104
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->value1:Ljava/util/Map;

    .line 105
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->weightValue:Ljava/util/List;

    .line 113
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->counts:Ljava/util/List;

    const-wide/16 v0, 0x0

    .line 248
    iput-wide v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->oldWeightTime:J

    .line 249
    iput-wide v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->curWeightTime:J

    .line 250
    new-instance v0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$4;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$4;-><init>(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mLocalReceiver:Landroid/content/BroadcastReceiver;

    .line 288
    new-instance v0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$5;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$5;-><init>(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->onLReclerLoad:Lcom/chipsea/view/complexlistview/LRecyclerView$OnLReclerLoad;

    .line 359
    new-instance v0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$7;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$7;-><init>(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->roleSelectlisenter:Lcom/chipsea/code/listener/OnGridItemClicklisenter;

    .line 386
    new-instance v0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$8;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$8;-><init>(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->upDateApi:Lcom/chipsea/code/listener/ApiImplListener;

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;
    .registers 1

    .line 73
    iget-object p0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->historyDataAdpter:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    return-object p0
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/mode/RoleInfo;
    .registers 1

    .line 73
    iget-object p0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/code/engine/DataEngine;
    .registers 1

    .line 73
    iget-object p0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    return-object p0
.end method

.method static synthetic access$102(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/mode/RoleInfo;
    .registers 2

    .line 73
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Z
    .registers 1

    .line 73
    iget-boolean p0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->state:Z

    return p0
.end method

.method static synthetic access$1102(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;Z)Z
    .registers 2

    .line 73
    iput-boolean p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->state:Z

    return p1
.end method

.method static synthetic access$1200(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)F
    .registers 1

    .line 73
    iget p0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mWeight:F

    return p0
.end method

.method static synthetic access$1202(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;F)F
    .registers 2

    .line 73
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mWeight:F

    return p1
.end method

.method static synthetic access$1300(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Ljava/lang/String;
    .registers 1

    .line 73
    iget-object p0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mValue:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1302(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 73
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mValue:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1400(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)B
    .registers 1

    .line 73
    iget-byte p0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mScaleProperty:B

    return p0
.end method

.method static synthetic access$1402(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;B)B
    .registers 2

    .line 73
    iput-byte p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mScaleProperty:B

    return p1
.end method

.method static synthetic access$1500(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;FLjava/lang/String;BLcom/chipsea/mode/RoleInfo;)V
    .registers 5

    .line 73
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->onAddWeight(FLjava/lang/String;BLcom/chipsea/mode/RoleInfo;)V

    return-void
.end method

.method static synthetic access$1600(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/btcontrol/helper/HttpsBusiness;
    .registers 1

    .line 73
    iget-object p0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->downLoadData:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    return-object p0
.end method

.method static synthetic access$1700(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/view/dialog/STWeightSelectDialog;
    .registers 1

    .line 73
    iget-object p0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)V
    .registers 1

    .line 73
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->showRoleDialog()V

    return-void
.end method

.method static synthetic access$1900(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/view/dialog/WeightAddDialog;
    .registers 1

    .line 73
    iget-object p0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mWeightAddDialog:Lcom/chipsea/view/dialog/WeightAddDialog;

    return-object p0
.end method

.method static synthetic access$200(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;Lcom/chipsea/mode/RoleInfo;Z)V
    .registers 3

    .line 73
    invoke-direct {p0, p1, p2}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->dataSet(Lcom/chipsea/mode/RoleInfo;Z)V

    return-void
.end method

.method static synthetic access$300(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)I
    .registers 1

    .line 73
    iget p0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->sumdy:I

    return p0
.end method

.method static synthetic access$302(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;I)I
    .registers 2

    .line 73
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->sumdy:I

    return p1
.end method

.method static synthetic access$400(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Landroid/widget/FrameLayout;
    .registers 1

    .line 73
    iget-object p0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->titlefl:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$500()Ljava/lang/String;
    .registers 1

    .line 73
    sget-object v0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$600(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)J
    .registers 3

    .line 73
    iget-wide v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->curWeightTime:J

    return-wide v0
.end method

.method static synthetic access$602(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;J)J
    .registers 3

    .line 73
    iput-wide p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->curWeightTime:J

    return-wide p1
.end method

.method static synthetic access$700(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)J
    .registers 3

    .line 73
    iget-wide v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->oldWeightTime:J

    return-wide v0
.end method

.method static synthetic access$702(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;J)J
    .registers 3

    .line 73
    iput-wide p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->oldWeightTime:J

    return-wide p1
.end method

.method static synthetic access$800(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/code/business/NewGoogleFit;
    .registers 1

    .line 73
    iget-object p0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    return-object p0
.end method

.method static synthetic access$900(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/view/complexlistview/LRecyclerView;
    .registers 1

    .line 73
    iget-object p0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->lRecyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    return-object p0
.end method

.method private adapterinit()V
    .registers 8

    .line 204
    new-instance v0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$DynamicStateSet;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$DynamicStateSet;-><init>(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->dynamicStateSet:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$DynamicStateSet;

    .line 205
    new-instance v0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->instance:Landroid/app/Activity;

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->lRecyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->dynamicStateSet:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$DynamicStateSet;

    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->name:Landroid/widget/TextView;

    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->headImg:Landroid/widget/ImageView;

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;-><init>(Landroid/content/Context;Lcom/chipsea/view/complexlistview/LRecyclerView;Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$DynamicStateSet;Landroid/widget/TextView;Landroid/widget/ImageView;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->historyDataAdpter:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    .line 206
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->instance:Landroid/app/Activity;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->linearLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;

    .line 207
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->lRecyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    invoke-virtual {v1, v0}, Lcom/chipsea/view/complexlistview/LRecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 208
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->lRecyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->historyDataAdpter:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    invoke-virtual {v0, v1}, Lcom/chipsea/view/complexlistview/LRecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 209
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->lRecyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    new-instance v1, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$2;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$2;-><init>(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/view/complexlistview/LRecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    .line 220
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->lRecyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->onLReclerLoad:Lcom/chipsea/view/complexlistview/LRecyclerView$OnLReclerLoad;

    invoke-virtual {v0, v1}, Lcom/chipsea/view/complexlistview/LRecyclerView;->addOnLReclerLoad(Lcom/chipsea/view/complexlistview/LRecyclerView$OnLReclerLoad;)V

    .line 221
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->lRecyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    new-instance v1, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$3;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$3;-><init>(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/view/complexlistview/LRecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    return-void
.end method

.method private changePadding()V
    .registers 4

    .line 322
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->lRecyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/chipsea/view/complexlistview/LRecyclerView;->scrollToPosition(I)V

    .line 323
    iput v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->sumdy:I

    .line 324
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->titlefl:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/leaone/btcontrol/main/R$color;->transparent:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 326
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->instance:Landroid/app/Activity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/utils/SharedPreferencesUnit;->getInstance(Landroid/content/Context;)Lcom/chipsea/btcontrol/newversion/utils/SharedPreferencesUnit;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/newversion/utils/SharedPreferencesUnit;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 327
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5a

    .line 329
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    .line 330
    new-instance v2, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$6;

    invoke-direct {v2, p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$6;-><init>(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)V

    .line 331
    invoke-virtual {v2}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$6;->getType()Ljava/lang/reflect/Type;

    move-result-object v2

    .line 330
    invoke-virtual {v1, v0, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->weightDistributions:Ljava/util/ArrayList;

    .line 332
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->initWeightData()V

    goto :goto_66

    .line 334
    :cond_5a
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->downLoadData:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->getHeightDistribution(J)V

    :goto_66
    return-void
.end method

.method private closeRoleDialog()V
    .registers 2

    .line 377
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mRoleGridDialog:Lcom/chipsea/view/dialog/RoleGridDialog;

    if-eqz v0, :cond_7

    .line 378
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/RoleGridDialog;->dismiss()V

    :cond_7
    const/4 v0, 0x0

    .line 380
    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mRoleGridDialog:Lcom/chipsea/view/dialog/RoleGridDialog;

    return-void
.end method

.method private closeSTWeightAddDialog()V
    .registers 2

    .line 490
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mWeightAddDialog:Lcom/chipsea/view/dialog/WeightAddDialog;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/WeightAddDialog;->dismiss()V

    :cond_7
    const/4 v0, 0x0

    .line 491
    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mWeightAddDialog:Lcom/chipsea/view/dialog/WeightAddDialog;

    return-void
.end method

.method private closeWeightAddDialog()V
    .registers 2

    .line 485
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->dismiss()V

    :cond_7
    const/4 v0, 0x0

    .line 486
    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

    return-void
.end method

.method private dataSet(Lcom/chipsea/mode/RoleInfo;Z)V
    .registers 7

    .line 302
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->historyDataAdpter:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->getData()Ljava/util/List;

    move-result-object v0

    .line 303
    invoke-static {}, Lcom/chipsea/code/util/TimeUtil;->getCurDateAndTime()Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_22

    .line 304
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_22

    .line 305
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    .line 307
    :cond_22
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->instance:Landroid/app/Activity;

    invoke-static {v0}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result p1

    int-to-long v2, p1

    iget p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->count:I

    invoke-virtual {v0, v2, v3, v1, p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->findCountDataWithTime(JLjava/lang/String;I)Ljava/util/List;

    move-result-object p1

    .line 308
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->historyDataAdpter:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    invoke-virtual {v0, p1, p2}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->setData(Ljava/util/List;Z)V

    .line 309
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->lRecyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    const/16 p2, 0x3ea

    invoke-virtual {p1, p2}, Lcom/chipsea/view/complexlistview/LRecyclerView;->setLoadState(I)V

    return-void
.end method

.method private initValue()V
    .registers 4

    .line 157
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v0

    .line 158
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    const-string v2, "ACTION_DELETE"

    .line 159
    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "ACTION_ADD"

    .line 160
    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "ACTION_DATA_FINSH"

    .line 161
    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 164
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mLocalReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v2, v1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 166
    new-instance v0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->instance:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->downLoadData:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    .line 167
    new-instance v0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->instance:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->upLoadData:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    .line 168
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->instance:Landroid/app/Activity;

    invoke-static {v0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    .line 169
    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getCurRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    .line 170
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->downLoadData:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    .line 172
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->name:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v1}, Lcom/chipsea/code/engine/DataEngine;->getCurRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 173
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->adapterinit()V

    .line 175
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->isAccountLogined()Z

    move-result v0

    if-eqz v0, :cond_8b

    .line 176
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/utils/Account;->getInstance(Landroid/content/Context;)Lcom/chipsea/btcontrol/newversion/utils/Account;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/newversion/utils/Account;->isCurrentAccountDataLoaded()Z

    move-result v0

    if-nez v0, :cond_80

    .line 179
    new-instance v0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;-><init>(Landroid/app/Activity;)V

    .line 180
    new-instance v1, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$1;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$1;-><init>(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->loadData(Lcom/chipsea/btcontrol/newversion/intface/LoadDataCallback;)V

    goto :goto_8b

    .line 194
    :cond_80
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->historyDataAdpter:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->clearData()V

    .line 195
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->dataSet(Lcom/chipsea/mode/RoleInfo;Z)V

    :cond_8b
    :goto_8b
    return-void
.end method

.method private initView()V
    .registers 5

    .line 129
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mParentView:Landroid/view/View;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->histoy_data_list:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/complexlistview/LRecyclerView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->lRecyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    .line 130
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mParentView:Landroid/view/View;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->item_dynamic_title_history:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->history:Landroid/widget/ImageView;

    .line 131
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mParentView:Landroid/view/View;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->item_dynamic_title_head:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->headImg:Landroid/widget/ImageView;

    .line 132
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mParentView:Landroid/view/View;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->item_dynamic_title_name:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->name:Landroid/widget/TextView;

    .line 133
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mParentView:Landroid/view/View;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->share_iv:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->share:Landroid/widget/ImageView;

    .line 134
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mParentView:Landroid/view/View;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->item_dynamic_title_ll:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->titlefl:Landroid/widget/FrameLayout;

    .line 135
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/leaone/btcontrol/main/R$color;->transparent:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 136
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mParentView:Landroid/view/View;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->root_new_dy_fl:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->root_new_dy_fl:Landroid/widget/FrameLayout;

    .line 137
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->titlefl:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1}, Lcom/chipsea/code/util/ScreenUtils;->getStatusBarHeight(Landroid/content/Context;)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x6

    invoke-virtual {v0, v2, v1, v2, v3}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 138
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->history:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 139
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->headImg:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 140
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->share:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 141
    new-instance v0, Lcom/chipsea/code/business/NewGoogleFit;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chipsea/code/business/NewGoogleFit;-><init>(Landroidx/fragment/app/FragmentActivity;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    return-void
.end method

.method private initWeightData()V
    .registers 10

    .line 527
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v0

    mul-int/lit8 v0, v0, 0xa

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v1

    mul-int v0, v0, v1

    div-int/lit16 v0, v0, 0x2710

    int-to-float v0, v0

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/utils/AngleUtils;->getOneValue(F)F

    move-result v0

    .line 528
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v1

    mul-int/lit8 v1, v1, 0x28

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v2

    mul-int v1, v1, v2

    div-int/lit16 v1, v1, 0x2710

    int-to-float v1, v1

    invoke-static {v1}, Lcom/chipsea/btcontrol/newversion/utils/AngleUtils;->getOneValue(F)F

    move-result v1

    .line 530
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->finishWeightDatas:Ljava/util/ArrayList;

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 532
    :goto_37
    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->weightDistributions:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_6d

    .line 533
    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->weightDistributions:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;

    invoke-virtual {v4}, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;->getWeight()F

    move-result v4

    cmpl-float v4, v4, v0

    if-ltz v4, :cond_6a

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->weightDistributions:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;

    invoke-virtual {v4}, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;->getWeight()F

    move-result v4

    cmpg-float v4, v4, v1

    if-gtz v4, :cond_6a

    .line 534
    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->finishWeightDatas:Ljava/util/ArrayList;

    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->weightDistributions:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6a
    add-int/lit8 v3, v3, 0x1

    goto :goto_37

    .line 538
    :cond_6d
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->xValue1:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 539
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->yValue1:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 540
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->value1:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 541
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->weightValue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 542
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->counts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 546
    :goto_8b
    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->finishWeightDatas:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v1, v6, :cond_18f

    .line 547
    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->finishWeightDatas:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;

    invoke-virtual {v6}, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;->getCount()F

    move-result v6

    iget v7, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->maxCount:F

    cmpl-float v6, v6, v7

    if-lez v6, :cond_b3

    .line 548
    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->finishWeightDatas:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;

    invoke-virtual {v6}, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;->getCount()F

    move-result v6

    iput v6, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->maxCount:F

    .line 550
    :cond_b3
    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->finishWeightDatas:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;

    invoke-virtual {v6}, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;->getCount()F

    move-result v6

    iget v7, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->maxCount:F

    cmpg-float v6, v6, v7

    if-gez v6, :cond_d3

    .line 551
    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->finishWeightDatas:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;

    invoke-virtual {v6}, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;->getCount()F

    move-result v6

    iput v6, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mixCount:F

    :cond_d3
    if-lez v1, :cond_171

    .line 554
    rem-int/lit8 v6, v1, 0x5

    if-nez v6, :cond_171

    .line 555
    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->xValue1:Ljava/util/List;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ""

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez v1, :cond_122

    .line 557
    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->value1:Ljava/util/Map;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->finishWeightDatas:Ljava/util/ArrayList;

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;

    invoke-virtual {v7}, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;->getCount()F

    move-result v7

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Float;->intValue()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v5, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_144

    .line 559
    :cond_122
    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->value1:Ljava/util/Map;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Float;->intValue()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v6, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 561
    :goto_144
    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->weightValue:Ljava/util/List;

    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->finishWeightDatas:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;

    invoke-virtual {v6}, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;->getWeight()F

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 562
    iget-object v5, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->counts:Ljava/util/List;

    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->finishWeightDatas:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;

    invoke-virtual {v6}, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;->getCount()F

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    const/4 v5, 0x0

    .line 567
    :cond_171
    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->finishWeightDatas:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;

    invoke-virtual {v6}, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;->getCount()F

    move-result v6

    add-float/2addr v3, v6

    .line 569
    iget-object v6, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->finishWeightDatas:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;

    invoke-virtual {v6}, Lcom/chipsea/btcontrol/newversion/view/bean/WeightDistribution;->getCount()F

    move-result v6

    add-float/2addr v5, v6

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_8b

    :cond_18f
    :goto_18f
    const/4 v0, 0x6

    if-ge v2, v0, :cond_1a0

    .line 574
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->yValue1:Ljava/util/List;

    mul-int/lit8 v1, v2, 0x3c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_18f

    .line 578
    :cond_1a0
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->value1:Ljava/util/Map;

    sput-object v0, Lcom/chipsea/btcontrol/newversion/config/Config;->value1:Ljava/util/Map;

    .line 579
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->xValue1:Ljava/util/List;

    sput-object v0, Lcom/chipsea/btcontrol/newversion/config/Config;->xValue1:Ljava/util/List;

    .line 580
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->yValue1:Ljava/util/List;

    sput-object v0, Lcom/chipsea/btcontrol/newversion/config/Config;->yValue1:Ljava/util/List;

    .line 581
    sput v3, Lcom/chipsea/btcontrol/newversion/config/Config;->allCount:F

    .line 582
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->weightValue:Ljava/util/List;

    sput-object v0, Lcom/chipsea/btcontrol/newversion/config/Config;->weightValue:Ljava/util/List;

    .line 583
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->counts:Ljava/util/List;

    sput-object v0, Lcom/chipsea/btcontrol/newversion/config/Config;->couts:Ljava/util/List;

    .line 584
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->maxCount:F

    sput v0, Lcom/chipsea/btcontrol/newversion/config/Config;->maxCount:F

    .line 585
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mixCount:F

    sput v0, Lcom/chipsea/btcontrol/newversion/config/Config;->mixCount:F

    .line 586
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->finishWeightDatas:Ljava/util/ArrayList;

    sput-object v0, Lcom/chipsea/btcontrol/newversion/config/Config;->finishWeightDatas:Ljava/util/ArrayList;

    return-void
.end method

.method public static isSlideToBottom(Landroidx/recyclerview/widget/RecyclerView;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 147
    :cond_4
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->computeVerticalScrollExtent()I

    move-result v1

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->computeVerticalScrollOffset()I

    move-result v2

    add-int/2addr v1, v2

    .line 148
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->computeVerticalScrollRange()I

    move-result p0

    if-lt v1, p0, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    return v0
.end method

.method private onAddWeight(FLjava/lang/String;BLcom/chipsea/mode/RoleInfo;)V
    .registers 7

    .line 436
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->instance:Landroid/app/Activity;

    invoke-static {v0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/chipsea/code/engine/DataEngine;->onAddWeight(FLjava/lang/String;BLcom/chipsea/mode/RoleInfo;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p1

    .line 437
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p2

    invoke-virtual {p2, p4}, Lcom/chipsea/code/engine/DataEngine;->setRole(Lcom/chipsea/mode/RoleInfo;)V

    .line 438
    iget-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->historyDataAdpter:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    invoke-virtual {p2}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->clearData()V

    .line 439
    invoke-static {}, Lcom/chipsea/code/util/TimeUtil;->getCurDateAndTime()Ljava/lang/String;

    move-result-object p2

    .line 440
    iget-object p3, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->instance:Landroid/app/Activity;

    invoke-static {p3}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object p3

    invoke-virtual {p4}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result p4

    int-to-long v0, p4

    iget p4, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->count:I

    invoke-virtual {p3, v0, v1, p2, p4}, Lcom/chipsea/code/db/RoleDataDBUtil;->findCountDataWithTime1(JLjava/lang/String;I)Ljava/util/List;

    move-result-object p2

    .line 441
    iget-object p3, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->historyDataAdpter:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    const/4 p4, 0x1

    invoke-virtual {p3, p2, p4}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->setData(Ljava/util/List;Z)V

    .line 442
    iget-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->lRecyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    const/16 p3, 0x3ea

    invoke-virtual {p2, p3}, Lcom/chipsea/view/complexlistview/LRecyclerView;->setLoadState(I)V

    .line 443
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->updateRoleData(Lcom/chipsea/mode/RoleDataInfo;)V

    return-void
.end method

.method private showRoleDialog()V
    .registers 6

    .line 350
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->closeRoleDialog()V

    .line 351
    new-instance v0, Lcom/chipsea/view/dialog/RoleGridDialog;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->instance:Landroid/app/Activity;

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v2}, Lcom/chipsea/code/engine/DataEngine;->findRoleALL()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/chipsea/code/util/ScreenUtils;->getScreenWidth(Landroid/content/Context;)I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3f666666    # 0.9f

    mul-float v3, v3, v4

    float-to-int v3, v3

    const/4 v4, -0x2

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/chipsea/view/dialog/RoleGridDialog;-><init>(Landroid/content/Context;Ljava/util/ArrayList;II)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mRoleGridDialog:Lcom/chipsea/view/dialog/RoleGridDialog;

    .line 352
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->roleSelectlisenter:Lcom/chipsea/code/listener/OnGridItemClicklisenter;

    invoke-virtual {v0, v1}, Lcom/chipsea/view/dialog/RoleGridDialog;->setOnGridItemClicklisenter(Lcom/chipsea/code/listener/OnGridItemClicklisenter;)V

    .line 353
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mRoleGridDialog:Lcom/chipsea/view/dialog/RoleGridDialog;

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/RoleGridDialog;->showDialog()V

    return-void
.end method

.method private showWeightAddDialog()V
    .registers 6

    .line 450
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->instance:Landroid/app/Activity;

    invoke-static {v0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getIntWeightUnit()I

    move-result v0

    const/16 v1, 0x57b

    if-ne v0, v1, :cond_3b

    .line 452
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->closeSTWeightAddDialog()V

    .line 453
    new-instance v0, Lcom/chipsea/view/dialog/STWeightSelectDialog;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->instance:Landroid/app/Activity;

    sget v2, Lcom/chipsea/view/dialog/STWeightSelectDialog;->MODE_DYNAMIC_ADD_WEIGHT:I

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->instance:Landroid/app/Activity;

    invoke-static {v3}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v3

    invoke-virtual {v3}, Lcom/chipsea/code/engine/DataEngine;->getCurRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v3

    const-string v4, ""

    invoke-direct {v0, v1, v4, v2, v3}, Lcom/chipsea/view/dialog/STWeightSelectDialog;-><init>(Landroid/content/Context;Ljava/lang/String;ILcom/chipsea/mode/RoleInfo;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

    .line 454
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->lRecyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    const/16 v2, 0x50

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, v3}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->showAtLocation(Landroid/view/View;III)V

    .line 455
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

    new-instance v1, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$9;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$9;-><init>(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_62

    .line 468
    :cond_3b
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->closeWeightAddDialog()V

    .line 469
    new-instance v0, Lcom/chipsea/view/dialog/WeightAddDialog;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->instance:Landroid/app/Activity;

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->instance:Landroid/app/Activity;

    invoke-static {v2}, Lcom/chipsea/code/util/ScreenUtils;->getScreenWidth(Landroid/content/Context;)I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3f666666    # 0.9f

    mul-float v2, v2, v3

    float-to-int v2, v2

    const/4 v3, -0x2

    invoke-direct {v0, v1, v2, v3}, Lcom/chipsea/view/dialog/WeightAddDialog;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mWeightAddDialog:Lcom/chipsea/view/dialog/WeightAddDialog;

    .line 470
    new-instance v1, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$10;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$10;-><init>(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/view/dialog/WeightAddDialog;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 480
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mWeightAddDialog:Lcom/chipsea/view/dialog/WeightAddDialog;

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/WeightAddDialog;->showDialog()V

    :goto_62
    return-void
.end method

.method private updateRoleData(Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 6

    .line 415
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->instance:Landroid/app/Activity;

    invoke-static {v1}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/code/engine/DataEngine;->getMainRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v1

    if-ne v0, v1, :cond_36

    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->instance:Landroid/app/Activity;

    .line 416
    invoke-static {v0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->isAccountLogined()Z

    move-result v0

    if-eqz v0, :cond_36

    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    invoke-virtual {v0}, Lcom/chipsea/code/business/NewGoogleFit;->isGoogleFitEnable()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 417
    sget-object v0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->TAG:Ljava/lang/String;

    const-string v1, "++NewDynamicFragment\u4e0a\u4f20\u5230\u670d\u52a1\u5668+"

    invoke-static {v0, v1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 418
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/business/NewGoogleFit;->buildFitnessBody(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 420
    :cond_36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 421
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "yyyy-MM-dd HH:mm:ss"

    const-string v3, "yyyy-MM-dd"

    invoke-static {v1, v2, v3}, Lcom/chipsea/code/util/TimeUtil;->dateFormatChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 422
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->instance:Landroid/app/Activity;

    invoke-static {v1}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v1

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v2

    invoke-virtual {v1, v2, v0}, Lcom/chipsea/code/engine/DataEngine;->parseLocalRoleData(ILjava/util/ArrayList;)V

    .line 423
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 424
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 425
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->upLoadData:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->upDateApi:Lcom/chipsea/code/listener/ApiImplListener;

    invoke-virtual {p1, v1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    .line 426
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->upLoadData:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-virtual {p1, v0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->updateRoleData(Ljava/util/ArrayList;)V

    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    .line 636
    invoke-super {p0, p1, p2, p3}, Lcom/chipsea/btcontrol/newversion/view/fragment/BaseFragment;->onActivityResult(IILandroid/content/Intent;)V

    const/4 p3, 0x0

    const/4 v0, -0x1

    if-ne p2, v0, :cond_29

    const/16 p2, 0x3ea

    if-ne p1, p2, :cond_16

    .line 639
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->historyDataAdpter:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->clearData()V

    .line 640
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-direct {p0, p1, p3}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->dataSet(Lcom/chipsea/mode/RoleInfo;Z)V

    goto :goto_2e

    .line 641
    :cond_16
    iget-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    iget p2, p2, Lcom/chipsea/code/business/NewGoogleFit;->GOOGLE_FIT_PERMISSIONS_REQUEST_CODE:I

    if-ne p1, p2, :cond_23

    .line 643
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/chipsea/code/business/NewGoogleFit;->setGoogleFitEnable(Z)V

    goto :goto_2e

    .line 646
    :cond_23
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    invoke-virtual {p1, p3}, Lcom/chipsea/code/business/NewGoogleFit;->setGoogleFitEnable(Z)V

    goto :goto_2e

    .line 650
    :cond_29
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    invoke-virtual {p1, p3}, Lcom/chipsea/code/business/NewGoogleFit;->setGoogleFitEnable(Z)V

    :goto_2e
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 496
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->headImg:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_12

    const/4 p1, 0x0

    .line 498
    iput-boolean p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->state:Z

    .line 499
    iput p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->sumdy:I

    .line 500
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->lRecyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    invoke-virtual {v0, p1}, Lcom/chipsea/view/complexlistview/LRecyclerView;->scrollToPosition(I)V

    .line 501
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->showRoleDialog()V

    goto :goto_28

    .line 502
    :cond_12
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->history:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_1a

    .line 504
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->showWeightAddDialog()V

    goto :goto_28

    .line 505
    :cond_1a
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->share:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_28

    .line 507
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->downLoadData:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->onShare(Landroid/app/Activity;Landroid/widget/ScrollView;)V

    :cond_28
    :goto_28
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5

    .line 121
    sget p3, Lcom/leaone/btcontrol/main/R$layout;->new_fragment_dynamic:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mParentView:Landroid/view/View;

    .line 122
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->initView()V

    .line 123
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->initValue()V

    .line 124
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mParentView:Landroid/view/View;

    return-object p1
.end method

.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    return-void
.end method

.method public onPause()V
    .registers 1

    .line 342
    invoke-super {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/BaseFragment;->onPause()V

    .line 343
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->closeRoleDialog()V

    .line 344
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->closeSTWeightAddDialog()V

    .line 345
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->closeWeightAddDialog()V

    return-void
.end method

.method public onResume()V
    .registers 1

    .line 314
    invoke-super {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/BaseFragment;->onResume()V

    .line 316
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->changePadding()V

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    .line 514
    :cond_3
    new-instance p2, Lcom/google/gson/Gson;

    invoke-direct {p2}, Lcom/google/gson/Gson;-><init>()V

    .line 515
    invoke-virtual {p2, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$11;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$11;-><init>(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)V

    .line 516
    invoke-virtual {v1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$11;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    .line 515
    invoke-virtual {p2, v0, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->weightDistributions:Ljava/util/ArrayList;

    .line 518
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->instance:Landroid/app/Activity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/utils/SharedPreferencesUnit;->getInstance(Landroid/content/Context;)Lcom/chipsea/btcontrol/newversion/utils/SharedPreferencesUnit;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/chipsea/btcontrol/newversion/utils/SharedPreferencesUnit;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 520
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->initWeightData()V

    return-void
.end method
