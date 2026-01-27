.class Lcom/chipsea/code/business/SyncBusiness$3$1;
.super Landroid/os/AsyncTask;
.source "SyncBusiness.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/code/business/SyncBusiness$3;->onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/chipsea/code/business/SyncBusiness$3;

.field final synthetic val$dataInfo:Lcom/chipsea/mode/json/JsonRoleDataInfo;


# direct methods
.method constructor <init>(Lcom/chipsea/code/business/SyncBusiness$3;Lcom/chipsea/mode/json/JsonRoleDataInfo;)V
    .registers 3

    .line 175
    iput-object p1, p0, Lcom/chipsea/code/business/SyncBusiness$3$1;->this$1:Lcom/chipsea/code/business/SyncBusiness$3;

    iput-object p2, p0, Lcom/chipsea/code/business/SyncBusiness$3$1;->val$dataInfo:Lcom/chipsea/mode/json/JsonRoleDataInfo;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 175
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/chipsea/code/business/SyncBusiness$3$1;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .registers 6

    .line 179
    iget-object p1, p0, Lcom/chipsea/code/business/SyncBusiness$3$1;->val$dataInfo:Lcom/chipsea/mode/json/JsonRoleDataInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleDataInfo;->getData()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_42

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RoleDataInfo;

    .line 180
    iget-object v1, p0, Lcom/chipsea/code/business/SyncBusiness$3$1;->this$1:Lcom/chipsea/code/business/SyncBusiness$3;

    iget-object v1, v1, Lcom/chipsea/code/business/SyncBusiness$3;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-static {v1}, Lcom/chipsea/code/business/SyncBusiness;->access$600(Lcom/chipsea/code/business/SyncBusiness;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/chipsea/code/db/RoleDataDBUtil;->createRoleData(Lcom/chipsea/mode/RoleDataInfo;)J

    .line 181
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "==========add data:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ttp"

    invoke-static {v1, v0}, Lcom/chipsea/code/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_a

    .line 183
    :cond_42
    iget-object p1, p0, Lcom/chipsea/code/business/SyncBusiness$3$1;->this$1:Lcom/chipsea/code/business/SyncBusiness$3;

    iget-object p1, p1, Lcom/chipsea/code/business/SyncBusiness$3;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-static {p1}, Lcom/chipsea/code/business/SyncBusiness;->access$000(Lcom/chipsea/code/business/SyncBusiness;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p1

    iget-object v0, p0, Lcom/chipsea/code/business/SyncBusiness$3$1;->val$dataInfo:Lcom/chipsea/mode/json/JsonRoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/json/JsonRoleDataInfo;->getData()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/chipsea/code/engine/DataEngine;->parseRoleData(Ljava/util/List;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2

    .line 175
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/chipsea/code/business/SyncBusiness$3$1;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .registers 5

    .line 189
    iget-object v0, p0, Lcom/chipsea/code/business/SyncBusiness$3$1;->this$1:Lcom/chipsea/code/business/SyncBusiness$3;

    iget-object v0, v0, Lcom/chipsea/code/business/SyncBusiness$3;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-static {v0}, Lcom/chipsea/code/business/SyncBusiness;->access$600(Lcom/chipsea/code/business/SyncBusiness;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "ACTION_ADD"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 190
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    return-void
.end method
