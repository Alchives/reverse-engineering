.class public Lcom/chipsea/btlib/util/CharacteristicUtil;
.super Ljava/lang/Object;
.source "CharacteristicUtil.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CsBtUtil_v11"


# instance fields
.field private doing:Z

.field private mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

.field private mTaskQueue:Lcom/chipsea/btlib/model/LinkedListQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/chipsea/btlib/model/LinkedListQueue<",
            "Lcom/chipsea/btlib/model/TaskData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/chipsea/btlib/util/CsBtUtil_v11;)V
    .registers 3

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    new-instance v0, Lcom/chipsea/btlib/model/LinkedListQueue;

    invoke-direct {v0}, Lcom/chipsea/btlib/model/LinkedListQueue;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btlib/util/CharacteristicUtil;->mTaskQueue:Lcom/chipsea/btlib/model/LinkedListQueue;

    const/4 v0, 0x0

    .line 13
    iput-boolean v0, p0, Lcom/chipsea/btlib/util/CharacteristicUtil;->doing:Z

    .line 17
    iput-object p1, p0, Lcom/chipsea/btlib/util/CharacteristicUtil;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btlib/util/CharacteristicUtil;)V
    .registers 1

    .line 10
    invoke-direct {p0}, Lcom/chipsea/btlib/util/CharacteristicUtil;->doNext()V

    return-void
.end method

.method private doNext()V
    .registers 5

    .line 82
    iget-object v0, p0, Lcom/chipsea/btlib/util/CharacteristicUtil;->mTaskQueue:Lcom/chipsea/btlib/model/LinkedListQueue;

    invoke-virtual {v0}, Lcom/chipsea/btlib/model/LinkedListQueue;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    .line 83
    iput-boolean v1, p0, Lcom/chipsea/btlib/util/CharacteristicUtil;->doing:Z

    return-void

    :cond_c
    const-wide/16 v2, 0x32

    .line 87
    :try_start_e
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_11
    .catch Ljava/lang/InterruptedException; {:try_start_e .. :try_end_11} :catch_12

    goto :goto_16

    :catch_12
    move-exception v0

    .line 89
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 91
    :goto_16
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chipsea/btlib/util/CharacteristicUtil;->doTask(Ljava/lang/Boolean;)V

    return-void
.end method

.method private doTask(Ljava/lang/Boolean;)V
    .registers 4

    .line 41
    iget-object v0, p0, Lcom/chipsea/btlib/util/CharacteristicUtil;->mTaskQueue:Lcom/chipsea/btlib/model/LinkedListQueue;

    invoke-virtual {v0}, Lcom/chipsea/btlib/model/LinkedListQueue;->size()I

    move-result v0

    if-nez v0, :cond_c

    const/4 p1, 0x0

    .line 42
    iput-boolean p1, p0, Lcom/chipsea/btlib/util/CharacteristicUtil;->doing:Z

    return-void

    .line 45
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "queue size:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btlib/util/CharacteristicUtil;->mTaskQueue:Lcom/chipsea/btlib/model/LinkedListQueue;

    invoke-virtual {v1}, Lcom/chipsea/btlib/model/LinkedListQueue;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CsBtUtil_v11"

    invoke-static {v1, v0}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    iget-boolean v0, p0, Lcom/chipsea/btlib/util/CharacteristicUtil;->doing:Z

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    and-int/2addr p1, v0

    if-eqz p1, :cond_34

    return-void

    :cond_34
    const/4 p1, 0x1

    .line 49
    iput-boolean p1, p0, Lcom/chipsea/btlib/util/CharacteristicUtil;->doing:Z

    .line 50
    iget-object p1, p0, Lcom/chipsea/btlib/util/CharacteristicUtil;->mTaskQueue:Lcom/chipsea/btlib/model/LinkedListQueue;

    invoke-virtual {p1}, Lcom/chipsea/btlib/model/LinkedListQueue;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/btlib/model/TaskData;

    .line 51
    iget-object v0, p1, Lcom/chipsea/btlib/model/TaskData;->TaskType:Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

    sget-object v1, Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;->Read:Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

    if-ne v0, v1, :cond_46

    goto :goto_69

    .line 53
    :cond_46
    iget-object v0, p1, Lcom/chipsea/btlib/model/TaskData;->TaskType:Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

    sget-object v1, Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;->Write:Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

    if-ne v0, v1, :cond_57

    .line 54
    iget-object v0, p0, Lcom/chipsea/btlib/util/CharacteristicUtil;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    new-instance v1, Lcom/chipsea/btlib/util/CharacteristicUtil$1;

    invoke-direct {v1, p0}, Lcom/chipsea/btlib/util/CharacteristicUtil$1;-><init>(Lcom/chipsea/btlib/util/CharacteristicUtil;)V

    invoke-virtual {v0, p1, v1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->writeCharacteristic(Lcom/chipsea/btlib/model/TaskData;Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;)V

    goto :goto_69

    .line 65
    :cond_57
    iget-object v0, p1, Lcom/chipsea/btlib/model/TaskData;->TaskType:Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

    sget-object v1, Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;->EnableNodification:Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

    if-ne v0, v1, :cond_69

    .line 66
    iget-object v0, p0, Lcom/chipsea/btlib/util/CharacteristicUtil;->mCsBtUtil:Lcom/chipsea/btlib/util/CsBtUtil_v11;

    iget-object p1, p1, Lcom/chipsea/btlib/model/TaskData;->Key:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    new-instance v1, Lcom/chipsea/btlib/util/CharacteristicUtil$2;

    invoke-direct {v1, p0}, Lcom/chipsea/btlib/util/CharacteristicUtil$2;-><init>(Lcom/chipsea/btlib/util/CharacteristicUtil;)V

    invoke-virtual {v0, p1, v1}, Lcom/chipsea/btlib/util/CsBtUtil_v11;->writeDescriptor(Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;)V

    :cond_69
    :goto_69
    return-void
.end method


# virtual methods
.method public addTask(Lcom/chipsea/btlib/model/TaskData;)V
    .registers 3

    .line 32
    iget-object v0, p0, Lcom/chipsea/btlib/util/CharacteristicUtil;->mTaskQueue:Lcom/chipsea/btlib/model/LinkedListQueue;

    invoke-virtual {v0, p1}, Lcom/chipsea/btlib/model/LinkedListQueue;->put(Ljava/lang/Object;)V

    return-void
.end method

.method public clearTask()V
    .registers 2

    const/4 v0, 0x0

    .line 22
    iput-boolean v0, p0, Lcom/chipsea/btlib/util/CharacteristicUtil;->doing:Z

    .line 23
    iget-object v0, p0, Lcom/chipsea/btlib/util/CharacteristicUtil;->mTaskQueue:Lcom/chipsea/btlib/model/LinkedListQueue;

    invoke-virtual {v0}, Lcom/chipsea/btlib/model/LinkedListQueue;->clear()V

    return-void
.end method

.method public doTask()V
    .registers 2

    const/4 v0, 0x1

    .line 36
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chipsea/btlib/util/CharacteristicUtil;->doTask(Ljava/lang/Boolean;)V

    return-void
.end method

.method public size()I
    .registers 2

    .line 27
    iget-object v0, p0, Lcom/chipsea/btlib/util/CharacteristicUtil;->mTaskQueue:Lcom/chipsea/btlib/model/LinkedListQueue;

    invoke-virtual {v0}, Lcom/chipsea/btlib/model/LinkedListQueue;->size()I

    move-result v0

    return v0
.end method
