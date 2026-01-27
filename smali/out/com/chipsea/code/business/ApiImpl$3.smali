.class Lcom/chipsea/code/business/ApiImpl$3;
.super Landroid/os/AsyncTask;
.source "ApiImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/code/business/ApiImpl;->syncPost(Ljava/lang/String;Ljava/util/Map;Ljava/lang/reflect/Type;Ljava/lang/String;)V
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
        "Lcom/chipsea/mode/json/JsonCommonInfo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/code/business/ApiImpl;

.field final synthetic val$action:Ljava/lang/String;

.field final synthetic val$method:Ljava/lang/String;

.field final synthetic val$paraMap:Ljava/util/Map;

.field final synthetic val$type:Ljava/lang/reflect/Type;


# direct methods
.method constructor <init>(Lcom/chipsea/code/business/ApiImpl;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/reflect/Type;)V
    .registers 6

    .line 386
    iput-object p1, p0, Lcom/chipsea/code/business/ApiImpl$3;->this$0:Lcom/chipsea/code/business/ApiImpl;

    iput-object p2, p0, Lcom/chipsea/code/business/ApiImpl$3;->val$action:Ljava/lang/String;

    iput-object p3, p0, Lcom/chipsea/code/business/ApiImpl$3;->val$paraMap:Ljava/util/Map;

    iput-object p4, p0, Lcom/chipsea/code/business/ApiImpl$3;->val$method:Ljava/lang/String;

    iput-object p5, p0, Lcom/chipsea/code/business/ApiImpl$3;->val$type:Ljava/lang/reflect/Type;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Lcom/chipsea/mode/json/JsonCommonInfo;
    .registers 5

    .line 389
    iget-object p1, p0, Lcom/chipsea/code/business/ApiImpl$3;->this$0:Lcom/chipsea/code/business/ApiImpl;

    invoke-static {p1}, Lcom/chipsea/code/business/ApiImpl;->access$300(Lcom/chipsea/code/business/ApiImpl;)Lcom/chipsea/code/engine/HttpsEngine;

    move-result-object p1

    iget-object v0, p0, Lcom/chipsea/code/business/ApiImpl$3;->val$action:Ljava/lang/String;

    iget-object v1, p0, Lcom/chipsea/code/business/ApiImpl$3;->val$paraMap:Ljava/util/Map;

    iget-object v2, p0, Lcom/chipsea/code/business/ApiImpl$3;->val$method:Ljava/lang/String;

    invoke-virtual {p1, v0, v1, v2}, Lcom/chipsea/code/engine/HttpsEngine;->postHandle(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)Lcom/chipsea/mode/json/JsonCommonInfo;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 386
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/chipsea/code/business/ApiImpl$3;->doInBackground([Ljava/lang/Void;)Lcom/chipsea/mode/json/JsonCommonInfo;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Lcom/chipsea/mode/json/JsonCommonInfo;)V
    .registers 5

    if-eqz p1, :cond_22

    .line 394
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonCommonInfo;->getCode()I

    move-result v0

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_22

    .line 395
    iget-object v0, p0, Lcom/chipsea/code/business/ApiImpl$3;->this$0:Lcom/chipsea/code/business/ApiImpl;

    invoke-static {v0}, Lcom/chipsea/code/business/ApiImpl;->access$000(Lcom/chipsea/code/business/ApiImpl;)Lcom/chipsea/code/listener/ApiImplListener;

    move-result-object v0

    if-eqz v0, :cond_5c

    .line 396
    iget-object v0, p0, Lcom/chipsea/code/business/ApiImpl$3;->this$0:Lcom/chipsea/code/business/ApiImpl;

    invoke-static {v0}, Lcom/chipsea/code/business/ApiImpl;->access$000(Lcom/chipsea/code/business/ApiImpl;)Lcom/chipsea/code/listener/ApiImplListener;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonCommonInfo;->getData()Ljava/lang/Object;

    move-result-object p1

    iget-object v1, p0, Lcom/chipsea/code/business/ApiImpl$3;->val$type:Ljava/lang/reflect/Type;

    invoke-interface {v0, p1, v1}, Lcom/chipsea/code/listener/ApiImplListener;->onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V

    goto :goto_5c

    :cond_22
    if-nez p1, :cond_3d

    .line 400
    new-instance p1, Lcom/chipsea/mode/json/JsonCommonInfo;

    invoke-direct {p1}, Lcom/chipsea/mode/json/JsonCommonInfo;-><init>()V

    const/16 v0, 0x194

    .line 401
    invoke-virtual {p1, v0}, Lcom/chipsea/mode/json/JsonCommonInfo;->setCode(I)V

    .line 402
    iget-object v0, p0, Lcom/chipsea/code/business/ApiImpl$3;->this$0:Lcom/chipsea/code/business/ApiImpl;

    invoke-static {v0}, Lcom/chipsea/code/business/ApiImpl;->access$100(Lcom/chipsea/code/business/ApiImpl;)Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/code/R$string;->err404:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/json/JsonCommonInfo;->setMsg(Ljava/lang/String;)V

    .line 404
    :cond_3d
    iget-object v0, p0, Lcom/chipsea/code/business/ApiImpl$3;->this$0:Lcom/chipsea/code/business/ApiImpl;

    invoke-static {v0}, Lcom/chipsea/code/business/ApiImpl;->access$000(Lcom/chipsea/code/business/ApiImpl;)Lcom/chipsea/code/listener/ApiImplListener;

    move-result-object v0

    if-eqz v0, :cond_5c

    .line 405
    iget-object v0, p0, Lcom/chipsea/code/business/ApiImpl$3;->this$0:Lcom/chipsea/code/business/ApiImpl;

    invoke-static {v0}, Lcom/chipsea/code/business/ApiImpl;->access$000(Lcom/chipsea/code/business/ApiImpl;)Lcom/chipsea/code/listener/ApiImplListener;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/code/business/ApiImpl$3;->this$0:Lcom/chipsea/code/business/ApiImpl;

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonCommonInfo;->getCode()I

    move-result v2

    invoke-static {v1, v2}, Lcom/chipsea/code/business/ApiImpl;->access$200(Lcom/chipsea/code/business/ApiImpl;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonCommonInfo;->getCode()I

    move-result p1

    invoke-interface {v0, v1, p1}, Lcom/chipsea/code/listener/ApiImplListener;->onFailure(Ljava/lang/String;I)V

    :cond_5c
    :goto_5c
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2

    .line 386
    check-cast p1, Lcom/chipsea/mode/json/JsonCommonInfo;

    invoke-virtual {p0, p1}, Lcom/chipsea/code/business/ApiImpl$3;->onPostExecute(Lcom/chipsea/mode/json/JsonCommonInfo;)V

    return-void
.end method
