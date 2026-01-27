.class Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1$3;
.super Ljava/lang/Object;
.source "DataProcessor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;

.field final synthetic val$finalRoleInfos:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;Ljava/util/ArrayList;)V
    .registers 3

    .line 226
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1$3;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;

    iput-object p2, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1$3;->val$finalRoleInfos:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 229
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1$3;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;

    iget-object v0, v0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;->val$callBack:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$OnDataMatchCallBack;

    if-eqz v0, :cond_1a

    .line 230
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1$3;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;

    iget-object v0, v0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;->val$callBack:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$OnDataMatchCallBack;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1$3;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;

    iget-object v1, v1, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;->val$roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1$3;->val$finalRoleInfos:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/mode/RoleInfo;

    invoke-interface {v0, v1, v2}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$OnDataMatchCallBack;->matched(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)V

    :cond_1a
    return-void
.end method
