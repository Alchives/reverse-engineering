.class public final enum Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;
.super Ljava/lang/Enum;
.source "CsBtUtil_v11.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btlib/util/CsBtUtil_v11;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Synchronization_Task_Key"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

.field public static final enum BodyHistory:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

.field public static final enum BodyMeasurement:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

.field public static final enum CSDownData:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

.field public static final enum CSNotify:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

.field public static final enum LXDOWNN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

.field public static final enum LXUPI:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

.field public static final enum LXUPN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

.field public static final enum Time:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

.field public static final enum Unknown:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;


# direct methods
.method static constructor <clinit>()V
    .registers 16

    .line 83
    new-instance v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    const-string v1, "Time"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->Time:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    new-instance v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    const-string v3, "CSDownData"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->CSDownData:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    new-instance v3, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    const-string v5, "BodyMeasurement"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->BodyMeasurement:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    new-instance v5, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    const-string v7, "BodyHistory"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->BodyHistory:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    new-instance v7, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    const-string v9, "CSNotify"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->CSNotify:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    new-instance v9, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    const-string v11, "LXUPI"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->LXUPI:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    new-instance v11, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    const-string v13, "LXUPN"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->LXUPN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    new-instance v13, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    const-string v15, "LXDOWNN"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->LXDOWNN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    new-instance v15, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    const-string v14, "Unknown"

    const/16 v12, 0x8

    invoke-direct {v15, v14, v12}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;-><init>(Ljava/lang/String;I)V

    sput-object v15, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->Unknown:Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    const/16 v14, 0x9

    new-array v14, v14, [Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    aput-object v0, v14, v2

    aput-object v1, v14, v4

    aput-object v3, v14, v6

    aput-object v5, v14, v8

    aput-object v7, v14, v10

    const/4 v0, 0x5

    aput-object v9, v14, v0

    const/4 v0, 0x6

    aput-object v11, v14, v0

    const/4 v0, 0x7

    aput-object v13, v14, v0

    aput-object v15, v14, v12

    .line 82
    sput-object v14, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->$VALUES:[Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 82
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;
    .registers 2

    .line 82
    const-class v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    return-object p0
.end method

.method public static values()[Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;
    .registers 1

    .line 82
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->$VALUES:[Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    invoke-virtual {v0}, [Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chipsea/btlib/util/CsBtUtil_v11$Synchronization_Task_Key;

    return-object v0
.end method
