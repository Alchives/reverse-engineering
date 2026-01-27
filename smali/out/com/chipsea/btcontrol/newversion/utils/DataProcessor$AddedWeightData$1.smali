.class final Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;
.super Ljava/lang/Object;
.source "DataProcessor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData;->onDataMatch(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$OnDataMatchCallBack;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$callBack:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$OnDataMatchCallBack;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;


# direct methods
.method constructor <init>(Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$OnDataMatchCallBack;)V
    .registers 4

    .line 198
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;->val$roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    iput-object p2, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;->val$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;->val$callBack:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$OnDataMatchCallBack;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 201
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 202
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;->val$roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v1

    if-eqz v1, :cond_55

    .line 203
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;->val$context:Landroid/content/Context;

    invoke-static {v1}, Lcom/chipsea/code/db/RoleDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDBUtil;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;->val$roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleDataInfo;->getAccount_id()I

    move-result v2

    int-to-long v2, v2

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;->val$roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v4}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v4

    int-to-long v4, v4

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/chipsea/code/db/RoleDBUtil;->findRoleById(JJ)Lcom/chipsea/mode/RoleInfo;

    move-result-object v1

    if-eqz v1, :cond_34

    .line 205
    new-instance v2, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1$1;

    invoke-direct {v2, p0, v1}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1$1;-><init>(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;Lcom/chipsea/mode/RoleInfo;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_99

    .line 214
    :cond_34
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;->val$context:Landroid/content/Context;

    invoke-static {v1}, Lcom/chipsea/code/db/RoleDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDBUtil;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;->val$context:Landroid/content/Context;

    invoke-static {v2}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/code/engine/DataEngine;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/code/db/RoleDBUtil;->findRoleALL(I)Ljava/util/ArrayList;

    move-result-object v1

    .line 215
    new-instance v2, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1$2;

    invoke-direct {v2, p0, v1}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1$2;-><init>(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;Ljava/util/ArrayList;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_99

    .line 223
    :cond_55
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;->val$context:Landroid/content/Context;

    invoke-static {v1}, Lcom/chipsea/code/db/RoleDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDBUtil;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;->val$roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;->val$context:Landroid/content/Context;

    invoke-virtual {v1, v2, v3}, Lcom/chipsea/code/db/RoleDBUtil;->matchRole(Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v1

    .line 224
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_73

    .line 226
    new-instance v2, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1$3;

    invoke-direct {v2, p0, v1}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1$3;-><init>(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;Ljava/util/ArrayList;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_99

    .line 235
    :cond_73
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_91

    .line 236
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;->val$context:Landroid/content/Context;

    invoke-static {v1}, Lcom/chipsea/code/db/RoleDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDBUtil;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;->val$context:Landroid/content/Context;

    invoke-static {v2}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/code/engine/DataEngine;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/code/db/RoleDBUtil;->findRoleALL(I)Ljava/util/ArrayList;

    move-result-object v1

    .line 239
    :cond_91
    new-instance v2, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1$4;

    invoke-direct {v2, p0, v1}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1$4;-><init>(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;Ljava/util/ArrayList;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_99
    return-void
.end method
