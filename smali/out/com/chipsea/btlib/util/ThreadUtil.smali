.class public Lcom/chipsea/btlib/util/ThreadUtil;
.super Ljava/lang/Object;
.source "ThreadUtil.java"


# static fields
.field private static final DEFAULT_THREAD_POOL_SIZE:I = 0xa

.field public static executor:Ljava/util/concurrent/ThreadPoolExecutor;

.field private static instance:Lcom/chipsea/btlib/util/ThreadUtil;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0xa

    .line 21
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sput-object v0, Lcom/chipsea/btlib/util/ThreadUtil;->executor:Ljava/util/concurrent/ThreadPoolExecutor;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized executeThread(Ljava/lang/Runnable;)V
    .registers 3

    const-class v0, Lcom/chipsea/btlib/util/ThreadUtil;

    monitor-enter v0

    .line 30
    :try_start_3
    sget-object v1, Lcom/chipsea/btlib/util/ThreadUtil;->executor:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_a

    .line 31
    monitor-exit v0

    return-void

    :catchall_a
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/chipsea/btlib/util/ThreadUtil;
    .registers 2

    .line 40
    new-instance v0, Lcom/chipsea/btlib/util/ThreadUtil;

    invoke-direct {v0, p0}, Lcom/chipsea/btlib/util/ThreadUtil;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/chipsea/btlib/util/ThreadUtil;->instance:Lcom/chipsea/btlib/util/ThreadUtil;

    return-object v0
.end method

.method public static submitThread(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Runnable;",
            ")",
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation

    .line 34
    sget-object v0, Lcom/chipsea/btlib/util/ThreadUtil;->executor:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ThreadPoolExecutor;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object p0

    return-object p0
.end method
