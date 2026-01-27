.class Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;
.super Ljava/lang/Object;
.source "DataProcessor.java"

# interfaces
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->syncRoleData(Lcom/chipsea/mode/RoleInfo;JLjava/lang/Long;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

.field final synthetic val$end:Ljava/lang/Long;

.field final synthetic val$role:Lcom/chipsea/mode/RoleInfo;

.field final synthetic val$start:J


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;Lcom/chipsea/mode/RoleInfo;Ljava/lang/Long;J)V
    .registers 6

    .line 106
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    iput-object p2, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;->val$role:Lcom/chipsea/mode/RoleInfo;

    iput-object p3, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;->val$end:Ljava/lang/Long;

    iput-wide p4, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;->val$start:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    .line 136
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$508(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)I

    .line 137
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$000(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 13

    .line 109
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$100(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;->val$role:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/code/engine/DataEngine;->getSyncDataInfo(J)Lcom/chipsea/mode/SyncDataInfo;

    move-result-object v0

    if-nez v0, :cond_48

    .line 111
    new-instance v0, Lcom/chipsea/mode/SyncDataInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/SyncDataInfo;-><init>()V

    .line 112
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;->val$role:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getAccount_id()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/SyncDataInfo;->setAccount_id(I)V

    .line 113
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;->val$role:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/mode/SyncDataInfo;->setRole_id(J)V

    .line 114
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;->val$end:Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/mode/SyncDataInfo;->setEnd(J)V

    .line 115
    iget-wide v1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;->val$start:J

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/mode/SyncDataInfo;->setStart(J)V

    const-wide/16 v1, 0x0

    .line 116
    invoke-virtual {v0, v1, v2}, Lcom/chipsea/mode/SyncDataInfo;->setLastsync(J)V

    .line 117
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {v1}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$100(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/chipsea/code/engine/DataEngine;->storeSyncDataInfo(Lcom/chipsea/mode/SyncDataInfo;)V

    goto :goto_69

    .line 119
    :cond_48
    iget-wide v1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;->val$start:J

    invoke-virtual {v0}, Lcom/chipsea/mode/SyncDataInfo;->getStart()J

    move-result-wide v3

    cmp-long v5, v1, v3

    if-gez v5, :cond_69

    .line 120
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;->val$end:Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/mode/SyncDataInfo;->setEnd(J)V

    .line 121
    iget-wide v1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;->val$start:J

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/mode/SyncDataInfo;->setStart(J)V

    .line 122
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {v1}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$100(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/chipsea/code/engine/DataEngine;->moditySyncDataInfo(Lcom/chipsea/mode/SyncDataInfo;)V

    :cond_69
    :goto_69
    if-nez p1, :cond_6c

    return-void

    .line 127
    :cond_6c
    invoke-static {}, Lcom/chipsea/mode/json/JsonAccountProfileInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    if-ne p2, v0, :cond_9a

    .line 128
    invoke-static {p1}, Lcom/chipsea/mode/json/JsonAccountProfileInfo;->gson(Ljava/lang/Object;)Lcom/chipsea/mode/json/JsonAccountProfileInfo;

    move-result-object v2

    .line 129
    new-instance v1, Lcom/chipsea/code/business/JsonBusiness;

    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$200(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)Landroid/app/Activity;

    move-result-object p1

    invoke-direct {v1, p1}, Lcom/chipsea/code/business/JsonBusiness;-><init>(Landroid/content/Context;)V

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;->val$role:Lcom/chipsea/mode/RoleInfo;

    iget-wide v4, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;->val$start:J

    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;->val$end:Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$200(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)Landroid/app/Activity;

    move-result-object v8

    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$3;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$400(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)Landroid/os/Handler;

    move-result-object v9

    invoke-virtual/range {v1 .. v9}, Lcom/chipsea/code/business/JsonBusiness;->onSyncRoleDataInfo(Lcom/chipsea/mode/json/JsonAccountProfileInfo;Lcom/chipsea/mode/RoleInfo;JJLandroid/content/Context;Landroid/os/Handler;)V

    :cond_9a
    return-void
.end method
