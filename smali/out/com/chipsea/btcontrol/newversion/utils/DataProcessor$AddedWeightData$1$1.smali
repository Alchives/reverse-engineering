.class Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1$1;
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

.field final synthetic val$roleInfo:Lcom/chipsea/mode/RoleInfo;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;Lcom/chipsea/mode/RoleInfo;)V
    .registers 3

    .line 205
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1$1;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;

    iput-object p2, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1$1;->val$roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 208
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1$1;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;

    iget-object v0, v0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;->val$callBack:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$OnDataMatchCallBack;

    if-eqz v0, :cond_13

    .line 209
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1$1;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;

    iget-object v0, v0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;->val$callBack:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$OnDataMatchCallBack;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1$1;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;

    iget-object v1, v1, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1;->val$roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$AddedWeightData$1$1;->val$roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-interface {v0, v1, v2}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$OnDataMatchCallBack;->matched(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)V

    :cond_13
    return-void
.end method
