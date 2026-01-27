.class Lcom/chipsea/code/business/SyncBusiness$7;
.super Ljava/lang/Object;
.source "SyncBusiness.java"

# interfaces
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/code/business/SyncBusiness;->syncRoleData(Lcom/chipsea/mode/RoleInfo;JLjava/lang/Long;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/code/business/SyncBusiness;

.field final synthetic val$end:Ljava/lang/Long;

.field final synthetic val$role:Lcom/chipsea/mode/RoleInfo;

.field final synthetic val$start:J


# direct methods
.method constructor <init>(Lcom/chipsea/code/business/SyncBusiness;Lcom/chipsea/mode/RoleInfo;Ljava/lang/Long;J)V
    .registers 6

    .line 355
    iput-object p1, p0, Lcom/chipsea/code/business/SyncBusiness$7;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    iput-object p2, p0, Lcom/chipsea/code/business/SyncBusiness$7;->val$role:Lcom/chipsea/mode/RoleInfo;

    iput-object p3, p0, Lcom/chipsea/code/business/SyncBusiness$7;->val$end:Ljava/lang/Long;

    iput-wide p4, p0, Lcom/chipsea/code/business/SyncBusiness$7;->val$start:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 13

    .line 358
    iget-object v0, p0, Lcom/chipsea/code/business/SyncBusiness$7;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-static {v0}, Lcom/chipsea/code/business/SyncBusiness;->access$000(Lcom/chipsea/code/business/SyncBusiness;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/code/business/SyncBusiness$7;->val$role:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/code/engine/DataEngine;->getSyncDataInfo(J)Lcom/chipsea/mode/SyncDataInfo;

    move-result-object v0

    if-nez v0, :cond_50

    .line 360
    new-instance v0, Lcom/chipsea/mode/SyncDataInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/SyncDataInfo;-><init>()V

    .line 361
    iget-object v1, p0, Lcom/chipsea/code/business/SyncBusiness$7;->val$role:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getAccount_id()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/SyncDataInfo;->setAccount_id(I)V

    .line 362
    iget-object v1, p0, Lcom/chipsea/code/business/SyncBusiness$7;->val$role:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/mode/SyncDataInfo;->setRole_id(J)V

    .line 363
    iget-object v1, p0, Lcom/chipsea/code/business/SyncBusiness$7;->val$end:Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/mode/SyncDataInfo;->setEnd(J)V

    .line 364
    iget-wide v1, p0, Lcom/chipsea/code/business/SyncBusiness$7;->val$start:J

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/mode/SyncDataInfo;->setStart(J)V

    .line 365
    iget-object v1, p0, Lcom/chipsea/code/business/SyncBusiness$7;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-static {v1}, Lcom/chipsea/code/business/SyncBusiness;->access$000(Lcom/chipsea/code/business/SyncBusiness;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/code/engine/DataEngine;->getSyncLastSyncMin()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/mode/SyncDataInfo;->setLastsync(J)V

    .line 366
    iget-object v1, p0, Lcom/chipsea/code/business/SyncBusiness$7;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-static {v1}, Lcom/chipsea/code/business/SyncBusiness;->access$000(Lcom/chipsea/code/business/SyncBusiness;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/chipsea/code/engine/DataEngine;->storeSyncDataInfo(Lcom/chipsea/mode/SyncDataInfo;)V

    goto :goto_71

    .line 368
    :cond_50
    iget-wide v1, p0, Lcom/chipsea/code/business/SyncBusiness$7;->val$start:J

    invoke-virtual {v0}, Lcom/chipsea/mode/SyncDataInfo;->getStart()J

    move-result-wide v3

    cmp-long v5, v1, v3

    if-gez v5, :cond_71

    .line 369
    iget-object v1, p0, Lcom/chipsea/code/business/SyncBusiness$7;->val$end:Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/mode/SyncDataInfo;->setEnd(J)V

    .line 370
    iget-wide v1, p0, Lcom/chipsea/code/business/SyncBusiness$7;->val$start:J

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/mode/SyncDataInfo;->setStart(J)V

    .line 371
    iget-object v1, p0, Lcom/chipsea/code/business/SyncBusiness$7;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-static {v1}, Lcom/chipsea/code/business/SyncBusiness;->access$000(Lcom/chipsea/code/business/SyncBusiness;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/chipsea/code/engine/DataEngine;->moditySyncDataInfo(Lcom/chipsea/mode/SyncDataInfo;)V

    :cond_71
    :goto_71
    if-nez p1, :cond_74

    return-void

    .line 376
    :cond_74
    invoke-static {}, Lcom/chipsea/mode/json/JsonAccountProfileInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    if-ne p2, v0, :cond_a2

    .line 377
    invoke-static {p1}, Lcom/chipsea/mode/json/JsonAccountProfileInfo;->gson(Ljava/lang/Object;)Lcom/chipsea/mode/json/JsonAccountProfileInfo;

    move-result-object v2

    .line 378
    new-instance v1, Lcom/chipsea/code/business/JsonBusiness;

    iget-object p1, p0, Lcom/chipsea/code/business/SyncBusiness$7;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-static {p1}, Lcom/chipsea/code/business/SyncBusiness;->access$600(Lcom/chipsea/code/business/SyncBusiness;)Landroid/content/Context;

    move-result-object p1

    invoke-direct {v1, p1}, Lcom/chipsea/code/business/JsonBusiness;-><init>(Landroid/content/Context;)V

    iget-object v3, p0, Lcom/chipsea/code/business/SyncBusiness$7;->val$role:Lcom/chipsea/mode/RoleInfo;

    iget-wide v4, p0, Lcom/chipsea/code/business/SyncBusiness$7;->val$start:J

    iget-object p1, p0, Lcom/chipsea/code/business/SyncBusiness$7;->val$end:Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    iget-object p1, p0, Lcom/chipsea/code/business/SyncBusiness$7;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-static {p1}, Lcom/chipsea/code/business/SyncBusiness;->access$600(Lcom/chipsea/code/business/SyncBusiness;)Landroid/content/Context;

    move-result-object v8

    iget-object p1, p0, Lcom/chipsea/code/business/SyncBusiness$7;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-static {p1}, Lcom/chipsea/code/business/SyncBusiness;->access$800(Lcom/chipsea/code/business/SyncBusiness;)Landroid/os/Handler;

    move-result-object v9

    invoke-virtual/range {v1 .. v9}, Lcom/chipsea/code/business/JsonBusiness;->onSyncRoleDataInfo(Lcom/chipsea/mode/json/JsonAccountProfileInfo;Lcom/chipsea/mode/RoleInfo;JJLandroid/content/Context;Landroid/os/Handler;)V

    :cond_a2
    return-void
.end method
