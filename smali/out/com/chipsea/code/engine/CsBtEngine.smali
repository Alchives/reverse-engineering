.class public Lcom/chipsea/code/engine/CsBtEngine;
.super Ljava/lang/Object;
.source "CsBtEngine.java"

# interfaces
.implements Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CsBtEngine"

.field private static instance:Lcom/chipsea/code/engine/CsBtEngine;

.field private static mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;


# instance fields
.field private context:Landroid/content/Context;

.field private curRoleMatchHistoryDataList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation
.end field

.field private delayTimer:Lcom/chipsea/code/business/DelayTimer;

.field private deviceType:I

.field private hasSyncHistoryEnd:Z

.field private isReconectable:Z

.field private jdSyncRoleResponse:Z

.field private listerner:Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;

.field private mDataEngine:Lcom/chipsea/code/engine/DataEngine;

.field private mHandler:Landroid/os/Handler;

.field private mLastWeight_time:Ljava/lang/String;

.field private mRecWeightData:Z

.field private mRoleList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/btlib/protocal/RoleInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mUserInfoSyncing:Z

.field private mac:Ljava/lang/String;

.field private protocalType:Ljava/lang/String;

.field private times:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private write:Landroid/bluetooth/BluetoothGattCharacteristic;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 54
    iput-boolean v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mUserInfoSyncing:Z

    .line 55
    iput-boolean v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mRecWeightData:Z

    const/4 v0, 0x1

    .line 219
    iput-boolean v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->isReconectable:Z

    .line 370
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine;->curRoleMatchHistoryDataList:Ljava/util/List;

    const-string v1, ""

    .line 371
    iput-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine;->mLastWeight_time:Ljava/lang/String;

    .line 372
    iput-boolean v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->hasSyncHistoryEnd:Z

    .line 373
    new-instance v0, Lcom/chipsea/code/business/DelayTimer;

    new-instance v1, Lcom/chipsea/code/engine/CsBtEngine$2;

    invoke-direct {v1, p0}, Lcom/chipsea/code/engine/CsBtEngine$2;-><init>(Lcom/chipsea/code/engine/CsBtEngine;)V

    invoke-direct {v0, v1}, Lcom/chipsea/code/business/DelayTimer;-><init>(Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->delayTimer:Lcom/chipsea/code/business/DelayTimer;

    .line 58
    iput-object p1, p0, Lcom/chipsea/code/engine/CsBtEngine;->context:Landroid/content/Context;

    .line 59
    new-instance v0, Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-direct {v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;-><init>()V

    sput-object v0, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    .line 60
    invoke-virtual {v0, p0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->setBluetoothListener(Lcom/chipsea/btlib/util/CsBtUtil_v11$OnBluetoothListener;)V

    .line 61
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mHandler:Landroid/os/Handler;

    .line 62
    invoke-static {p1}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    return-void
.end method

.method private WriteLog(Ljava/lang/String;)V
    .registers 3

    .line 730
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->TAG:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$000()Lcom/chipsea/btlib/util/CsBtUtil_v11;
    .registers 1

    .line 38
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    return-object v0
.end method

.method static synthetic access$100(Lcom/chipsea/code/engine/CsBtEngine;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mUserInfoSyncing:Z

    return p0
.end method

.method static synthetic access$102(Lcom/chipsea/code/engine/CsBtEngine;Z)Z
    .registers 2

    .line 38
    iput-boolean p1, p0, Lcom/chipsea/code/engine/CsBtEngine;->mUserInfoSyncing:Z

    return p1
.end method

.method static synthetic access$200(Lcom/chipsea/code/engine/CsBtEngine;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mRecWeightData:Z

    return p0
.end method

.method static synthetic access$300(Lcom/chipsea/code/engine/CsBtEngine;)Landroid/bluetooth/BluetoothGattCharacteristic;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/chipsea/code/engine/CsBtEngine;->write:Landroid/bluetooth/BluetoothGattCharacteristic;

    return-object p0
.end method

.method static synthetic access$402(Lcom/chipsea/code/engine/CsBtEngine;Z)Z
    .registers 2

    .line 38
    iput-boolean p1, p0, Lcom/chipsea/code/engine/CsBtEngine;->hasSyncHistoryEnd:Z

    return p1
.end method

.method static synthetic access$500(Lcom/chipsea/code/engine/CsBtEngine;)Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/chipsea/code/engine/CsBtEngine;->listerner:Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;

    return-object p0
.end method

.method static synthetic access$600(Lcom/chipsea/code/engine/CsBtEngine;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/chipsea/code/engine/CsBtEngine;->jdSyncRoleResponse:Z

    return p0
.end method

.method static synthetic access$700(Lcom/chipsea/code/engine/CsBtEngine;)Lcom/chipsea/code/engine/DataEngine;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    return-object p0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/CsBtEngine;
    .registers 3

    .line 66
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->instance:Lcom/chipsea/code/engine/CsBtEngine;

    if-nez v0, :cond_1b

    .line 67
    const-class v0, Lcom/chipsea/code/engine/CsBtEngine;

    monitor-enter v0

    .line 68
    :try_start_7
    sget-object v1, Lcom/chipsea/code/engine/CsBtEngine;->instance:Lcom/chipsea/code/engine/CsBtEngine;

    if-nez v1, :cond_16

    .line 69
    new-instance v1, Lcom/chipsea/code/engine/CsBtEngine;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/chipsea/code/engine/CsBtEngine;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/chipsea/code/engine/CsBtEngine;->instance:Lcom/chipsea/code/engine/CsBtEngine;

    .line 71
    :cond_16
    monitor-exit v0

    goto :goto_1b

    :catchall_18
    move-exception p0

    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_18

    throw p0

    .line 73
    :cond_1b
    :goto_1b
    sget-object p0, Lcom/chipsea/code/engine/CsBtEngine;->instance:Lcom/chipsea/code/engine/CsBtEngine;

    return-object p0
.end method

.method private getRoleInfo()V
    .registers 8

    .line 642
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/db/RoleDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDBUtil;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v1}, Lcom/chipsea/code/engine/DataEngine;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/code/db/RoleDBUtil;->findRoleAllByAccountId(I)Ljava/util/ArrayList;

    move-result-object v0

    .line 643
    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine;->context:Landroid/content/Context;

    invoke-static {v1}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v1

    .line 644
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/chipsea/code/engine/CsBtEngine;->mRoleList:Ljava/util/ArrayList;

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 645
    :goto_23
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_9b

    .line 646
    new-instance v4, Lcom/chipsea/btlib/protocal/RoleInfo;

    invoke-direct {v4}, Lcom/chipsea/btlib/protocal/RoleInfo;-><init>()V

    .line 647
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v5}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/chipsea/code/util/TimeUtil;->getAgeThroughBirthday(Ljava/lang/String;)I

    move-result v5

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    iput-byte v5, v4, Lcom/chipsea/btlib/protocal/RoleInfo;->age:B

    .line 648
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v5}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v5

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    iput-byte v5, v4, Lcom/chipsea/btlib/protocal/RoleInfo;->height:B

    .line 649
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v5}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v5

    iput v5, v4, Lcom/chipsea/btlib/protocal/RoleInfo;->roleId:I

    .line 650
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v5}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v5

    const-string v6, "\u7537"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_72

    const/4 v5, 0x1

    .line 651
    iput-byte v5, v4, Lcom/chipsea/btlib/protocal/RoleInfo;->sex:B

    goto :goto_74

    .line 653
    :cond_72
    iput-byte v2, v4, Lcom/chipsea/btlib/protocal/RoleInfo;->sex:B

    .line 656
    :goto_74
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v5}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v5

    invoke-virtual {v1, v5}, Lcom/chipsea/code/db/RoleDataDBUtil;->findLastRoleDataByRoleId(I)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v5

    if-eqz v5, :cond_91

    .line 658
    invoke-virtual {v5}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v5

    const/high16 v6, 0x41200000    # 10.0f

    mul-float v5, v5, v6

    float-to-int v5, v5

    int-to-short v5, v5

    iput-short v5, v4, Lcom/chipsea/btlib/protocal/RoleInfo;->weight:S

    goto :goto_93

    .line 660
    :cond_91
    iput-short v2, v4, Lcom/chipsea/btlib/protocal/RoleInfo;->weight:S

    .line 662
    :goto_93
    iget-object v5, p0, Lcom/chipsea/code/engine/CsBtEngine;->mRoleList:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_23

    :cond_9b
    return-void
.end method

.method private parseHistoryData(Lcom/chipsea/btlib/model/device/CsFatScale;)V
    .registers 9

    .line 286
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getWeighingDate()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    const-wide/32 v2, 0x4b3cca80

    cmp-long v4, v0, v2

    if-gez v4, :cond_10

    return-void

    .line 290
    :cond_10
    iget-boolean v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->hasSyncHistoryEnd:Z

    if-eqz v0, :cond_1a

    const/4 v0, 0x0

    .line 291
    iput-boolean v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->hasSyncHistoryEnd:Z

    .line 292
    invoke-virtual {p0}, Lcom/chipsea/code/engine/CsBtEngine;->clearHistory()V

    .line 295
    :cond_1a
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/chipsea/code/util/StandardUtil;->csDeviceDataToRoleDataInfo(Lcom/chipsea/btlib/model/device/CsDevice;I)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v0

    .line 297
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getWeighingDate()Ljava/util/Date;

    move-result-object v1

    invoke-static {v1}, Lcom/chipsea/code/util/TimeUtil;->dateTimeChange(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    .line 299
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getRoleId()I

    move-result v1

    if-lez v1, :cond_da

    .line 300
    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getRoleId()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/code/engine/DataEngine;->findRole(I)Lcom/chipsea/mode/RoleInfo;

    move-result-object v1

    if-eqz v1, :cond_b1

    .line 302
    iget-object v2, p0, Lcom/chipsea/code/engine/CsBtEngine;->context:Landroid/content/Context;

    invoke-static {v2}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v2

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v3

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v4

    float-to-double v4, v4

    invoke-virtual {v2, v3, v4, v5}, Lcom/chipsea/code/util/StandardUtil;->getBMI(ID)F

    move-result v2

    .line 303
    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v4

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v5

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/chipsea/code/util/TimeUtil;->getAgeThroughBirthday(Ljava/lang/String;)I

    move-result v6

    invoke-static {v3, v4, v5, v6}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getBMR(Ljava/lang/String;FII)F

    move-result v3

    invoke-virtual {v0, v3}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    const/high16 v3, 0x42200000    # 40.0f

    cmpl-float v4, v2, v3

    if-lez v4, :cond_78

    const/high16 v2, 0x42200000    # 40.0f

    .line 304
    :cond_78
    invoke-virtual {v0, v2}, Lcom/chipsea/mode/RoleDataInfo;->setBmi(F)V

    .line 305
    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getAccount_id()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    .line 306
    sget-object v2, Lcom/chipsea/code/engine/CsBtEngine;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ID:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ";\u89d2\u8272\u6635\u79f0\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 307
    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine;->curRoleMatchHistoryDataList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 309
    :cond_b1
    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v1, v0}, Lcom/chipsea/code/engine/DataEngine;->storeRoleData(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 310
    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine;->times:Ljava/util/ArrayList;

    if-nez v1, :cond_c2

    .line 311
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine;->times:Ljava/util/ArrayList;

    goto :goto_c5

    .line 313
    :cond_c2
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 315
    :goto_c5
    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine;->times:Ljava/util/ArrayList;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 316
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getRoleId()I

    move-result p1

    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine;->times:Ljava/util/ArrayList;

    invoke-virtual {v0, p1, v1}, Lcom/chipsea/code/engine/DataEngine;->parseLocalRoleData(ILjava/util/ArrayList;)V

    goto :goto_dd

    .line 319
    :cond_da
    invoke-direct {p0, v0}, Lcom/chipsea/code/engine/CsBtEngine;->parseHistoryDataWithImpedance(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 321
    :goto_dd
    iget-object p1, p0, Lcom/chipsea/code/engine/CsBtEngine;->delayTimer:Lcom/chipsea/code/business/DelayTimer;

    const-wide/16 v0, 0x7d0

    invoke-virtual {p1, v0, v1}, Lcom/chipsea/code/business/DelayTimer;->check(J)V

    return-void
.end method

.method private parseHistoryDataWithImpedance(Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 9

    .line 330
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine;->mLastWeight_time:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 333
    :cond_d
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mLastWeight_time:Ljava/lang/String;

    .line 335
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/db/RoleDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDBUtil;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v1}, Lcom/chipsea/code/engine/DataEngine;->getMainRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getAccount_id()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/code/db/RoleDBUtil;->findRoleAllByAccountId(I)Ljava/util/ArrayList;

    move-result-object v0

    .line 336
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 337
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_30
    :goto_30
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_68

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/mode/RoleInfo;

    .line 338
    iget-object v5, p0, Lcom/chipsea/code/engine/CsBtEngine;->context:Landroid/content/Context;

    invoke-static {v5}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v5

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/chipsea/code/db/RoleDataDBUtil;->findLastRoleDataByRoleId(I)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v5

    if-eqz v5, :cond_30

    .line 340
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v6

    invoke-virtual {v5}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v5

    sub-float/2addr v6, v5

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const/high16 v6, 0x40400000    # 3.0f

    cmpg-float v5, v5, v6

    if-gtz v5, :cond_62

    const/4 v3, 0x1

    :cond_62
    if-eqz v3, :cond_30

    .line 342
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_30

    .line 347
    :cond_68
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ne v0, v4, :cond_ab

    .line 348
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v0

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v0, p1, v1}, Lcom/chipsea/code/util/StandardUtil;->fillFatWithImpedance(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)V

    .line 349
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->curRoleMatchHistoryDataList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 350
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/engine/DataEngine;->storeRoleData(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 351
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->times:Ljava/util/ArrayList;

    if-nez v0, :cond_93

    .line 352
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->times:Ljava/util/ArrayList;

    goto :goto_96

    .line 354
    :cond_93
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 356
    :goto_96
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->times:Ljava/util/ArrayList;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 357
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result p1

    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine;->times:Ljava/util/ArrayList;

    invoke-virtual {v0, p1, v1}, Lcom/chipsea/code/engine/DataEngine;->parseLocalRoleData(ILjava/util/ArrayList;)V

    goto :goto_ee

    .line 359
    :cond_ab
    new-instance v0, Lcom/chipsea/mode/json/WeightTmpEntity;

    invoke-direct {v0}, Lcom/chipsea/mode/json/WeightTmpEntity;-><init>()V

    .line 360
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getR1()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/json/WeightTmpEntity;->setImpedance(F)V

    .line 361
    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine;->context:Landroid/content/Context;

    invoke-static {v1}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/code/util/PrefsUtil;->getAccountInfo()Lcom/chipsea/mode/AccountInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/mode/json/WeightTmpEntity;->setAccount_id(J)V

    .line 362
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/json/WeightTmpEntity;->setWeight(F)V

    .line 363
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/json/WeightTmpEntity;->setWeight_time(Ljava/lang/String;)V

    .line 364
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleWeight()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/json/WeightTmpEntity;->setScaleweight(Ljava/lang/String;)V

    .line 365
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result p1

    invoke-virtual {v0, p1}, Lcom/chipsea/mode/json/WeightTmpEntity;->setScaleproperty(B)V

    .line 366
    iget-object p1, p0, Lcom/chipsea/code/engine/CsBtEngine;->context:Landroid/content/Context;

    invoke-static {p1}, Lcom/chipsea/code/db/WeightTmpDB;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/WeightTmpDB;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/chipsea/code/db/WeightTmpDB;->create(Lcom/chipsea/mode/json/WeightTmpEntity;)V

    :goto_ee
    return-void
.end method

.method private witeJDRoleInfo()V
    .registers 11

    .line 529
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->TAG:Ljava/lang/String;

    const-string v1, "JD==============================v10"

    invoke-static {v0, v1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 530
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getCurRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    .line 532
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u7537"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v1, 0x0

    .line 535
    iput-boolean v1, p0, Lcom/chipsea/code/engine/CsBtEngine;->jdSyncRoleResponse:Z

    .line 536
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 538
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v1

    and-int/lit16 v1, v1, 0xff

    int-to-byte v9, v1

    .line 539
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/util/TimeUtil;->getAgeThroughBirthday(Ljava/lang/String;)I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    int-to-byte v8, v0

    .line 540
    new-instance v0, Lcom/chipsea/code/engine/CsBtEngine$5;

    move-object v3, v0

    move-object v4, p0

    invoke-direct/range {v3 .. v9}, Lcom/chipsea/code/engine/CsBtEngine$5;-><init>(Lcom/chipsea/code/engine/CsBtEngine;JBBB)V

    invoke-static {v0}, Lcom/chipsea/btlib/util/ThreadUtil;->executeThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private writeRoleInfo()V
    .registers 6

    .line 600
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->TAG:Ljava/lang/String;

    const-string v1, "OKOK==============================v10"

    invoke-static {v0, v1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 601
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getCurRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    .line 603
    iget v1, p0, Lcom/chipsea/code/engine/CsBtEngine;->deviceType:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-ne v1, v4, :cond_21

    .line 604
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v1

    const-string v4, "\u7537"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    goto :goto_2f

    .line 610
    :cond_21
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v1

    const-string v4, "\u5973"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    goto :goto_2f

    :cond_2e
    const/4 v2, 0x1

    .line 617
    :goto_2f
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v1

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 618
    new-instance v3, Lcom/chipsea/code/engine/CsBtEngine$7;

    invoke-direct {v3, p0, v0, v2, v1}, Lcom/chipsea/code/engine/CsBtEngine$7;-><init>(Lcom/chipsea/code/engine/CsBtEngine;Lcom/chipsea/mode/RoleInfo;BB)V

    invoke-static {v3}, Lcom/chipsea/btlib/util/ThreadUtil;->executeThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private writeRoleInfoWithV11()V
    .registers 6

    .line 564
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->TAG:Ljava/lang/String;

    const-string v1, "OKOK=============================v11"

    invoke-static {v0, v1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 565
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mRoleList:Ljava/util/ArrayList;

    if-nez v0, :cond_c

    return-void

    .line 569
    :cond_c
    invoke-static {v0}, Lcom/chipsea/btlib/protocal/syncChipseaInstruction;->sycnAllRoleInfo_v11(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v1, 0x0

    .line 570
    :goto_11
    iget-object v2, p0, Lcom/chipsea/code/engine/CsBtEngine;->mRoleList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_40

    .line 571
    sget-object v2, Lcom/chipsea/code/engine/CsBtEngine;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " =="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/chipsea/code/engine/CsBtEngine;->mRoleList:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/btlib/protocal/RoleInfo;

    invoke-virtual {v4}, Lcom/chipsea/btlib/protocal/RoleInfo;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 573
    :cond_40
    new-instance v1, Lcom/chipsea/code/engine/CsBtEngine$6;

    invoke-direct {v1, p0, v0}, Lcom/chipsea/code/engine/CsBtEngine$6;-><init>(Lcom/chipsea/code/engine/CsBtEngine;Ljava/util/ArrayList;)V

    invoke-static {v1}, Lcom/chipsea/btlib/util/ThreadUtil;->executeThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public BluetoothTurnOff()V
    .registers 3

    .line 669
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->listerner:Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    .line 671
    invoke-interface {v0, v1}, Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;->bluetoothStateChange(I)V

    .line 673
    :cond_8
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->isFatScale()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 674
    invoke-virtual {p0}, Lcom/chipsea/code/engine/CsBtEngine;->stopAutoConnect()V

    .line 675
    invoke-virtual {p0}, Lcom/chipsea/code/engine/CsBtEngine;->forceCloseBLE()V

    :cond_16
    return-void
.end method

.method public BluetoothTurnOn()V
    .registers 4

    .line 688
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->listerner:Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 690
    invoke-interface {v0, v1}, Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;->bluetoothStateChange(I)V

    .line 692
    :cond_8
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Device Info: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v2}, Lcom/chipsea/code/engine/DataEngine;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/mode/ScaleInfo;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 693
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->isFatScale()Z

    move-result v0

    if-eqz v0, :cond_54

    .line 694
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/ScaleInfo;->getMac()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v1}, Lcom/chipsea/code/engine/DataEngine;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/ScaleInfo;->getProcotalType()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v2}, Lcom/chipsea/code/engine/DataEngine;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/mode/ScaleInfo;->getProduct_id()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/chipsea/code/engine/CsBtEngine;->connectDevice(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_5a

    .line 696
    :cond_54
    invoke-virtual {p0}, Lcom/chipsea/code/engine/CsBtEngine;->stopSearch()V

    .line 697
    invoke-virtual {p0}, Lcom/chipsea/code/engine/CsBtEngine;->startSearch()V

    :goto_5a
    return-void
.end method

.method public BluetoothTurningOff()V
    .registers 1

    .line 762
    invoke-virtual {p0}, Lcom/chipsea/code/engine/CsBtEngine;->stopSearch()V

    return-void
.end method

.method public LocationModeChanged()V
    .registers 3

    .line 681
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->listerner:Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;

    if-eqz v0, :cond_9

    const/16 v1, 0xa

    .line 682
    invoke-interface {v0, v1}, Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;->bluetoothStateChange(I)V

    :cond_9
    return-void
.end method

.method public bluetoothStateChange(I)V
    .registers 3

    const/4 v0, 0x5

    if-ne p1, v0, :cond_8

    const-string v0, "\u84dd\u7259GATT\u8fde\u63a5\u6210\u529f"

    .line 712
    invoke-direct {p0, v0}, Lcom/chipsea/code/engine/CsBtEngine;->WriteLog(Ljava/lang/String;)V

    .line 716
    :cond_8
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->listerner:Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;

    if-eqz v0, :cond_f

    .line 717
    invoke-interface {v0, p1}, Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;->bluetoothStateChange(I)V

    :cond_f
    return-void
.end method

.method public bluetoothWriteChannelDone(Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .registers 5

    .line 445
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    if-nez v0, :cond_5

    return-void

    .line 448
    :cond_5
    invoke-direct {p0}, Lcom/chipsea/code/engine/CsBtEngine;->getRoleInfo()V

    .line 449
    iput-object p1, p0, Lcom/chipsea/code/engine/CsBtEngine;->write:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 450
    sget-object p1, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/ScaleInfo;->getMac()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->getDeviceInfo(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chipsea/code/engine/CsBtEngine;->deviceType:I

    .line 451
    iget-object p1, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p1}, Lcom/chipsea/code/engine/DataEngine;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/mode/ScaleInfo;->getVersion()I

    move-result p1

    .line 452
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u672c\u5730\u534f\u8bae\u7248\u672c===================V"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 453
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->protocalType:Ljava/lang/String;

    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->JD:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {v1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_54

    .line 454
    invoke-direct {p0}, Lcom/chipsea/code/engine/CsBtEngine;->witeJDRoleInfo()V

    goto :goto_a5

    .line 455
    :cond_54
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->protocalType:Ljava/lang/String;

    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->ALIBABA:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {v1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_91

    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->protocalType:Ljava/lang/String;

    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->OKOKCloud:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {v1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    goto :goto_91

    .line 463
    :cond_71
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->protocalType:Ljava/lang/String;

    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->LEXIN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {v1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_85

    .line 464
    sget-object p1, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-virtual {p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->startLeXinMeasure()V

    goto :goto_a5

    :cond_85
    const/16 v0, 0x11

    if-ne p1, v0, :cond_8d

    .line 467
    invoke-direct {p0}, Lcom/chipsea/code/engine/CsBtEngine;->writeRoleInfoWithV11()V

    goto :goto_a5

    .line 469
    :cond_8d
    invoke-direct {p0}, Lcom/chipsea/code/engine/CsBtEngine;->writeRoleInfo()V

    goto :goto_a5

    .line 456
    :cond_91
    :goto_91
    sget-object p1, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-virtual {p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->syncTime2Scale()V

    const-wide/16 v0, 0x1f4

    .line 458
    :try_start_98
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_9b
    .catch Ljava/lang/InterruptedException; {:try_start_98 .. :try_end_9b} :catch_9c

    goto :goto_a0

    :catch_9c
    move-exception p1

    .line 460
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 462
    :goto_a0
    sget-object p1, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-virtual {p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->enableHistroryService()V

    :goto_a5
    return-void
.end method

.method public broadcastChipseaData(Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;)V
    .registers 3

    .line 185
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->listerner:Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;

    if-eqz v0, :cond_7

    .line 186
    invoke-interface {v0, p1}, Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;->broadcastChipseaData(Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;)V

    :cond_7
    return-void
.end method

.method public broadcastData(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    return-void
.end method

.method public clearHistory()V
    .registers 2

    .line 277
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->curRoleMatchHistoryDataList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public closeGATT(Z)V
    .registers 3

    .line 123
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    if-nez v0, :cond_5

    return-void

    .line 126
    :cond_5
    invoke-virtual {v0, p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->forceClose(Z)V

    return-void
.end method

.method public connectDevice(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 7

    .line 158
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    if-eqz v0, :cond_84

    invoke-virtual {v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->isBluetoothEnable()Z

    move-result v0

    if-eqz v0, :cond_84

    if-nez p1, :cond_e

    goto/16 :goto_84

    .line 161
    :cond_e
    iput-object p1, p0, Lcom/chipsea/code/engine/CsBtEngine;->mac:Ljava/lang/String;

    .line 162
    iput-object p2, p0, Lcom/chipsea/code/engine/CsBtEngine;->protocalType:Ljava/lang/String;

    .line 163
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Connect Device protocalType===>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 164
    iput-boolean v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mUserInfoSyncing:Z

    .line 165
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->JD:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_41

    .line 166
    sget-object p2, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->JD:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {p2, p1, v0, p3}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->autoConnect(Ljava/lang/String;Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;I)V

    goto :goto_84

    .line 167
    :cond_41
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->ALIBABA:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_55

    .line 168
    sget-object p2, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->ALIBABA:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {p2, p1, v0, p3}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->autoConnect(Ljava/lang/String;Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;I)V

    goto :goto_84

    .line 169
    :cond_55
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->OKOKCloud:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_69

    .line 170
    sget-object p2, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->OKOKCloud:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {p2, p1, v0, p3}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->autoConnect(Ljava/lang/String;Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;I)V

    goto :goto_84

    .line 171
    :cond_69
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->LEXIN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7d

    .line 172
    sget-object p2, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->LEXIN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {p2, p1, v0, p3}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->autoConnect(Ljava/lang/String;Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;I)V

    goto :goto_84

    .line 174
    :cond_7d
    sget-object p2, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->OKOK:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {p2, p1, v0, p3}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->autoConnect(Ljava/lang/String;Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;I)V

    :cond_84
    :goto_84
    return-void
.end method

.method public forceCloseBLE()V
    .registers 2

    .line 151
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    if-nez v0, :cond_5

    return-void

    .line 154
    :cond_5
    invoke-virtual {v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->disconnectGATT()V

    return-void
.end method

.method public getCurBluetoothState()I
    .registers 2

    .line 94
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    .line 97
    :cond_6
    invoke-virtual {v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->getCurBluetoothState()I

    move-result v0

    return v0
.end method

.method public getRoleDataHistoryCount()I
    .registers 2

    .line 270
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->curRoleMatchHistoryDataList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public isBluetoothEnable()Z
    .registers 2

    .line 87
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    .line 90
    :cond_6
    invoke-virtual {v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->isBluetoothEnable()Z

    move-result v0

    return v0
.end method

.method public isConnected()Z
    .registers 2

    .line 722
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    .line 725
    :cond_6
    invoke-virtual {v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->isConnected()Z

    move-result v0

    return v0
.end method

.method public isOKOKV12()Z
    .registers 5

    .line 508
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/ScaleInfo;->getVersion()I

    move-result v0

    .line 510
    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v1}, Lcom/chipsea/code/engine/DataEngine;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/ScaleInfo;->getType_id()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_19

    goto :goto_4a

    .line 513
    :cond_19
    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine;->protocalType:Ljava/lang/String;

    sget-object v3, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->OKOK:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {v3}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    const/16 v1, 0x10

    if-ne v0, v1, :cond_2c

    goto :goto_4a

    .line 515
    :cond_2c
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->protocalType:Ljava/lang/String;

    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->ALIBABA:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {v1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4a

    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->protocalType:Ljava/lang/String;

    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->OKOKCloud:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    .line 516
    invoke-virtual {v1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_49

    goto :goto_4a

    :cond_49
    const/4 v2, 0x0

    :cond_4a
    :goto_4a
    return v2
.end method

.method public isReconectable()Z
    .registers 2

    .line 236
    iget-boolean v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->isReconectable:Z

    return v0
.end method

.method public jdSyncRoleResponse()V
    .registers 2

    const/4 v0, 0x1

    .line 767
    iput-boolean v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->jdSyncRoleResponse:Z

    return-void
.end method

.method public matchUserMsg(Lcom/chipsea/btlib/model/device/CsFatConfirm;)V
    .registers 3

    .line 213
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->listerner:Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;

    if-eqz v0, :cond_7

    .line 214
    invoke-interface {v0, p1}, Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;->matchUserMsg(Lcom/chipsea/btlib/model/device/CsFatConfirm;)V

    :cond_7
    return-void
.end method

.method public openBluetooth(Z)V
    .registers 3

    .line 77
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    if-nez v0, :cond_5

    return-void

    .line 80
    :cond_5
    invoke-virtual {v0, p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->openBluetooth(Z)V

    return-void
.end method

.method public reConnect()V
    .registers 4

    .line 702
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mac:Ljava/lang/String;

    if-nez v0, :cond_5

    return-void

    .line 705
    :cond_5
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/ScaleInfo;->getMac()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v1}, Lcom/chipsea/code/engine/DataEngine;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/ScaleInfo;->getProcotalType()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v2}, Lcom/chipsea/code/engine/DataEngine;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/mode/ScaleInfo;->getProduct_id()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/chipsea/code/engine/CsBtEngine;->connectDevice(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v0, "\u84dd\u7259GATT\u8fde\u63a5\u65ad\u5f00,\u81ea\u52a8\u5c1d\u8bd5\u91cd\u65b0\u8fde\u63a5"

    .line 706
    invoke-direct {p0, v0}, Lcom/chipsea/code/engine/CsBtEngine;->WriteLog(Ljava/lang/String;)V

    return-void
.end method

.method public reSendAllRoleInfoV11()V
    .registers 3

    .line 475
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    if-nez v0, :cond_5

    return-void

    .line 478
    :cond_5
    invoke-virtual {v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->isConnected()Z

    move-result v0

    if-nez v0, :cond_c

    return-void

    .line 482
    :cond_c
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/ScaleInfo;->getProcotalType()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->OKOK:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {v1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_36

    .line 483
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/ScaleInfo;->getVersion()I

    move-result v0

    const/16 v1, 0x11

    if-ne v0, v1, :cond_36

    .line 485
    invoke-direct {p0}, Lcom/chipsea/code/engine/CsBtEngine;->getRoleInfo()V

    .line 486
    invoke-direct {p0}, Lcom/chipsea/code/engine/CsBtEngine;->writeRoleInfoWithV11()V

    :cond_36
    return-void
.end method

.method public registerReceiver(Landroid/content/Context;)V
    .registers 3

    .line 130
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    if-nez v0, :cond_5

    return-void

    .line 133
    :cond_5
    invoke-virtual {v0, p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->registerReceiver(Landroid/content/Context;)V

    return-void
.end method

.method public setOnCsBtBusinessListerner(Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;)V
    .registers 2

    .line 734
    iput-object p1, p0, Lcom/chipsea/code/engine/CsBtEngine;->listerner:Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;

    return-void
.end method

.method public setReConnectable(Z)V
    .registers 2

    .line 227
    iput-boolean p1, p0, Lcom/chipsea/code/engine/CsBtEngine;->isReconectable:Z

    return-void
.end method

.method public specialFatScaleInfo(Lcom/chipsea/btlib/model/device/CsFatScale;)V
    .registers 5

    .line 192
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getLockFlag()B

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_33

    .line 193
    iget v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->deviceType:I

    if-nez v0, :cond_2a

    .line 194
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    iget-object v2, p0, Lcom/chipsea/code/engine/CsBtEngine;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v2}, Lcom/chipsea/code/engine/DataEngine;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/mode/ScaleInfo;->getMac()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->getDeviceInfo(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->deviceType:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2a

    .line 196
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->cleanFatInfo()V

    const/4 v0, 0x0

    .line 197
    invoke-virtual {p1, v0}, Lcom/chipsea/btlib/model/device/CsFatScale;->setLockFlag(B)V

    .line 198
    invoke-direct {p0}, Lcom/chipsea/code/engine/CsBtEngine;->writeRoleInfo()V

    .line 201
    :cond_2a
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->isHistoryData()Z

    move-result v0

    if-eqz v0, :cond_33

    .line 202
    invoke-direct {p0, p1}, Lcom/chipsea/code/engine/CsBtEngine;->parseHistoryData(Lcom/chipsea/btlib/model/device/CsFatScale;)V

    .line 205
    :cond_33
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->listerner:Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;

    if-eqz v0, :cond_44

    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->isHistoryData()Z

    move-result v0

    if-nez v0, :cond_44

    .line 206
    iput-boolean v1, p0, Lcom/chipsea/code/engine/CsBtEngine;->mRecWeightData:Z

    .line 207
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->listerner:Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;

    invoke-interface {v0, p1}, Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;->specialFatScaleInfo(Lcom/chipsea/btlib/model/device/CsFatScale;)V

    :cond_44
    return-void
.end method

.method public startSearch()V
    .registers 2

    .line 108
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->isBluetoothEnable()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_10

    .line 111
    :cond_b
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-virtual {v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->startSearching()Z

    :cond_10
    :goto_10
    return-void
.end method

.method public stopAutoConnect()V
    .registers 2

    .line 144
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    if-nez v0, :cond_5

    return-void

    .line 147
    :cond_5
    invoke-virtual {v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->stopAutoConnect()V

    return-void
.end method

.method public stopSearch()V
    .registers 2

    .line 101
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->isBluetoothEnable()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_10

    .line 104
    :cond_b
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    invoke-virtual {v0}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->stopSearching()V

    :cond_10
    :goto_10
    return-void
.end method

.method public sync(Ljava/lang/Runnable;)V
    .registers 6

    .line 115
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_11

    .line 116
    monitor-enter v0

    .line 117
    :try_start_5
    iget-object v1, p0, Lcom/chipsea/code/engine/CsBtEngine;->mHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x96

    invoke-virtual {v1, p1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 118
    monitor-exit v0

    goto :goto_11

    :catchall_e
    move-exception p1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_5 .. :try_end_10} :catchall_e

    throw p1

    :cond_11
    :goto_11
    return-void
.end method

.method public syncSelectedUserId(I)V
    .registers 3

    .line 416
    invoke-static {p1}, Lcom/chipsea/btlib/protocal/syncChipseaInstruction;->syncSelectedUserId(I)[B

    move-result-object p1

    const/4 v0, 0x0

    .line 417
    iput-boolean v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mRecWeightData:Z

    .line 418
    new-instance v0, Lcom/chipsea/code/engine/CsBtEngine$4;

    invoke-direct {v0, p0, p1}, Lcom/chipsea/code/engine/CsBtEngine$4;-><init>(Lcom/chipsea/code/engine/CsBtEngine;[B)V

    invoke-static {v0}, Lcom/chipsea/btlib/util/ThreadUtil;->executeThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public syncWriteHistory()V
    .registers 3

    .line 387
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/business/ScaleParser;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/business/ScaleParser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/ScaleInfo;->getVersion()I

    move-result v0

    const/16 v1, 0x11

    if-eq v0, v1, :cond_13

    return-void

    .line 392
    :cond_13
    new-instance v0, Lcom/chipsea/code/engine/CsBtEngine$3;

    invoke-direct {v0, p0}, Lcom/chipsea/code/engine/CsBtEngine$3;-><init>(Lcom/chipsea/code/engine/CsBtEngine;)V

    invoke-static {v0}, Lcom/chipsea/btlib/util/ThreadUtil;->executeThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public unregisterReceiver(Landroid/content/Context;)V
    .registers 3

    .line 137
    sget-object v0, Lcom/chipsea/code/engine/CsBtEngine;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    if-nez v0, :cond_5

    return-void

    .line 140
    :cond_5
    invoke-virtual {v0, p1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->unregisterReceiver(Landroid/content/Context;)V

    return-void
.end method

.method public writeSelecedRole(I)V
    .registers 3

    const/4 v0, 0x0

    .line 245
    iput-boolean v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->mRecWeightData:Z

    .line 246
    new-instance v0, Lcom/chipsea/code/engine/CsBtEngine$1;

    invoke-direct {v0, p0, p1}, Lcom/chipsea/code/engine/CsBtEngine$1;-><init>(Lcom/chipsea/code/engine/CsBtEngine;I)V

    invoke-static {v0}, Lcom/chipsea/btlib/util/ThreadUtil;->executeThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public writeSelecedRole12()V
    .registers 3

    .line 496
    iget-object v0, p0, Lcom/chipsea/code/engine/CsBtEngine;->protocalType:Ljava/lang/String;

    if-eqz v0, :cond_15

    invoke-virtual {p0}, Lcom/chipsea/code/engine/CsBtEngine;->getCurBluetoothState()I

    move-result v0

    const/4 v1, 0x5

    if-eq v0, v1, :cond_c

    goto :goto_15

    .line 497
    :cond_c
    invoke-virtual {p0}, Lcom/chipsea/code/engine/CsBtEngine;->isOKOKV12()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 498
    invoke-direct {p0}, Lcom/chipsea/code/engine/CsBtEngine;->writeRoleInfo()V

    :cond_15
    :goto_15
    return-void
.end method
