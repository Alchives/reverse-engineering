.class public Lcom/chipsea/btlib/model/TaskData;
.super Ljava/lang/Object;
.source "TaskData.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;
    }
.end annotation


# instance fields
.field public Buffer:[B

.field public Key:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

.field public TaskType:Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;


# direct methods
.method public constructor <init>(Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;)V
    .registers 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/chipsea/btlib/model/TaskData;->Key:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    .line 20
    sget-object p1, Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;->Read:Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

    iput-object p1, p0, Lcom/chipsea/btlib/model/TaskData;->TaskType:Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

    return-void
.end method

.method public constructor <init>(Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;Z)V
    .registers 3

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/chipsea/btlib/model/TaskData;->Key:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    .line 25
    sget-object p1, Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;->EnableNodification:Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

    iput-object p1, p0, Lcom/chipsea/btlib/model/TaskData;->TaskType:Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

    return-void
.end method

.method public constructor <init>(Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;[B)V
    .registers 3

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/chipsea/btlib/model/TaskData;->Key:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    .line 30
    iput-object p2, p0, Lcom/chipsea/btlib/model/TaskData;->Buffer:[B

    .line 31
    sget-object p1, Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;->Write:Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

    iput-object p1, p0, Lcom/chipsea/btlib/model/TaskData;->TaskType:Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

    return-void
.end method
