.class Lcom/chipsea/code/business/JsonBusiness$1;
.super Landroid/os/AsyncTask;
.source "JsonBusiness.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/code/business/JsonBusiness;->onSyncRoleDataInfo(Lcom/chipsea/mode/json/JsonAccountProfileInfo;Lcom/chipsea/mode/RoleInfo;JJLandroid/content/Context;Landroid/os/Handler;)V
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
.field final synthetic this$0:Lcom/chipsea/code/business/JsonBusiness;

.field final synthetic val$handler:Landroid/os/Handler;

.field final synthetic val$roleDataInfos:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/chipsea/code/business/JsonBusiness;Ljava/util/List;Landroid/os/Handler;)V
    .registers 4

    .line 141
    iput-object p1, p0, Lcom/chipsea/code/business/JsonBusiness$1;->this$0:Lcom/chipsea/code/business/JsonBusiness;

    iput-object p2, p0, Lcom/chipsea/code/business/JsonBusiness$1;->val$roleDataInfos:Ljava/util/List;

    iput-object p3, p0, Lcom/chipsea/code/business/JsonBusiness$1;->val$handler:Landroid/os/Handler;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 141
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/chipsea/code/business/JsonBusiness$1;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .registers 3

    .line 144
    iget-object p1, p0, Lcom/chipsea/code/business/JsonBusiness$1;->this$0:Lcom/chipsea/code/business/JsonBusiness;

    invoke-static {p1}, Lcom/chipsea/code/business/JsonBusiness;->access$000(Lcom/chipsea/code/business/JsonBusiness;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p1

    iget-object v0, p0, Lcom/chipsea/code/business/JsonBusiness$1;->val$roleDataInfos:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/chipsea/code/engine/DataEngine;->parseRoleData(Ljava/util/List;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2

    .line 141
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/chipsea/code/business/JsonBusiness$1;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .registers 3

    .line 150
    iget-object p1, p0, Lcom/chipsea/code/business/JsonBusiness$1;->val$handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/chipsea/code/business/JsonBusiness$1;->this$0:Lcom/chipsea/code/business/JsonBusiness;

    invoke-static {v0}, Lcom/chipsea/code/business/JsonBusiness;->access$100(Lcom/chipsea/code/business/JsonBusiness;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method
