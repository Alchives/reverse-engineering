.class public Lcom/chipsea/btcontrol/helper/BLEController;
.super Ljava/lang/Object;
.source "BLEController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "BLEController"

.field private static mBleController:Lcom/chipsea/btcontrol/helper/BLEController;


# instance fields
.field private businessListerner:Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;

.field private context:Landroid/content/Context;

.field private currentImge:I

.field private isBound:Z

.field private isFatFirst:Z

.field private isWeightStartLock:Z

.field private l:Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;

.field private mCsBtEngine:Lcom/chipsea/code/engine/CsBtEngine;

.field private mLastBroadcastFrame:Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;

.field private mLastWeightingDate:Ljava/util/Date;

.field private mPrevMatchUserId:J

.field private mScaleInfo:Lcom/chipsea/mode/ScaleInfo;

.field private mScalePresser:Lcom/chipsea/code/business/ScaleParser;

.field private msg:Ljava/lang/String;

.field private roleDataHistory:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 6

    .line 154
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->currentImge:I

    const-string v1, ""

    .line 34
    iput-object v1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->msg:Ljava/lang/String;

    .line 38
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->isBound:Z

    const-wide/16 v2, 0x0

    .line 41
    iput-wide v2, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mPrevMatchUserId:J

    .line 42
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mLastWeightingDate:Ljava/util/Date;

    .line 43
    new-instance v0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;

    invoke-direct {v0, v1}, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mLastBroadcastFrame:Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;

    .line 45
    new-instance v0, Lcom/chipsea/btcontrol/helper/BLEController$1;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/helper/BLEController$1;-><init>(Lcom/chipsea/btcontrol/helper/BLEController;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->businessListerner:Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;

    .line 292
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->roleDataHistory:Ljava/util/ArrayList;

    const/4 v0, 0x1

    .line 303
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->isFatFirst:Z

    .line 304
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->isWeightStartLock:Z

    .line 155
    invoke-static {p1}, Lcom/chipsea/code/engine/CsBtEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/CsBtEngine;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mCsBtEngine:Lcom/chipsea/code/engine/CsBtEngine;

    .line 156
    iget-object v1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->businessListerner:Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;

    invoke-virtual {v0, v1}, Lcom/chipsea/code/engine/CsBtEngine;->setOnCsBtBusinessListerner(Lcom/chipsea/code/engine/CsBtEngine$OnCsBtBusinessListerner;)V

    .line 157
    invoke-static {p1}, Lcom/chipsea/code/business/ScaleParser;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/business/ScaleParser;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mScalePresser:Lcom/chipsea/code/business/ScaleParser;

    .line 158
    iput-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btcontrol/helper/BLEController;)Z
    .registers 1

    .line 30
    iget-boolean p0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->isBound:Z

    return p0
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/helper/BLEController;Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;)V
    .registers 2

    .line 30
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/helper/BLEController;->onBLEbound(Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/chipsea/btcontrol/helper/BLEController;I)V
    .registers 2

    .line 30
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/helper/BLEController;->setState(I)V

    return-void
.end method

.method static synthetic access$200(Lcom/chipsea/btcontrol/helper/BLEController;Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;)V
    .registers 2

    .line 30
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/helper/BLEController;->onBLEData(Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;)V

    return-void
.end method

.method static synthetic access$300(Lcom/chipsea/btcontrol/helper/BLEController;)Landroid/content/Context;
    .registers 1

    .line 30
    iget-object p0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$400(Lcom/chipsea/btcontrol/helper/BLEController;)Lcom/chipsea/code/business/ScaleParser;
    .registers 1

    .line 30
    iget-object p0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mScalePresser:Lcom/chipsea/code/business/ScaleParser;

    return-object p0
.end method

.method static synthetic access$500(Lcom/chipsea/btcontrol/helper/BLEController;)Ljava/util/Date;
    .registers 1

    .line 30
    iget-object p0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mLastWeightingDate:Ljava/util/Date;

    return-object p0
.end method

.method static synthetic access$502(Lcom/chipsea/btcontrol/helper/BLEController;Ljava/util/Date;)Ljava/util/Date;
    .registers 2

    .line 30
    iput-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mLastWeightingDate:Ljava/util/Date;

    return-object p1
.end method

.method static synthetic access$600(Lcom/chipsea/btcontrol/helper/BLEController;)Z
    .registers 1

    .line 30
    iget-boolean p0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->isFatFirst:Z

    return p0
.end method

.method static synthetic access$602(Lcom/chipsea/btcontrol/helper/BLEController;Z)Z
    .registers 2

    .line 30
    iput-boolean p1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->isFatFirst:Z

    return p1
.end method

.method static synthetic access$700(Lcom/chipsea/btcontrol/helper/BLEController;)J
    .registers 3

    .line 30
    iget-wide v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mPrevMatchUserId:J

    return-wide v0
.end method

.method static synthetic access$702(Lcom/chipsea/btcontrol/helper/BLEController;J)J
    .registers 3

    .line 30
    iput-wide p1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mPrevMatchUserId:J

    return-wide p1
.end method

.method static synthetic access$800(Lcom/chipsea/btcontrol/helper/BLEController;)Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;
    .registers 1

    .line 30
    iget-object p0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->l:Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;

    return-object p0
.end method

.method static synthetic access$900(Lcom/chipsea/btcontrol/helper/BLEController;)Lcom/chipsea/code/engine/CsBtEngine;
    .registers 1

    .line 30
    iget-object p0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mCsBtEngine:Lcom/chipsea/code/engine/CsBtEngine;

    return-object p0
.end method

.method public static create(Landroid/content/Context;)Lcom/chipsea/btcontrol/helper/BLEController;
    .registers 3

    .line 162
    sget-object v0, Lcom/chipsea/btcontrol/helper/BLEController;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    if-nez v0, :cond_1b

    .line 163
    const-class v0, Lcom/chipsea/btcontrol/helper/BLEController;

    monitor-enter v0

    .line 164
    :try_start_7
    sget-object v1, Lcom/chipsea/btcontrol/helper/BLEController;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    if-nez v1, :cond_16

    .line 165
    new-instance v1, Lcom/chipsea/btcontrol/helper/BLEController;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/helper/BLEController;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/chipsea/btcontrol/helper/BLEController;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    .line 167
    :cond_16
    monitor-exit v0

    goto :goto_1b

    :catchall_18
    move-exception p0

    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_18

    throw p0

    .line 169
    :cond_1b
    :goto_1b
    sget-object p0, Lcom/chipsea/btcontrol/helper/BLEController;->mBleController:Lcom/chipsea/btcontrol/helper/BLEController;

    return-object p0
.end method

.method private onBLEData(Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;)V
    .registers 8

    .line 355
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mScalePresser:Lcom/chipsea/code/business/ScaleParser;

    invoke-virtual {v0}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 358
    :cond_9
    invoke-virtual {v0}, Lcom/chipsea/mode/ScaleInfo;->getMac()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_10

    return-void

    .line 359
    :cond_10
    iget-object v1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->context:Landroid/content/Context;

    invoke-static {v1}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v1

    iget-wide v2, p1, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->weight:D

    double-to-float v2, v2

    iget-object v3, p1, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleWeight:Ljava/lang/String;

    iget-byte v4, p1, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleProperty:B

    iget v5, p1, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->r1:F

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/chipsea/code/engine/DataEngine;->csWeightRoleDataInfo(FLjava/lang/String;BF)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v1

    .line 361
    invoke-virtual {v0}, Lcom/chipsea/mode/ScaleInfo;->getMac()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p1, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->mac:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6f

    .line 363
    iget-byte v0, p1, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->cmdId:B

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v0, v4, :cond_60

    .line 364
    iget-byte v0, p1, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->deviceType:B

    if-ne v0, v2, :cond_52

    .line 366
    iget-boolean v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->isWeightStartLock:Z

    if-nez v0, :cond_46

    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mLastBroadcastFrame:Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;

    iget v0, v0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->measureSeqNo:I

    iget v2, p1, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->measureSeqNo:I

    if-eq v0, v2, :cond_6f

    .line 367
    :cond_46
    iput-boolean v3, p0, Lcom/chipsea/btcontrol/helper/BLEController;->isWeightStartLock:Z

    .line 368
    iput-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mLastBroadcastFrame:Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;

    .line 369
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->l:Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;

    if-eqz p1, :cond_6f

    .line 370
    invoke-interface {p1, v4, v1}, Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;->onDataChange(ZLcom/chipsea/mode/RoleDataInfo;)V

    goto :goto_6f

    .line 374
    :cond_52
    iget-boolean p1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->isWeightStartLock:Z

    if-eqz p1, :cond_6f

    .line 375
    iput-boolean v3, p0, Lcom/chipsea/btcontrol/helper/BLEController;->isWeightStartLock:Z

    .line 376
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->l:Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;

    if-eqz p1, :cond_6f

    .line 377
    invoke-interface {p1, v4, v1}, Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;->onDataChange(ZLcom/chipsea/mode/RoleDataInfo;)V

    goto :goto_6f

    .line 382
    :cond_60
    iput-boolean v4, p0, Lcom/chipsea/btcontrol/helper/BLEController;->isWeightStartLock:Z

    .line 383
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->l:Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;

    if-eqz v0, :cond_6f

    iget-byte p1, p1, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->deviceType:B

    if-eq p1, v2, :cond_6f

    .line 384
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->l:Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;

    invoke-interface {p1, v3, v1}, Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;->onDataChange(ZLcom/chipsea/mode/RoleDataInfo;)V

    :cond_6f
    :goto_6f
    return-void
.end method

.method private onBLEbound(Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;)V
    .registers 8

    .line 324
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mScaleInfo:Lcom/chipsea/mode/ScaleInfo;

    const/4 v1, 0x1

    if-eqz v0, :cond_1c

    .line 325
    invoke-virtual {v0}, Lcom/chipsea/mode/ScaleInfo;->getMac()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mScaleInfo:Lcom/chipsea/mode/ScaleInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/ScaleInfo;->getMac()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p1, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->mac:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_64

    :cond_1a
    const/4 v1, 0x0

    goto :goto_64

    :cond_1c
    if-nez v0, :cond_25

    .line 329
    new-instance v0, Lcom/chipsea/mode/ScaleInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/ScaleInfo;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mScaleInfo:Lcom/chipsea/mode/ScaleInfo;

    .line 330
    :cond_25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "---new ScaleInfo:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Cs"

    invoke-static {v2, v0}, Lcom/chipsea/code/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mScaleInfo:Lcom/chipsea/mode/ScaleInfo;

    iget-object v2, p1, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->mac:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/chipsea/mode/ScaleInfo;->setMac(Ljava/lang/String;)V

    .line 332
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mScaleInfo:Lcom/chipsea/mode/ScaleInfo;

    iget-byte v2, p1, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->version:B

    invoke-virtual {v0, v2}, Lcom/chipsea/mode/ScaleInfo;->setVersion(I)V

    .line 333
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mScaleInfo:Lcom/chipsea/mode/ScaleInfo;

    iget-byte v2, p1, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->deviceType:B

    invoke-virtual {v0, v2}, Lcom/chipsea/mode/ScaleInfo;->setType_id(I)V

    .line 334
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mScaleInfo:Lcom/chipsea/mode/ScaleInfo;

    iget v2, p1, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->productId:I

    invoke-virtual {v0, v2}, Lcom/chipsea/mode/ScaleInfo;->setProduct_id(I)V

    .line 335
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mScaleInfo:Lcom/chipsea/mode/ScaleInfo;

    iget-object v2, p1, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->procotalType:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/chipsea/mode/ScaleInfo;->setProcotalType(Ljava/lang/String;)V

    :goto_64
    if-eqz v1, :cond_8f

    .line 341
    sget v0, Lcom/leaone/btcontrol/main/R$string;->tutorialBoundTip1:I

    .line 342
    iget-wide v1, p1, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->weight:D

    const-wide/16 v3, 0x0

    cmpl-double v5, v1, v3

    if-lez v5, :cond_84

    .line 343
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v0

    iget-wide v1, p1, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->weight:D

    double-to-float v1, v1

    iget-object v2, p1, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleWeight:Ljava/lang/String;

    iget-byte p1, p1, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->scaleProperty:B

    invoke-virtual {v0, v1, v2, p1}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object p1

    .line 346
    sget v0, Lcom/leaone/btcontrol/main/R$string;->tutorialBoundTip:I

    goto :goto_86

    :cond_84
    const-string p1, ""

    .line 348
    :goto_86
    iget-object v1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->l:Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;

    if-eqz v1, :cond_8f

    .line 349
    iget-object v2, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mScaleInfo:Lcom/chipsea/mode/ScaleInfo;

    invoke-interface {v1, v2, p1, v0}, Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;->onBound(Lcom/chipsea/mode/ScaleInfo;Ljava/lang/String;I)V

    :cond_8f
    return-void
.end method

.method private setState(I)V
    .registers 5

    .line 488
    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->ble_connecting_1:I

    iput v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->currentImge:I

    const-string v0, ""

    const/4 v1, -0x1

    packed-switch p1, :pswitch_data_b2

    :pswitch_a
    goto/16 :goto_aa

    .line 491
    :pswitch_c
    iput-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->msg:Ljava/lang/String;

    .line 492
    iput v1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->currentImge:I

    goto/16 :goto_aa

    .line 534
    :pswitch_12
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->context:Landroid/content/Context;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportStateWaitScale:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->msg:Ljava/lang/String;

    .line 535
    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->ble_connected:I

    iput v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->currentImge:I

    goto/16 :goto_aa

    .line 530
    :pswitch_22
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->context:Landroid/content/Context;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportStateCalculatting:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->msg:Ljava/lang/String;

    .line 531
    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->ble_connected:I

    iput v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->currentImge:I

    goto/16 :goto_aa

    .line 517
    :pswitch_32
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->context:Landroid/content/Context;

    sget v2, Lcom/leaone/btcontrol/main/R$string;->reportStateWatting:I

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->msg:Ljava/lang/String;

    .line 518
    iput v1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->currentImge:I

    goto :goto_aa

    .line 526
    :pswitch_3f
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->context:Landroid/content/Context;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportStateConnected:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->msg:Ljava/lang/String;

    .line 527
    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->ble_connected:I

    iput v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->currentImge:I

    goto :goto_aa

    .line 521
    :pswitch_4e
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->context:Landroid/content/Context;

    sget v2, Lcom/leaone/btcontrol/main/R$string;->reportStateConnecting:I

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->msg:Ljava/lang/String;

    .line 522
    iput v1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->currentImge:I

    goto :goto_aa

    :pswitch_5b
    const/4 v0, 0x1

    .line 512
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->isFatFirst:Z

    .line 513
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->context:Landroid/content/Context;

    sget v2, Lcom/leaone/btcontrol/main/R$string;->reportStateWatting:I

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->msg:Ljava/lang/String;

    .line 514
    iput v1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->currentImge:I

    goto :goto_aa

    .line 499
    :pswitch_6b
    iget-object v2, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mScalePresser:Lcom/chipsea/code/business/ScaleParser;

    invoke-virtual {v2}, Lcom/chipsea/code/business/ScaleParser;->isFatScale()Z

    move-result v2

    if-eqz v2, :cond_80

    .line 500
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->context:Landroid/content/Context;

    sget v2, Lcom/leaone/btcontrol/main/R$string;->reportStateWatting:I

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->msg:Ljava/lang/String;

    .line 501
    iput v1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->currentImge:I

    goto :goto_aa

    .line 502
    :cond_80
    iget-object v2, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mScalePresser:Lcom/chipsea/code/business/ScaleParser;

    invoke-virtual {v2}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/mode/ScaleInfo;->getType_id()I

    move-result v2

    if-nez v2, :cond_91

    .line 503
    iput-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->msg:Ljava/lang/String;

    .line 504
    iput v1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->currentImge:I

    goto :goto_aa

    .line 506
    :cond_91
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->context:Landroid/content/Context;

    sget v2, Lcom/leaone/btcontrol/main/R$string;->reportBoundTip:I

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->msg:Ljava/lang/String;

    .line 507
    iput v1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->currentImge:I

    goto :goto_aa

    .line 495
    :pswitch_9e
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->context:Landroid/content/Context;

    sget v2, Lcom/leaone/btcontrol/main/R$string;->reportStateClose:I

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->msg:Ljava/lang/String;

    .line 496
    iput v1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->currentImge:I

    .line 540
    :goto_aa
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->msg:Ljava/lang/String;

    iget v1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->currentImge:I

    invoke-direct {p0, p1, v0, v1}, Lcom/chipsea/btcontrol/helper/BLEController;->setState(ILjava/lang/String;I)V

    return-void

    :pswitch_data_b2
    .packed-switch 0x0
        :pswitch_9e
        :pswitch_6b
        :pswitch_5b
        :pswitch_a
        :pswitch_4e
        :pswitch_3f
        :pswitch_32
        :pswitch_22
        :pswitch_12
        :pswitch_a
        :pswitch_c
    .end packed-switch
.end method

.method private setState(ILjava/lang/String;I)V
    .registers 5

    .line 544
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->l:Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;

    if-eqz v0, :cond_7

    .line 545
    invoke-interface {v0, p1, p2, p3}, Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;->onStateChange(ILjava/lang/String;I)V

    :cond_7
    return-void
.end method


# virtual methods
.method public awayScale()V
    .registers 3

    .line 312
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mLastBroadcastFrame:Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;

    if-nez v0, :cond_5

    return-void

    .line 313
    :cond_5
    iget v0, v0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;->productId:I

    const v1, 0x41af2f80

    if-ne v0, v1, :cond_15

    .line 315
    new-instance v0, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;

    const-string v1, ""

    invoke-direct {v0, v1}, Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mLastBroadcastFrame:Lcom/chipsea/btlib/protocal/chipseaBroadcastFrame;

    :cond_15
    return-void
.end method

.method public connectBluetooth()V
    .registers 5

    .line 246
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mScalePresser:Lcom/chipsea/code/business/ScaleParser;

    invoke-virtual {v0}, Lcom/chipsea/code/business/ScaleParser;->isBluetoothBounded()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 247
    :cond_9
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mScalePresser:Lcom/chipsea/code/business/ScaleParser;

    invoke-virtual {v0}, Lcom/chipsea/code/business/ScaleParser;->isFatScale()Z

    move-result v0

    if-eqz v0, :cond_42

    .line 248
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mCsBtEngine:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/CsBtEngine;->stopSearch()V

    .line 249
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mCsBtEngine:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/CsBtEngine;->isConnected()Z

    move-result v0

    if-nez v0, :cond_45

    .line 250
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mCsBtEngine:Lcom/chipsea/code/engine/CsBtEngine;

    iget-object v1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mScalePresser:Lcom/chipsea/code/business/ScaleParser;

    invoke-virtual {v1}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/ScaleInfo;->getMac()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mScalePresser:Lcom/chipsea/code/business/ScaleParser;

    invoke-virtual {v2}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/mode/ScaleInfo;->getProcotalType()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mScalePresser:Lcom/chipsea/code/business/ScaleParser;

    invoke-virtual {v3}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/chipsea/mode/ScaleInfo;->getProduct_id()I

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/chipsea/code/engine/CsBtEngine;->connectDevice(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_45

    .line 253
    :cond_42
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/helper/BLEController;->startSearch()V

    :cond_45
    :goto_45
    return-void
.end method

.method public disconnectBluetooth()V
    .registers 2

    .line 261
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mCsBtEngine:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/CsBtEngine;->stopSearch()V

    .line 262
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mCsBtEngine:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/CsBtEngine;->stopAutoConnect()V

    return-void
.end method

.method public getBLEStateDescription(I)Ljava/lang/String;
    .registers 3

    packed-switch p1, :pswitch_data_3c

    :pswitch_3
    const-string p1, ""

    goto :goto_3b

    .line 453
    :pswitch_6
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->context:Landroid/content/Context;

    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportStateWaitScale:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_3b

    .line 450
    :pswitch_f
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->context:Landroid/content/Context;

    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportStateCalculatting:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_3b

    .line 441
    :pswitch_18
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->context:Landroid/content/Context;

    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportStateWatting:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_3b

    .line 447
    :pswitch_21
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->context:Landroid/content/Context;

    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportStateConnected:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_3b

    .line 444
    :pswitch_2a
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->context:Landroid/content/Context;

    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportStateConnecting:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_3b

    .line 438
    :pswitch_33
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->context:Landroid/content/Context;

    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportStateWatting:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_3b
    return-object p1

    :pswitch_data_3c
    .packed-switch 0x2
        :pswitch_33
        :pswitch_3
        :pswitch_2a
        :pswitch_21
        :pswitch_18
        :pswitch_f
        :pswitch_6
    .end packed-switch
.end method

.method public getBLEStateImage(I)I
    .registers 3

    const/4 v0, 0x4

    if-eq p1, v0, :cond_18

    const/4 v0, 0x5

    if-eq p1, v0, :cond_15

    const/4 v0, 0x7

    if-eq p1, v0, :cond_12

    const/16 v0, 0x8

    if-eq p1, v0, :cond_f

    const/4 p1, -0x1

    goto :goto_1a

    .line 481
    :cond_f
    sget p1, Lcom/leaone/btcontrol/main/R$mipmap;->ble_connected:I

    goto :goto_1a

    .line 478
    :cond_12
    sget p1, Lcom/leaone/btcontrol/main/R$mipmap;->ble_connected:I

    goto :goto_1a

    .line 475
    :cond_15
    sget p1, Lcom/leaone/btcontrol/main/R$mipmap;->ble_connected:I

    goto :goto_1a

    .line 472
    :cond_18
    sget p1, Lcom/leaone/btcontrol/main/R$mipmap;->ble_connected:I

    :goto_1a
    return p1
.end method

.method public getRoleDataHistory()Ljava/util/ArrayList;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    .line 300
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->roleDataHistory:Ljava/util/ArrayList;

    return-object v0
.end method

.method public initState()V
    .registers 5

    .line 176
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mCsBtEngine:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/CsBtEngine;->getCurBluetoothState()I

    move-result v0

    .line 177
    iget-object v1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mCsBtEngine:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-virtual {v1}, Lcom/chipsea/code/engine/CsBtEngine;->isBluetoothEnable()Z

    move-result v1

    const/4 v2, -0x1

    if-eqz v1, :cond_3f

    .line 178
    iget-object v1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mScalePresser:Lcom/chipsea/code/business/ScaleParser;

    invoke-virtual {v1}, Lcom/chipsea/code/business/ScaleParser;->isBluetoothBounded()Z

    move-result v1

    if-eqz v1, :cond_33

    .line 179
    iget-object v1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mScalePresser:Lcom/chipsea/code/business/ScaleParser;

    invoke-virtual {v1}, Lcom/chipsea/code/business/ScaleParser;->isFatScale()Z

    move-result v1

    if-eqz v1, :cond_2b

    .line 180
    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/helper/BLEController;->getBLEStateDescription(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/helper/BLEController;->getBLEStateImage(I)I

    move-result v2

    invoke-direct {p0, v0, v1, v2}, Lcom/chipsea/btcontrol/helper/BLEController;->setState(ILjava/lang/String;I)V

    goto :goto_4a

    .line 182
    :cond_2b
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->ble_connecting_1:I

    const-string v2, ""

    invoke-direct {p0, v0, v2, v1}, Lcom/chipsea/btcontrol/helper/BLEController;->setState(ILjava/lang/String;I)V

    goto :goto_4a

    .line 185
    :cond_33
    iget-object v1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->context:Landroid/content/Context;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->reportBoundTip:I

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1, v2}, Lcom/chipsea/btcontrol/helper/BLEController;->setState(ILjava/lang/String;I)V

    goto :goto_4a

    .line 188
    :cond_3f
    iget-object v1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->context:Landroid/content/Context;

    sget v3, Lcom/leaone/btcontrol/main/R$string;->reportStateClose:I

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1, v2}, Lcom/chipsea/btcontrol/helper/BLEController;->setState(ILjava/lang/String;I)V

    :goto_4a
    return-void
.end method

.method public isBluetoothEnable()Z
    .registers 2

    .line 222
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mCsBtEngine:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/CsBtEngine;->isBluetoothEnable()Z

    move-result v0

    return v0
.end method

.method public isBound()Z
    .registers 2

    .line 202
    iget-boolean v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->isBound:Z

    return v0
.end method

.method public isLocationEnable(Landroid/content/Context;)Z
    .registers 5

    .line 226
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x1

    const/16 v2, 0x17

    if-lt v0, v2, :cond_4a

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const-string v2, "OPPO"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2f

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const-string v2, "VIVO"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2f

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const-string v2, "HTC"

    .line 227
    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2f

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const-string v2, "GIONEE"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4a

    :cond_2f
    const-string v0, "location"

    .line 228
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/location/LocationManager;

    const-string v0, "network"

    .line 229
    invoke-virtual {p1, v0}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v0

    const-string v2, "gps"

    .line 230
    invoke-virtual {p1, v2}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result p1

    if-nez v0, :cond_4a

    if-eqz p1, :cond_48

    goto :goto_4a

    :cond_48
    const/4 p1, 0x0

    return p1

    :cond_4a
    :goto_4a
    return v1
.end method

.method public isReconectable()Z
    .registers 2

    .line 409
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mCsBtEngine:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/CsBtEngine;->isReconectable()Z

    move-result v0

    return v0
.end method

.method public reBound()V
    .registers 2

    const/4 v0, 0x0

    .line 218
    iput-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mScaleInfo:Lcom/chipsea/mode/ScaleInfo;

    return-void
.end method

.method public reSelecteRole(I)V
    .registers 3

    .line 419
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mCsBtEngine:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/engine/CsBtEngine;->writeSelecedRole(I)V

    return-void
.end method

.method public reSelecteRole12()V
    .registers 2

    .line 426
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mCsBtEngine:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/CsBtEngine;->writeSelecedRole12()V

    return-void
.end method

.method public reSendAllRoleInfoV11()V
    .registers 2

    .line 400
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mCsBtEngine:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/CsBtEngine;->reSendAllRoleInfoV11()V

    return-void
.end method

.method public registerReceiver(Landroid/content/Context;)V
    .registers 3

    .line 285
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mCsBtEngine:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/engine/CsBtEngine;->registerReceiver(Landroid/content/Context;)V

    return-void
.end method

.method public setBound(Z)V
    .registers 2

    .line 211
    iput-boolean p1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->isBound:Z

    return-void
.end method

.method public setOnBLEChangeListener(Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;)V
    .registers 2

    .line 556
    iput-object p1, p0, Lcom/chipsea/btcontrol/helper/BLEController;->l:Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;

    return-void
.end method

.method public setReConnectable(Z)V
    .registers 3

    .line 396
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mCsBtEngine:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/engine/CsBtEngine;->setReConnectable(Z)V

    return-void
.end method

.method public show(Landroid/content/Context;Ljava/lang/Object;)V
    .registers 4

    .line 550
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    return-void
.end method

.method public startSearch()V
    .registers 2

    .line 271
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mCsBtEngine:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/CsBtEngine;->stopSearch()V

    .line 272
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mCsBtEngine:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/CsBtEngine;->startSearch()V

    return-void
.end method

.method public stopSeach()V
    .registers 2

    .line 279
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mCsBtEngine:Lcom/chipsea/code/engine/CsBtEngine;

    if-eqz v0, :cond_7

    .line 280
    invoke-virtual {v0}, Lcom/chipsea/code/engine/CsBtEngine;->stopSearch()V

    :cond_7
    return-void
.end method

.method public unregisterReceiver(Landroid/content/Context;)V
    .registers 3

    .line 289
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BLEController;->mCsBtEngine:Lcom/chipsea/code/engine/CsBtEngine;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/engine/CsBtEngine;->unregisterReceiver(Landroid/content/Context;)V

    return-void
.end method
