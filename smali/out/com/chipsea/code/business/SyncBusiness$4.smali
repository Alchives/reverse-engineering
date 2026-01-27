.class Lcom/chipsea/code/business/SyncBusiness$4;
.super Landroid/os/AsyncTask;
.source "SyncBusiness.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/code/business/SyncBusiness;->onDeleteRoleData(Ljava/util/List;Lcom/chipsea/mode/SyncDataInfo;JJ)V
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
.field final synthetic this$0:Lcom/chipsea/code/business/SyncBusiness;

.field final synthetic val$dataDBUtil:Lcom/chipsea/code/db/RoleDataDBUtil;

.field final synthetic val$deleteRoleData:Ljava/util/List;

.field final synthetic val$deleted:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/chipsea/code/business/SyncBusiness;Ljava/util/List;Lcom/chipsea/code/db/RoleDataDBUtil;Ljava/util/List;)V
    .registers 5

    .line 218
    iput-object p1, p0, Lcom/chipsea/code/business/SyncBusiness$4;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    iput-object p2, p0, Lcom/chipsea/code/business/SyncBusiness$4;->val$deleted:Ljava/util/List;

    iput-object p3, p0, Lcom/chipsea/code/business/SyncBusiness$4;->val$dataDBUtil:Lcom/chipsea/code/db/RoleDataDBUtil;

    iput-object p4, p0, Lcom/chipsea/code/business/SyncBusiness$4;->val$deleteRoleData:Ljava/util/List;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 218
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/chipsea/code/business/SyncBusiness$4;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .registers 6

    .line 222
    iget-object p1, p0, Lcom/chipsea/code/business/SyncBusiness$4;->val$deleted:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_6
    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_49

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 223
    iget-object v2, p0, Lcom/chipsea/code/business/SyncBusiness$4;->val$dataDBUtil:Lcom/chipsea/code/db/RoleDataDBUtil;

    invoke-virtual {v2, v0, v1}, Lcom/chipsea/code/db/RoleDataDBUtil;->findRoleDataById(J)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 225
    iget-object v3, p0, Lcom/chipsea/code/business/SyncBusiness$4;->val$deleteRoleData:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 226
    iget-object v2, p0, Lcom/chipsea/code/business/SyncBusiness$4;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-static {v2}, Lcom/chipsea/code/business/SyncBusiness;->access$600(Lcom/chipsea/code/business/SyncBusiness;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Lcom/chipsea/code/db/RoleDataDBUtil;->removeRoleData(J)I

    .line 227
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "==========delete data:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ttp"

    invoke-static {v1, v0}, Lcom/chipsea/code/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    :cond_49
    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2

    .line 218
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/chipsea/code/business/SyncBusiness$4;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .registers 5

    .line 235
    iget-object v0, p0, Lcom/chipsea/code/business/SyncBusiness$4;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-static {v0}, Lcom/chipsea/code/business/SyncBusiness;->access$600(Lcom/chipsea/code/business/SyncBusiness;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "ACTION_DELETE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 236
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    return-void
.end method
