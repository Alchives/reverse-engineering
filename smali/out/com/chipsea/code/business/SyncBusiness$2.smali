.class Lcom/chipsea/code/business/SyncBusiness$2;
.super Ljava/lang/Object;
.source "SyncBusiness.java"

# interfaces
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/code/business/SyncBusiness;->syncRoleDatas(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/code/business/SyncBusiness;

.field final synthetic val$end:J

.field final synthetic val$finalDataInfo:Lcom/chipsea/mode/SyncDataInfo;


# direct methods
.method constructor <init>(Lcom/chipsea/code/business/SyncBusiness;Lcom/chipsea/mode/SyncDataInfo;J)V
    .registers 5

    .line 109
    iput-object p1, p0, Lcom/chipsea/code/business/SyncBusiness$2;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    iput-object p2, p0, Lcom/chipsea/code/business/SyncBusiness$2;->val$finalDataInfo:Lcom/chipsea/mode/SyncDataInfo;

    iput-wide p3, p0, Lcom/chipsea/code/business/SyncBusiness$2;->val$end:J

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

    if-nez p1, :cond_3

    return-void

    .line 115
    :cond_3
    invoke-static {p1}, Lcom/chipsea/mode/json/JsonRoleDataIdInfo;->gson(Ljava/lang/Object;)Lcom/chipsea/mode/json/JsonRoleDataIdInfo;

    move-result-object p1

    .line 117
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 118
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleDataIdInfo;->getDeleted()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    const/4 v0, 0x1

    if-lez p2, :cond_40

    .line 119
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleDataIdInfo;->getDeleted()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1f
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_40

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 120
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    float-to-long v2, v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    .line 125
    :cond_40
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 126
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleDataIdInfo;->getAdded()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_82

    .line 127
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleDataIdInfo;->getAdded()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_57
    :goto_57
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_82

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 128
    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    float-to-long v3, v3

    .line 130
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_57

    .line 131
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_57

    .line 136
    :cond_82
    iget-object v0, p0, Lcom/chipsea/code/business/SyncBusiness$2;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    iget-object v2, p0, Lcom/chipsea/code/business/SyncBusiness$2;->val$finalDataInfo:Lcom/chipsea/mode/SyncDataInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleDataIdInfo;->getLastsync()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/chipsea/code/business/SyncBusiness$2;->val$end:J

    invoke-static/range {v0 .. v6}, Lcom/chipsea/code/business/SyncBusiness;->access$400(Lcom/chipsea/code/business/SyncBusiness;Ljava/util/List;Lcom/chipsea/mode/SyncDataInfo;JJ)V

    .line 138
    iget-object v3, p0, Lcom/chipsea/code/business/SyncBusiness$2;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    iget-object v5, p0, Lcom/chipsea/code/business/SyncBusiness$2;->val$finalDataInfo:Lcom/chipsea/mode/SyncDataInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleDataIdInfo;->getLastsync()J

    move-result-wide v6

    iget-wide v8, p0, Lcom/chipsea/code/business/SyncBusiness$2;->val$end:J

    move-object v4, p2

    invoke-static/range {v3 .. v9}, Lcom/chipsea/code/business/SyncBusiness;->access$500(Lcom/chipsea/code/business/SyncBusiness;Ljava/util/List;Lcom/chipsea/mode/SyncDataInfo;JJ)V

    return-void
.end method
