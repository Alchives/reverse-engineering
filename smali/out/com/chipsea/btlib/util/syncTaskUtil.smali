.class public Lcom/chipsea/btlib/util/syncTaskUtil;
.super Ljava/lang/Object;
.source "syncTaskUtil.java"


# instance fields
.field private mHandler:Landroid/os/Handler;

.field private final mLock:Ljava/lang/Object;

.field private mOperationFailed:Z

.field private mOperationInProgress:Z

.field private mResult:Ljava/lang/Object;

.field private operationTimeout:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->mLock:Ljava/lang/Object;

    .line 14
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->mHandler:Landroid/os/Handler;

    .line 50
    new-instance v0, Lcom/chipsea/btlib/util/syncTaskUtil$1;

    invoke-direct {v0, p0}, Lcom/chipsea/btlib/util/syncTaskUtil$1;-><init>(Lcom/chipsea/btlib/util/syncTaskUtil;)V

    iput-object v0, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->operationTimeout:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btlib/util/syncTaskUtil;)V
    .registers 1

    .line 10
    invoke-direct {p0}, Lcom/chipsea/btlib/util/syncTaskUtil;->operationFailed()V

    return-void
.end method

.method private operationFailed()V
    .registers 3

    .line 23
    iget-object v0, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 25
    :try_start_3
    iget-boolean v1, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->mOperationInProgress:Z

    if-eqz v1, :cond_12

    const/4 v1, 0x0

    .line 27
    iput-boolean v1, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->mOperationInProgress:Z

    const/4 v1, 0x1

    .line 28
    iput-boolean v1, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->mOperationFailed:Z

    .line 29
    iget-object v1, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->mLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 31
    :cond_12
    monitor-exit v0

    return-void

    :catchall_14
    move-exception v1

    .line 32
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw v1
.end method


# virtual methods
.method public getResult()Ljava/lang/Object;
    .registers 2

    .line 18
    iget-object v0, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->mResult:Ljava/lang/Object;

    return-object v0
.end method

.method public operationCompleted(Ljava/lang/Object;)V
    .registers 3

    .line 36
    iput-object p1, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->mResult:Ljava/lang/Object;

    .line 37
    iget-object p1, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->operationTimeout:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 38
    iget-object p1, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 40
    :try_start_c
    iget-boolean v0, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->mOperationInProgress:Z

    if-eqz v0, :cond_1a

    const/4 v0, 0x0

    .line 42
    iput-boolean v0, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->mOperationInProgress:Z

    .line 43
    iput-boolean v0, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->mOperationFailed:Z

    .line 44
    iget-object v0, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->mLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 46
    :cond_1a
    monitor-exit p1

    return-void

    :catchall_1c
    move-exception v0

    .line 47
    monitor-exit p1
    :try_end_1e
    .catchall {:try_start_c .. :try_end_1e} :catchall_1c

    throw v0
.end method

.method public startOperation(I)Z
    .registers 7

    .line 58
    iget-object v0, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    .line 60
    :try_start_4
    iput-boolean v1, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->mOperationInProgress:Z

    const/4 v2, 0x0

    .line 61
    iput-boolean v2, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->mOperationFailed:Z

    .line 62
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_2d

    .line 64
    iget-object v0, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->operationTimeout:Ljava/lang/Runnable;

    mul-int/lit16 p1, p1, 0x3e8

    int-to-long v3, p1

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 66
    iget-object p1, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 68
    :try_start_17
    iget-boolean v0, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->mOperationInProgress:Z
    :try_end_19
    .catchall {:try_start_17 .. :try_end_19} :catchall_2a

    if-eqz v0, :cond_25

    .line 70
    :try_start_1b
    iget-object v0, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->mLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_20
    .catch Ljava/lang/InterruptedException; {:try_start_1b .. :try_end_20} :catch_21
    .catchall {:try_start_1b .. :try_end_20} :catchall_2a

    goto :goto_25

    :catch_21
    move-exception v0

    .line 72
    :try_start_22
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 74
    :cond_25
    :goto_25
    monitor-exit p1
    :try_end_26
    .catchall {:try_start_22 .. :try_end_26} :catchall_2a

    .line 76
    iget-boolean p1, p0, Lcom/chipsea/btlib/util/syncTaskUtil;->mOperationFailed:Z

    xor-int/2addr p1, v1

    return p1

    :catchall_2a
    move-exception v0

    .line 74
    :try_start_2b
    monitor-exit p1
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    throw v0

    :catchall_2d
    move-exception p1

    .line 62
    :try_start_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_2d

    throw p1
.end method
