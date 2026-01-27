.class public Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData;
.super Ljava/lang/Object;
.source "DataProcessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/newversion/utils/DataProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AddedWeightData"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "AddedWeightData"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 189
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static onDataMatch(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$OnDataMatchCallBack;)V
    .registers 4

    .line 198
    new-instance v0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;

    invoke-direct {v0, p1, p0, p2}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;-><init>(Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$OnDataMatchCallBack;)V

    invoke-static {v0}, Lcom/chipsea/btlib/util/ThreadUtil;->executeThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static upLoadData(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 3

    .line 257
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->isAccountLogined()Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 260
    :cond_b
    invoke-static {p0}, Lcom/chipsea/code/util/NetWorkUtil;->isNetworkConnected(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 261
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 262
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 263
    invoke-static {p0, v0}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData;->upLoadData(Landroid/content/Context;Ljava/util/ArrayList;)V

    :cond_1c
    return-void
.end method

.method public static upLoadData(Landroid/content/Context;Ljava/util/ArrayList;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;)V"
        }
    .end annotation

    .line 272
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->isAccountLogined()Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 273
    :cond_b
    new-instance v0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    .line 275
    new-instance v1, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$2;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$2;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    .line 297
    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->updateRoleData(Ljava/util/ArrayList;)V

    return-void
.end method
