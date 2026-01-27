.class public Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;
.super Ljava/lang/Object;
.source "DataProcessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/newversion/utils/DataProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InitLoadData"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "InitLoadData"


# instance fields
.field private dataEngine:Lcom/chipsea/code/engine/DataEngine;

.field private errorCount:I

.field private finished:I

.field private getHandler:Landroid/os/Handler;

.field private handler:Landroid/os/Handler;

.field private mActivity:Landroid/app/Activity;

.field private mCallback:Lcom/chipsea/btcontrol/newversion/intface/LoadDataCallback;

.field private mDialog:Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;

.field private totalCount:I


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .registers 3

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 52
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->totalCount:I

    .line 53
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->finished:I

    .line 54
    iput v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->errorCount:I

    .line 58
    new-instance v0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$1;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$1;-><init>(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->getHandler:Landroid/os/Handler;

    .line 68
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->mActivity:Landroid/app/Activity;

    .line 69
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->handler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)V
    .registers 1

    .line 48
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->finishOne()V

    return-void
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)Lcom/chipsea/code/engine/DataEngine;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->dataEngine:Lcom/chipsea/code/engine/DataEngine;

    return-object p0
.end method

.method static synthetic access$102(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;Lcom/chipsea/code/engine/DataEngine;)Lcom/chipsea/code/engine/DataEngine;
    .registers 2

    .line 48
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->dataEngine:Lcom/chipsea/code/engine/DataEngine;

    return-object p1
.end method

.method static synthetic access$200(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)Landroid/app/Activity;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->mActivity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$400(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)Landroid/os/Handler;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->getHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$500(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)I
    .registers 1

    .line 48
    iget p0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->errorCount:I

    return p0
.end method

.method static synthetic access$508(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)I
    .registers 3

    .line 48
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->errorCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->errorCount:I

    return v0
.end method

.method static synthetic access$600(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->mDialog:Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;

    return-object p0
.end method

.method static synthetic access$700(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)Lcom/chipsea/btcontrol/newversion/intface/LoadDataCallback;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->mCallback:Lcom/chipsea/btcontrol/newversion/intface/LoadDataCallback;

    return-object p0
.end method

.method static synthetic access$800(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)I
    .registers 1

    .line 48
    iget p0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->finished:I

    return p0
.end method

.method static synthetic access$808(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)I
    .registers 3

    .line 48
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->finished:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->finished:I

    return v0
.end method

.method static synthetic access$900(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)I
    .registers 1

    .line 48
    iget p0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->totalCount:I

    return p0
.end method

.method private finishOne()V
    .registers 3

    .line 146
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$4;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$4;-><init>(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public loadData(Lcom/chipsea/btcontrol/newversion/intface/LoadDataCallback;)V
    .registers 3

    .line 73
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->mCallback:Lcom/chipsea/btcontrol/newversion/intface/LoadDataCallback;

    .line 75
    new-instance p1, Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;

    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->mActivity:Landroid/app/Activity;

    invoke-direct {p1, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;-><init>(Landroid/app/Activity;)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->mDialog:Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;

    const/4 v0, 0x0

    .line 76
    invoke-virtual {p1, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;->setPercent(I)V

    .line 77
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->mDialog:Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;->show()V

    .line 79
    new-instance p1, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$2;

    invoke-direct {p1, p0}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$2;-><init>(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)V

    invoke-static {p1}, Lcom/chipsea/btlib/util/ThreadUtil;->executeThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public syncRoleData(Lcom/chipsea/mode/RoleInfo;JLjava/lang/Long;)V
    .registers 13

    .line 104
    new-instance v7, Lcom/chipsea/code/business/ApiImpl;

    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->mActivity:Landroid/app/Activity;

    invoke-direct {v7, v0}, Lcom/chipsea/code/business/ApiImpl;-><init>(Landroid/content/Context;)V

    .line 105
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v1

    invoke-virtual {p4}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    const/4 v2, 0x0

    move-object v0, v7

    move-wide v3, p2

    invoke-virtual/range {v0 .. v6}, Lcom/chipsea/code/business/ApiImpl;->getRoleData(IIJJ)V

    .line 106
    new-instance v6, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p4

    move-wide v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;-><init>(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;Lcom/chipsea/mode/RoleInfo;Ljava/lang/Long;J)V

    invoke-virtual {v7, v6}, Lcom/chipsea/code/business/ApiImpl;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    return-void
.end method

.method public syncRoleData(Ljava/util/List;JLjava/lang/Long;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;J",
            "Ljava/lang/Long;",
            ")V"
        }
    .end annotation

    if-eqz p1, :cond_22

    .line 93
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_22

    .line 96
    :cond_9
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->totalCount:I

    const/4 v0, 0x0

    .line 97
    :goto_10
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_22

    .line 98
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/RoleInfo;

    .line 99
    invoke-virtual {p0, v1, p2, p3, p4}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->syncRoleData(Lcom/chipsea/mode/RoleInfo;JLjava/lang/Long;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    :cond_22
    :goto_22
    return-void
.end method
