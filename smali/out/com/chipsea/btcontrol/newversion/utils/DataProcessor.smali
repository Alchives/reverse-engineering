.class public Lcom/chipsea/btcontrol/newversion/utils/DataProcessor;
.super Ljava/lang/Object;
.source "DataProcessor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData;,
        Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$OnDataMatchCallBack;,
        Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;
    }
.end annotation


# static fields
.field private static accountInfo:Lcom/chipsea/mode/AccountInfo;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$300()Lcom/chipsea/mode/AccountInfo;
    .registers 1

    .line 41
    sget-object v0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor;->accountInfo:Lcom/chipsea/mode/AccountInfo;

    return-object v0
.end method

.method static synthetic access$302(Lcom/chipsea/mode/AccountInfo;)Lcom/chipsea/mode/AccountInfo;
    .registers 1

    .line 41
    sput-object p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor;->accountInfo:Lcom/chipsea/mode/AccountInfo;

    return-object p0
.end method
