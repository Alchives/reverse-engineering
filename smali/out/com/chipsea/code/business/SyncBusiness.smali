.class public Lcom/chipsea/code/business/SyncBusiness;
.super Ljava/lang/Object;
.source "SyncBusiness.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SyncBusiness"

.field private static instance:Lcom/chipsea/code/business/SyncBusiness;


# instance fields
.field private context:Landroid/content/Context;

.field private handler:Landroid/os/Handler;

.field private mDataEngine:Lcom/chipsea/code/engine/DataEngine;

.field private roleIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/chipsea/code/business/SyncBusiness;->handler:Landroid/os/Handler;

    .line 40
    iput-object p1, p0, Lcom/chipsea/code/business/SyncBusiness;->context:Landroid/content/Context;

    .line 41
    invoke-static {p1}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/code/business/SyncBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/code/business/SyncBusiness;)Lcom/chipsea/code/engine/DataEngine;
    .registers 1

    .line 31
    iget-object p0, p0, Lcom/chipsea/code/business/SyncBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    return-object p0
.end method

.method static synthetic access$100(Lcom/chipsea/code/business/SyncBusiness;Ljava/util/List;)V
    .registers 2

    .line 31
    invoke-direct {p0, p1}, Lcom/chipsea/code/business/SyncBusiness;->upLoadRoleData(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$200(Lcom/chipsea/code/business/SyncBusiness;Ljava/util/List;)V
    .registers 2

    .line 31
    invoke-direct {p0, p1}, Lcom/chipsea/code/business/SyncBusiness;->upLoadDeleteRoleData(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$300(Lcom/chipsea/code/business/SyncBusiness;Ljava/util/List;)V
    .registers 2

    .line 31
    invoke-direct {p0, p1}, Lcom/chipsea/code/business/SyncBusiness;->syncRoleDatas(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$400(Lcom/chipsea/code/business/SyncBusiness;Ljava/util/List;Lcom/chipsea/mode/SyncDataInfo;JJ)V
    .registers 7

    .line 31
    invoke-direct/range {p0 .. p6}, Lcom/chipsea/code/business/SyncBusiness;->onDeleteRoleData(Ljava/util/List;Lcom/chipsea/mode/SyncDataInfo;JJ)V

    return-void
.end method

.method static synthetic access$500(Lcom/chipsea/code/business/SyncBusiness;Ljava/util/List;Lcom/chipsea/mode/SyncDataInfo;JJ)V
    .registers 7

    .line 31
    invoke-direct/range {p0 .. p6}, Lcom/chipsea/code/business/SyncBusiness;->onAddRoleData(Ljava/util/List;Lcom/chipsea/mode/SyncDataInfo;JJ)V

    return-void
.end method

.method static synthetic access$600(Lcom/chipsea/code/business/SyncBusiness;)Landroid/content/Context;
    .registers 1

    .line 31
    iget-object p0, p0, Lcom/chipsea/code/business/SyncBusiness;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$700(Lcom/chipsea/code/business/SyncBusiness;)Ljava/util/List;
    .registers 1

    .line 31
    iget-object p0, p0, Lcom/chipsea/code/business/SyncBusiness;->roleIds:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$800(Lcom/chipsea/code/business/SyncBusiness;)Landroid/os/Handler;
    .registers 1

    .line 31
    iget-object p0, p0, Lcom/chipsea/code/business/SyncBusiness;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/chipsea/code/business/SyncBusiness;
    .registers 3

    .line 45
    sget-object v0, Lcom/chipsea/code/business/SyncBusiness;->instance:Lcom/chipsea/code/business/SyncBusiness;

    if-nez v0, :cond_1b

    .line 46
    const-class v0, Lcom/chipsea/code/business/SyncBusiness;

    monitor-enter v0

    .line 47
    :try_start_7
    sget-object v1, Lcom/chipsea/code/business/SyncBusiness;->instance:Lcom/chipsea/code/business/SyncBusiness;

    if-nez v1, :cond_16

    .line 48
    new-instance v1, Lcom/chipsea/code/business/SyncBusiness;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/chipsea/code/business/SyncBusiness;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/chipsea/code/business/SyncBusiness;->instance:Lcom/chipsea/code/business/SyncBusiness;

    .line 50
    :cond_16
    monitor-exit v0

    goto :goto_1b

    :catchall_18
    move-exception p0

    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_18

    throw p0

    .line 52
    :cond_1b
    :goto_1b
    sget-object p0, Lcom/chipsea/code/business/SyncBusiness;->instance:Lcom/chipsea/code/business/SyncBusiness;

    return-object p0
.end method

.method private onAddRoleData(Ljava/util/List;Lcom/chipsea/mode/SyncDataInfo;JJ)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Lcom/chipsea/mode/SyncDataInfo;",
            "JJ)V"
        }
    .end annotation

    if-eqz p1, :cond_20

    .line 160
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_20

    .line 162
    :cond_9
    new-instance v0, Lcom/chipsea/code/business/ApiImpl;

    iget-object v1, p0, Lcom/chipsea/code/business/SyncBusiness;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/chipsea/code/business/ApiImpl;-><init>(Landroid/content/Context;)V

    .line 163
    invoke-virtual {v0, p1}, Lcom/chipsea/code/business/ApiImpl;->downloadRoleData(Ljava/util/List;)V

    .line 164
    new-instance p1, Lcom/chipsea/code/business/SyncBusiness$3;

    move-object v2, p1

    move-object v3, p0

    move-object v4, p2

    move-wide v5, p3

    move-wide v7, p5

    invoke-direct/range {v2 .. v8}, Lcom/chipsea/code/business/SyncBusiness$3;-><init>(Lcom/chipsea/code/business/SyncBusiness;Lcom/chipsea/mode/SyncDataInfo;JJ)V

    invoke-virtual {v0, p1}, Lcom/chipsea/code/business/ApiImpl;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    :cond_20
    :goto_20
    return-void
.end method

.method private onDeleteRoleData(Ljava/util/List;Lcom/chipsea/mode/SyncDataInfo;JJ)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Lcom/chipsea/mode/SyncDataInfo;",
            "JJ)V"
        }
    .end annotation

    if-eqz p1, :cond_35

    .line 213
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_35

    .line 215
    :cond_9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 216
    iget-object v1, p0, Lcom/chipsea/code/business/SyncBusiness;->context:Landroid/content/Context;

    invoke-static {v1}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v1

    .line 218
    new-instance v2, Lcom/chipsea/code/business/SyncBusiness$4;

    invoke-direct {v2, p0, p1, v1, v0}, Lcom/chipsea/code/business/SyncBusiness$4;-><init>(Lcom/chipsea/code/business/SyncBusiness;Ljava/util/List;Lcom/chipsea/code/db/RoleDataDBUtil;Ljava/util/List;)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Void;

    .line 238
    invoke-virtual {v2, p1}, Lcom/chipsea/code/business/SyncBusiness$4;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 241
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_2a

    .line 242
    iget-object p1, p0, Lcom/chipsea/code/business/SyncBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p1, v0}, Lcom/chipsea/code/engine/DataEngine;->parseDeleteRoleData(Ljava/util/List;)V

    .line 244
    :cond_2a
    invoke-virtual {p2, p3, p4}, Lcom/chipsea/mode/SyncDataInfo;->setLastsync(J)V

    .line 245
    invoke-virtual {p2, p5, p6}, Lcom/chipsea/mode/SyncDataInfo;->setEnd(J)V

    .line 246
    iget-object p1, p0, Lcom/chipsea/code/business/SyncBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p1, p2}, Lcom/chipsea/code/engine/DataEngine;->moditySyncDataInfo(Lcom/chipsea/mode/SyncDataInfo;)V

    :cond_35
    :goto_35
    return-void
.end method

.method private syncRoleDatas(Ljava/util/List;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_7e

    .line 88
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_7e

    .line 91
    :cond_a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    .line 93
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_12
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RoleInfo;

    .line 95
    new-instance v12, Lcom/chipsea/code/business/ApiImpl;

    iget-object v1, p0, Lcom/chipsea/code/business/SyncBusiness;->context:Landroid/content/Context;

    invoke-direct {v12, v1}, Lcom/chipsea/code/business/ApiImpl;-><init>(Landroid/content/Context;)V

    .line 96
    iget-object v1, p0, Lcom/chipsea/code/business/SyncBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Lcom/chipsea/code/engine/DataEngine;->getSyncDataInfo(J)Lcom/chipsea/mode/SyncDataInfo;

    move-result-object v1

    if-nez v1, :cond_62

    .line 98
    new-instance v1, Lcom/chipsea/mode/SyncDataInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/SyncDataInfo;-><init>()V

    .line 99
    iget-object v2, p0, Lcom/chipsea/code/business/SyncBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v2}, Lcom/chipsea/code/engine/DataEngine;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/SyncDataInfo;->setAccount_id(I)V

    .line 100
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Lcom/chipsea/mode/SyncDataInfo;->setRole_id(J)V

    .line 101
    iget-object v2, p0, Lcom/chipsea/code/business/SyncBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v2}, Lcom/chipsea/code/engine/DataEngine;->getSyncStartMin()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/chipsea/mode/SyncDataInfo;->setStart(J)V

    .line 102
    invoke-virtual {v1, v10, v11}, Lcom/chipsea/mode/SyncDataInfo;->setEnd(J)V

    const-wide/16 v2, 0x0

    .line 104
    invoke-virtual {v1, v2, v3}, Lcom/chipsea/mode/SyncDataInfo;->setLastsync(J)V

    .line 105
    iget-object v2, p0, Lcom/chipsea/code/business/SyncBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v2, v1}, Lcom/chipsea/code/engine/DataEngine;->storeSyncDataInfo(Lcom/chipsea/mode/SyncDataInfo;)V

    :cond_62
    move-object v13, v1

    .line 108
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v0

    int-to-long v2, v0

    invoke-virtual {v13}, Lcom/chipsea/mode/SyncDataInfo;->getStart()J

    move-result-wide v4

    invoke-virtual {v13}, Lcom/chipsea/mode/SyncDataInfo;->getLastsync()J

    move-result-wide v8

    move-object v1, v12

    move-wide v6, v10

    invoke-virtual/range {v1 .. v9}, Lcom/chipsea/code/business/ApiImpl;->syncRoleData(JJJJ)V

    .line 109
    new-instance v0, Lcom/chipsea/code/business/SyncBusiness$2;

    invoke-direct {v0, p0, v13, v10, v11}, Lcom/chipsea/code/business/SyncBusiness$2;-><init>(Lcom/chipsea/code/business/SyncBusiness;Lcom/chipsea/mode/SyncDataInfo;J)V

    invoke-virtual {v12, v0}, Lcom/chipsea/code/business/ApiImpl;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    goto :goto_12

    :cond_7e
    :goto_7e
    return-void
.end method

.method private upLoadDeleteRoleData(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_9

    .line 257
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 259
    :cond_9
    new-instance v0, Lcom/chipsea/code/business/ApiImpl;

    iget-object v1, p0, Lcom/chipsea/code/business/SyncBusiness;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/chipsea/code/business/ApiImpl;-><init>(Landroid/content/Context;)V

    .line 260
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/chipsea/code/business/SyncBusiness;->roleIds:Ljava/util/List;

    .line 261
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_37

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/RoleInfo;

    .line 262
    iget-object v2, p0, Lcom/chipsea/code/business/SyncBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v1

    invoke-virtual {v2, v1}, Lcom/chipsea/code/engine/DataEngine;->findDeleteRoleDatasByRoleId(I)Ljava/util/ArrayList;

    move-result-object v1

    .line 263
    iget-object v2, p0, Lcom/chipsea/code/business/SyncBusiness;->roleIds:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_1b

    .line 265
    :cond_37
    iget-object p1, p0, Lcom/chipsea/code/business/SyncBusiness;->roleIds:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [J

    .line 266
    iget-object v1, p0, Lcom/chipsea/code/business/SyncBusiness;->roleIds:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_61

    const/4 v1, 0x0

    .line 267
    :goto_48
    iget-object v2, p0, Lcom/chipsea/code/business/SyncBusiness;->roleIds:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_61

    .line 268
    iget-object v2, p0, Lcom/chipsea/code/business/SyncBusiness;->roleIds:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    aput-wide v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_48

    .line 271
    :cond_61
    iget-object v1, p0, Lcom/chipsea/code/business/SyncBusiness;->roleIds:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_74

    .line 272
    invoke-virtual {v0, p1}, Lcom/chipsea/code/business/ApiImpl;->deleteRoleData([J)V

    .line 273
    new-instance p1, Lcom/chipsea/code/business/SyncBusiness$5;

    invoke-direct {p1, p0}, Lcom/chipsea/code/business/SyncBusiness$5;-><init>(Lcom/chipsea/code/business/SyncBusiness;)V

    invoke-virtual {v0, p1}, Lcom/chipsea/code/business/ApiImpl;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    :cond_74
    return-void
.end method

.method private upLoadRoleData(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_9

    .line 297
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 299
    :cond_9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 300
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_12
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/RoleInfo;

    .line 301
    iget-object v2, p0, Lcom/chipsea/code/business/SyncBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v1

    invoke-virtual {v2, v1}, Lcom/chipsea/code/engine/DataEngine;->findUnSyncRoleDatasByRoleId(I)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_12

    .line 303
    :cond_2c
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_44

    .line 304
    new-instance p1, Lcom/chipsea/code/business/ApiImpl;

    iget-object v1, p0, Lcom/chipsea/code/business/SyncBusiness;->context:Landroid/content/Context;

    invoke-direct {p1, v1}, Lcom/chipsea/code/business/ApiImpl;-><init>(Landroid/content/Context;)V

    .line 305
    invoke-virtual {p1, v0}, Lcom/chipsea/code/business/ApiImpl;->updateRoleData(Ljava/util/ArrayList;)V

    .line 306
    new-instance v0, Lcom/chipsea/code/business/SyncBusiness$6;

    invoke-direct {v0, p0}, Lcom/chipsea/code/business/SyncBusiness$6;-><init>(Lcom/chipsea/code/business/SyncBusiness;)V

    invoke-virtual {p1, v0}, Lcom/chipsea/code/business/ApiImpl;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    :cond_44
    return-void
.end method


# virtual methods
.method public syncRoleData()V
    .registers 3

    .line 56
    new-instance v0, Lcom/chipsea/code/business/ApiImpl;

    iget-object v1, p0, Lcom/chipsea/code/business/SyncBusiness;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/chipsea/code/business/ApiImpl;-><init>(Landroid/content/Context;)V

    .line 57
    invoke-virtual {v0}, Lcom/chipsea/code/business/ApiImpl;->getRoles()V

    .line 58
    new-instance v1, Lcom/chipsea/code/business/SyncBusiness$1;

    invoke-direct {v1, p0}, Lcom/chipsea/code/business/SyncBusiness$1;-><init>(Lcom/chipsea/code/business/SyncBusiness;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/code/business/ApiImpl;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    return-void
.end method

.method public syncRoleData(Lcom/chipsea/mode/RoleInfo;JLjava/lang/Long;)V
    .registers 13

    .line 353
    new-instance v7, Lcom/chipsea/code/business/ApiImpl;

    iget-object v0, p0, Lcom/chipsea/code/business/SyncBusiness;->context:Landroid/content/Context;

    invoke-direct {v7, v0}, Lcom/chipsea/code/business/ApiImpl;-><init>(Landroid/content/Context;)V

    .line 354
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v1

    invoke-virtual {p4}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    const/4 v2, 0x0

    move-object v0, v7

    move-wide v3, p2

    invoke-virtual/range {v0 .. v6}, Lcom/chipsea/code/business/ApiImpl;->getRoleData(IIJJ)V

    .line 355
    new-instance v6, Lcom/chipsea/code/business/SyncBusiness$7;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p4

    move-wide v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/chipsea/code/business/SyncBusiness$7;-><init>(Lcom/chipsea/code/business/SyncBusiness;Lcom/chipsea/mode/RoleInfo;Ljava/lang/Long;J)V

    invoke-virtual {v7, v6}, Lcom/chipsea/code/business/ApiImpl;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    return-void
.end method

.method public syncRoleData(Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_31

    .line 335
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_31

    .line 337
    :cond_9
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 338
    invoke-static {v0, v1}, Lcom/chipsea/code/util/TimeUtil;->parseTimes(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/chipsea/code/util/TimeUtil;->getSyncMonth(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/chipsea/code/util/TimeUtil;->getTimestamp(Ljava/lang/String;)J

    move-result-wide v2

    .line 339
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_31

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/mode/RoleInfo;

    .line 340
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {p0, v4, v2, v3, v5}, Lcom/chipsea/code/business/SyncBusiness;->syncRoleData(Lcom/chipsea/mode/RoleInfo;JLjava/lang/Long;)V

    goto :goto_1d

    :cond_31
    :goto_31
    return-void
.end method

.method public syncRoleData(Ljava/util/List;JLjava/lang/Long;)V
    .registers 6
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

    if-eqz p1, :cond_1d

    .line 345
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_1d

    .line 347
    :cond_9
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RoleInfo;

    .line 348
    invoke-virtual {p0, v0, p2, p3, p4}, Lcom/chipsea/code/business/SyncBusiness;->syncRoleData(Lcom/chipsea/mode/RoleInfo;JLjava/lang/Long;)V

    goto :goto_d

    :cond_1d
    :goto_1d
    return-void
.end method
