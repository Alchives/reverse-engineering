.class public Lcom/chipsea/code/business/JsonBusiness;
.super Ljava/lang/Object;
.source "JsonBusiness.java"


# static fields
.field private static instance:Lcom/chipsea/code/business/JsonBusiness;


# instance fields
.field private SEND_FNISH:I

.field private mDataEngine:Lcom/chipsea/code/engine/DataEngine;

.field private mGson:Lcom/google/gson/Gson;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 31
    iput v0, p0, Lcom/chipsea/code/business/JsonBusiness;->SEND_FNISH:I

    .line 34
    invoke-static {p1}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    .line 35
    new-instance p1, Lcom/google/gson/Gson;

    invoke-direct {p1}, Lcom/google/gson/Gson;-><init>()V

    iput-object p1, p0, Lcom/chipsea/code/business/JsonBusiness;->mGson:Lcom/google/gson/Gson;

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/code/business/JsonBusiness;)Lcom/chipsea/code/engine/DataEngine;
    .registers 1

    .line 26
    iget-object p0, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    return-object p0
.end method

.method static synthetic access$100(Lcom/chipsea/code/business/JsonBusiness;)I
    .registers 1

    .line 26
    iget p0, p0, Lcom/chipsea/code/business/JsonBusiness;->SEND_FNISH:I

    return p0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/chipsea/code/business/JsonBusiness;
    .registers 2

    .line 39
    sget-object v0, Lcom/chipsea/code/business/JsonBusiness;->instance:Lcom/chipsea/code/business/JsonBusiness;

    if-nez v0, :cond_f

    .line 40
    new-instance v0, Lcom/chipsea/code/business/JsonBusiness;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/chipsea/code/business/JsonBusiness;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/chipsea/code/business/JsonBusiness;->instance:Lcom/chipsea/code/business/JsonBusiness;

    .line 42
    :cond_f
    sget-object p0, Lcom/chipsea/code/business/JsonBusiness;->instance:Lcom/chipsea/code/business/JsonBusiness;

    return-object p0
.end method


# virtual methods
.method public onJsonLogin(Lcom/chipsea/mode/json/JsonLoginInfo;Ljava/lang/String;)V
    .registers 5

    .line 52
    iget-object v0, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->clearTables()V

    .line 54
    iget-object v0, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    new-instance v1, Lcom/chipsea/mode/RoleInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/RoleInfo;-><init>()V

    invoke-virtual {v0, v1}, Lcom/chipsea/code/engine/DataEngine;->setRole(Lcom/chipsea/mode/RoleInfo;)V

    .line 55
    iget-object v0, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    new-instance v1, Lcom/chipsea/mode/RoleInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/RoleInfo;-><init>()V

    invoke-virtual {v0, v1}, Lcom/chipsea/code/engine/DataEngine;->setMainRole(Lcom/chipsea/mode/RoleInfo;)V

    .line 56
    iget-object v0, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    new-instance v1, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    invoke-virtual {v0, v1}, Lcom/chipsea/code/engine/DataEngine;->setRoleData(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 58
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonLoginInfo;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object v0

    .line 59
    invoke-virtual {v0, p2}, Lcom/chipsea/mode/AccountInfo;->setPassword(Ljava/lang/String;)V

    .line 60
    iget-object p2, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p2, v0}, Lcom/chipsea/code/engine/DataEngine;->setAccount(Lcom/chipsea/mode/AccountInfo;)V

    .line 62
    iget-object p2, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/mode/AccountInfo;->getWeight_unit()I

    move-result v1

    invoke-virtual {p2, v1}, Lcom/chipsea/code/engine/DataEngine;->setWeightUnit(I)V

    .line 63
    iget-object p2, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/mode/AccountInfo;->getLength_unit()I

    move-result v1

    invoke-virtual {p2, v1}, Lcom/chipsea/code/engine/DataEngine;->setLengthUnit(I)V

    .line 65
    iget-object p2, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonLoginInfo;->getRemind()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v0}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v0

    invoke-virtual {p2, v1, v0}, Lcom/chipsea/code/engine/DataEngine;->storeRemindWeightTime(Ljava/util/ArrayList;I)V

    .line 67
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonLoginInfo;->getRole()Ljava/util/ArrayList;

    move-result-object p1

    if-eqz p1, :cond_85

    .line 68
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_85

    .line 69
    iget-object p2, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p2, v1}, Lcom/chipsea/code/engine/DataEngine;->setRole(Lcom/chipsea/mode/RoleInfo;)V

    .line 70
    iget-object p2, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p2, v1}, Lcom/chipsea/code/engine/DataEngine;->setMainRole(Lcom/chipsea/mode/RoleInfo;)V

    .line 71
    :goto_71
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-ge v0, p2, :cond_85

    .line 72
    iget-object p2, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p2, v1}, Lcom/chipsea/code/engine/DataEngine;->storeRole(Lcom/chipsea/mode/RoleInfo;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_71

    .line 75
    :cond_85
    iget-object p1, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p1}, Lcom/chipsea/code/engine/DataEngine;->isLoginFirst()Z

    move-result p1

    if-eqz p1, :cond_92

    .line 76
    iget-object p1, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p1}, Lcom/chipsea/code/engine/DataEngine;->setAppLogined()V

    :cond_92
    return-void
.end method

.method public onRegist(Ljava/lang/Object;)V
    .registers 5

    .line 166
    iget-object v0, p0, Lcom/chipsea/code/business/JsonBusiness;->mGson:Lcom/google/gson/Gson;

    invoke-virtual {v0, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 167
    iget-object v0, p0, Lcom/chipsea/code/business/JsonBusiness;->mGson:Lcom/google/gson/Gson;

    const-class v1, Lcom/chipsea/mode/json/JsonLoginInfo;

    invoke-virtual {v0, p1, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/json/JsonLoginInfo;

    .line 169
    iget-object v0, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    new-instance v1, Lcom/chipsea/mode/RoleInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/RoleInfo;-><init>()V

    invoke-virtual {v0, v1}, Lcom/chipsea/code/engine/DataEngine;->setRole(Lcom/chipsea/mode/RoleInfo;)V

    .line 170
    iget-object v0, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    new-instance v1, Lcom/chipsea/mode/RoleInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/RoleInfo;-><init>()V

    invoke-virtual {v0, v1}, Lcom/chipsea/code/engine/DataEngine;->setMainRole(Lcom/chipsea/mode/RoleInfo;)V

    .line 171
    iget-object v0, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    new-instance v1, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    invoke-virtual {v0, v1}, Lcom/chipsea/code/engine/DataEngine;->setRoleData(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 172
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonLoginInfo;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object v0

    .line 174
    iget-object v1, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v1, v0}, Lcom/chipsea/code/engine/DataEngine;->setAccount(Lcom/chipsea/mode/AccountInfo;)V

    .line 176
    iget-object v1, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/mode/AccountInfo;->getLength_unit()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/code/engine/DataEngine;->setLengthUnit(I)V

    .line 177
    iget-object v1, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/mode/AccountInfo;->getWeight_unit()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/code/engine/DataEngine;->setWeightUnit(I)V

    .line 179
    iget-object v1, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonLoginInfo;->getRemind()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {v0}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v0

    invoke-virtual {v1, p1, v0}, Lcom/chipsea/code/engine/DataEngine;->storeRemindWeightTime(Ljava/util/ArrayList;I)V

    return-void
.end method

.method public onSyncRoleDataInfo(JLjava/util/ArrayList;J)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;J)V"
        }
    .end annotation

    .line 112
    iget-object v0, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0, p1, p2}, Lcom/chipsea/code/engine/DataEngine;->getSyncDataInfo(J)Lcom/chipsea/mode/SyncDataInfo;

    move-result-object p1

    if-eqz p1, :cond_10

    .line 114
    invoke-virtual {p1, p4, p5}, Lcom/chipsea/mode/SyncDataInfo;->setStart(J)V

    .line 115
    iget-object p2, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p2, p1}, Lcom/chipsea/code/engine/DataEngine;->moditySyncDataInfo(Lcom/chipsea/mode/SyncDataInfo;)V

    .line 117
    :cond_10
    iget-object p1, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p1, p3}, Lcom/chipsea/code/engine/DataEngine;->parseRoleData(Ljava/util/List;)V

    return-void
.end method

.method public onSyncRoleDataInfo(Lcom/chipsea/mode/json/JsonAccountProfileInfo;J)V
    .registers 13

    if-nez p1, :cond_3

    return-void

    .line 88
    :cond_3
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonAccountProfileInfo;->getMdata()Ljava/util/ArrayList;

    move-result-object p1

    .line 89
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_56

    const/4 v0, 0x0

    .line 90
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v0

    int-to-long v0, v0

    .line 91
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 92
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_22
    move-wide v3, v0

    :cond_23
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RoleDataInfo;

    .line 93
    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 94
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v1

    int-to-long v1, v1

    cmp-long v5, v3, v1

    if-eqz v5, :cond_23

    move-object v2, p0

    move-object v5, v8

    move-wide v6, p2

    .line 95
    invoke-virtual/range {v2 .. v7}, Lcom/chipsea/code/business/JsonBusiness;->onSyncRoleDataInfo(JLjava/util/ArrayList;J)V

    .line 96
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v0

    int-to-long v0, v0

    .line 97
    invoke-virtual {v8}, Ljava/util/ArrayList;->clear()V

    goto :goto_22

    .line 100
    :cond_4a
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_56

    move-object v2, p0

    move-object v5, v8

    move-wide v6, p2

    .line 101
    invoke-virtual/range {v2 .. v7}, Lcom/chipsea/code/business/JsonBusiness;->onSyncRoleDataInfo(JLjava/util/ArrayList;J)V

    :cond_56
    return-void
.end method

.method public onSyncRoleDataInfo(Lcom/chipsea/mode/json/JsonAccountProfileInfo;Lcom/chipsea/mode/RoleInfo;JJLandroid/content/Context;Landroid/os/Handler;)V
    .registers 11

    if-nez p1, :cond_3

    return-void

    .line 131
    :cond_3
    new-instance p7, Lcom/chipsea/mode/SyncDataInfo;

    invoke-direct {p7}, Lcom/chipsea/mode/SyncDataInfo;-><init>()V

    .line 132
    invoke-virtual {p2}, Lcom/chipsea/mode/RoleInfo;->getAccount_id()I

    move-result v0

    invoke-virtual {p7, v0}, Lcom/chipsea/mode/SyncDataInfo;->setAccount_id(I)V

    .line 133
    invoke-virtual {p2}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result p2

    int-to-long v0, p2

    invoke-virtual {p7, v0, v1}, Lcom/chipsea/mode/SyncDataInfo;->setRole_id(J)V

    .line 134
    invoke-virtual {p7, p5, p6}, Lcom/chipsea/mode/SyncDataInfo;->setEnd(J)V

    .line 135
    invoke-virtual {p7, p3, p4}, Lcom/chipsea/mode/SyncDataInfo;->setStart(J)V

    .line 136
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonAccountProfileInfo;->getLastsync()J

    move-result-wide p2

    invoke-virtual {p7, p2, p3}, Lcom/chipsea/mode/SyncDataInfo;->setLastsync(J)V

    .line 137
    iget-object p2, p0, Lcom/chipsea/code/business/JsonBusiness;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p2, p7}, Lcom/chipsea/code/engine/DataEngine;->storeSyncDataInfo(Lcom/chipsea/mode/SyncDataInfo;)V

    .line 139
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonAccountProfileInfo;->getMdata()Ljava/util/ArrayList;

    move-result-object p1

    if-eqz p1, :cond_41

    .line 140
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-lez p2, :cond_41

    .line 141
    new-instance p2, Lcom/chipsea/code/business/JsonBusiness$1;

    invoke-direct {p2, p0, p1, p8}, Lcom/chipsea/code/business/JsonBusiness$1;-><init>(Lcom/chipsea/code/business/JsonBusiness;Ljava/util/List;Landroid/os/Handler;)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Void;

    .line 152
    invoke-virtual {p2, p1}, Lcom/chipsea/code/business/JsonBusiness$1;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_46

    .line 154
    :cond_41
    iget p1, p0, Lcom/chipsea/code/business/JsonBusiness;->SEND_FNISH:I

    invoke-virtual {p8, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :goto_46
    return-void
.end method
