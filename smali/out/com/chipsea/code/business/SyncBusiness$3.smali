.class Lcom/chipsea/code/business/SyncBusiness$3;
.super Ljava/lang/Object;
.source "SyncBusiness.java"

# interfaces
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/code/business/SyncBusiness;->onAddRoleData(Ljava/util/List;Lcom/chipsea/mode/SyncDataInfo;JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/code/business/SyncBusiness;

.field final synthetic val$end:J

.field final synthetic val$finalDataInfo:Lcom/chipsea/mode/SyncDataInfo;

.field final synthetic val$lastsync:J


# direct methods
.method constructor <init>(Lcom/chipsea/code/business/SyncBusiness;Lcom/chipsea/mode/SyncDataInfo;JJ)V
    .registers 7

    .line 164
    iput-object p1, p0, Lcom/chipsea/code/business/SyncBusiness$3;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    iput-object p2, p0, Lcom/chipsea/code/business/SyncBusiness$3;->val$finalDataInfo:Lcom/chipsea/mode/SyncDataInfo;

    iput-wide p3, p0, Lcom/chipsea/code/business/SyncBusiness$3;->val$lastsync:J

    iput-wide p5, p0, Lcom/chipsea/code/business/SyncBusiness$3;->val$end:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    .line 169
    :cond_3
    iget-object p2, p0, Lcom/chipsea/code/business/SyncBusiness$3;->val$finalDataInfo:Lcom/chipsea/mode/SyncDataInfo;

    iget-wide v0, p0, Lcom/chipsea/code/business/SyncBusiness$3;->val$lastsync:J

    invoke-virtual {p2, v0, v1}, Lcom/chipsea/mode/SyncDataInfo;->setLastsync(J)V

    .line 170
    iget-object p2, p0, Lcom/chipsea/code/business/SyncBusiness$3;->val$finalDataInfo:Lcom/chipsea/mode/SyncDataInfo;

    iget-wide v0, p0, Lcom/chipsea/code/business/SyncBusiness$3;->val$end:J

    invoke-virtual {p2, v0, v1}, Lcom/chipsea/mode/SyncDataInfo;->setEnd(J)V

    .line 171
    iget-object p2, p0, Lcom/chipsea/code/business/SyncBusiness$3;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-static {p2}, Lcom/chipsea/code/business/SyncBusiness;->access$000(Lcom/chipsea/code/business/SyncBusiness;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p2

    iget-object v0, p0, Lcom/chipsea/code/business/SyncBusiness$3;->val$finalDataInfo:Lcom/chipsea/mode/SyncDataInfo;

    invoke-virtual {p2, v0}, Lcom/chipsea/code/engine/DataEngine;->moditySyncDataInfo(Lcom/chipsea/mode/SyncDataInfo;)V

    .line 172
    invoke-static {p1}, Lcom/chipsea/mode/json/JsonRoleDataInfo;->gson(Ljava/lang/Object;)Lcom/chipsea/mode/json/JsonRoleDataInfo;

    move-result-object p1

    .line 173
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleDataInfo;->getData()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-lez p2, :cond_35

    .line 175
    new-instance p2, Lcom/chipsea/code/business/SyncBusiness$3$1;

    invoke-direct {p2, p0, p1}, Lcom/chipsea/code/business/SyncBusiness$3$1;-><init>(Lcom/chipsea/code/business/SyncBusiness$3;Lcom/chipsea/mode/json/JsonRoleDataInfo;)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Void;

    .line 192
    invoke-virtual {p2, p1}, Lcom/chipsea/code/business/SyncBusiness$3$1;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_35
    return-void
.end method
