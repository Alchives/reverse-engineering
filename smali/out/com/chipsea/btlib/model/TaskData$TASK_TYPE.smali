.class public final enum Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;
.super Ljava/lang/Enum;
.source "TaskData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btlib/model/TaskData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "TASK_TYPE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

.field public static final enum EnableNodification:Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

.field public static final enum Read:Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

.field public static final enum Write:Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 11
    new-instance v0, Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

    const-string v1, "Read"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;->Read:Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

    new-instance v1, Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

    const-string v3, "Write"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;->Write:Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

    new-instance v3, Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

    const-string v5, "EnableNodification"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;->EnableNodification:Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 10
    sput-object v5, Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;->$VALUES:[Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 10
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;
    .registers 2

    .line 10
    const-class v0, Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

    return-object p0
.end method

.method public static values()[Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;
    .registers 1

    .line 10
    sget-object v0, Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;->$VALUES:[Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

    invoke-virtual {v0}, [Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chipsea/btlib/model/TaskData$TASK_TYPE;

    return-object v0
.end method
