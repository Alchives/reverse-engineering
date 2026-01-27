.class public Lcom/chipsea/btlib/model/LinkedListQueue;
.super Ljava/lang/Object;
.source "LinkedListQueue.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private list:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "TE;>;"
        }
    .end annotation
.end field

.field private size:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btlib/model/LinkedListQueue;->list:Ljava/util/LinkedList;

    const/4 v0, 0x0

    .line 11
    iput v0, p0, Lcom/chipsea/btlib/model/LinkedListQueue;->size:I

    return-void
.end method


# virtual methods
.method public declared-synchronized clear()V
    .registers 2

    monitor-enter p0

    .line 34
    :try_start_1
    iget-object v0, p0, Lcom/chipsea/btlib/model/LinkedListQueue;->list:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    const/4 v0, 0x0

    .line 35
    iput v0, p0, Lcom/chipsea/btlib/model/LinkedListQueue;->size:I
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_b

    .line 36
    monitor-exit p0

    return-void

    :catchall_b
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized empty()Z
    .registers 3

    monitor-enter p0

    const/4 v0, 0x0

    .line 24
    :try_start_2
    iget v1, p0, Lcom/chipsea/btlib/model/LinkedListQueue;->size:I
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_9

    if-nez v1, :cond_7

    const/4 v0, 0x1

    .line 27
    :cond_7
    monitor-exit p0

    return v0

    :catchall_9
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized get()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    monitor-enter p0

    .line 19
    :try_start_1
    iget v0, p0, Lcom/chipsea/btlib/model/LinkedListQueue;->size:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/chipsea/btlib/model/LinkedListQueue;->size:I

    .line 20
    iget-object v0, p0, Lcom/chipsea/btlib/model/LinkedListQueue;->list:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object v0
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_f

    monitor-exit p0

    return-object v0

    :catchall_f
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized get(I)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    monitor-enter p0

    .line 39
    :try_start_1
    iget-object v0, p0, Lcom/chipsea/btlib/model/LinkedListQueue;->list:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p1
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return-object p1

    :catchall_9
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized put(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    monitor-enter p0

    .line 14
    :try_start_1
    iget v0, p0, Lcom/chipsea/btlib/model/LinkedListQueue;->size:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/chipsea/btlib/model/LinkedListQueue;->size:I

    .line 15
    iget-object v0, p0, Lcom/chipsea/btlib/model/LinkedListQueue;->list:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_e

    .line 16
    monitor-exit p0

    return-void

    :catchall_e
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized size()I
    .registers 2

    monitor-enter p0

    .line 31
    :try_start_1
    iget v0, p0, Lcom/chipsea/btlib/model/LinkedListQueue;->size:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method
