.class Lcom/chipsea/code/business/ApiImpl$1;
.super Landroid/os/AsyncTask;
.source "ApiImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/code/business/ApiImpl;->updateIcon(ILjava/lang/String;)V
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

.field final synthetic val$file:Ljava/io/File;

.field final synthetic val$httpsEngine:Lcom/chipsea/code/engine/HttpsEngine;

.field final synthetic val$mimeType:Ljava/lang/String;

.field final synthetic val$rolId:I


# direct methods
.method constructor <init>(Lcom/chipsea/code/business/ApiImpl;Lcom/chipsea/code/engine/HttpsEngine;ILjava/io/File;Ljava/lang/String;)V
    .registers 6

    .line 150
    iput-object p1, p0, Lcom/chipsea/code/business/ApiImpl$1;->this$0:Lcom/chipsea/code/business/ApiImpl;

    iput-object p2, p0, Lcom/chipsea/code/business/ApiImpl$1;->val$httpsEngine:Lcom/chipsea/code/engine/HttpsEngine;

    iput p3, p0, Lcom/chipsea/code/business/ApiImpl$1;->val$rolId:I

    iput-object p4, p0, Lcom/chipsea/code/business/ApiImpl$1;->val$file:Ljava/io/File;

    iput-object p5, p0, Lcom/chipsea/code/business/ApiImpl$1;->val$mimeType:Ljava/lang/String;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Lcom/chipsea/mode/json/JsonCommonInfo;
    .registers 6

    .line 154
    iget-object p1, p0, Lcom/chipsea/code/business/ApiImpl$1;->val$httpsEngine:Lcom/chipsea/code/engine/HttpsEngine;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/role/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/code/business/ApiImpl$1;->val$rolId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/code/business/ApiImpl$1;->val$file:Ljava/io/File;

    iget-object v2, p0, Lcom/chipsea/code/business/ApiImpl$1;->val$mimeType:Ljava/lang/String;

    const-string v3, "icon"

    invoke-virtual {p1, v0, v3, v1, v2}, Lcom/chipsea/code/engine/HttpsEngine;->formHandle(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)Lcom/chipsea/mode/json/JsonCommonInfo;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 150
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/chipsea/code/business/ApiImpl$1;->doInBackground([Ljava/lang/Void;)Lcom/chipsea/mode/json/JsonCommonInfo;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Lcom/chipsea/mode/json/JsonCommonInfo;)V
    .registers 5

    if-eqz p1, :cond_24

    .line 159
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonCommonInfo;->getCode()I

    move-result v0

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_24

    .line 160
    iget-object v0, p0, Lcom/chipsea/code/business/ApiImpl$1;->this$0:Lcom/chipsea/code/business/ApiImpl;

    invoke-static {v0}, Lcom/chipsea/code/business/ApiImpl;->access$000(Lcom/chipsea/code/business/ApiImpl;)Lcom/chipsea/code/listener/ApiImplListener;

    move-result-object v0

    if-eqz v0, :cond_5e

    .line 161
    iget-object v0, p0, Lcom/chipsea/code/business/ApiImpl$1;->this$0:Lcom/chipsea/code/business/ApiImpl;

    invoke-static {v0}, Lcom/chipsea/code/business/ApiImpl;->access$000(Lcom/chipsea/code/business/ApiImpl;)Lcom/chipsea/code/listener/ApiImplListener;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonCommonInfo;->getData()Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lcom/chipsea/mode/json/JsonRoleInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lcom/chipsea/code/listener/ApiImplListener;->onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V

    goto :goto_5e

    :cond_24
    if-nez p1, :cond_3f

    .line 165
    new-instance p1, Lcom/chipsea/mode/json/JsonCommonInfo;

    invoke-direct {p1}, Lcom/chipsea/mode/json/JsonCommonInfo;-><init>()V

    const/16 v0, 0x194

    .line 166
    invoke-virtual {p1, v0}, Lcom/chipsea/mode/json/JsonCommonInfo;->setCode(I)V

    .line 167
    iget-object v0, p0, Lcom/chipsea/code/business/ApiImpl$1;->this$0:Lcom/chipsea/code/business/ApiImpl;

    invoke-static {v0}, Lcom/chipsea/code/business/ApiImpl;->access$100(Lcom/chipsea/code/business/ApiImpl;)Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/code/R$string;->err404:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/json/JsonCommonInfo;->setMsg(Ljava/lang/String;)V

    .line 169
    :cond_3f
    iget-object v0, p0, Lcom/chipsea/code/business/ApiImpl$1;->this$0:Lcom/chipsea/code/business/ApiImpl;

    invoke-static {v0}, Lcom/chipsea/code/business/ApiImpl;->access$000(Lcom/chipsea/code/business/ApiImpl;)Lcom/chipsea/code/listener/ApiImplListener;

    move-result-object v0

    if-eqz v0, :cond_5e

    .line 170
    iget-object v0, p0, Lcom/chipsea/code/business/ApiImpl$1;->this$0:Lcom/chipsea/code/business/ApiImpl;

    invoke-static {v0}, Lcom/chipsea/code/business/ApiImpl;->access$000(Lcom/chipsea/code/business/ApiImpl;)Lcom/chipsea/code/listener/ApiImplListener;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/code/business/ApiImpl$1;->this$0:Lcom/chipsea/code/business/ApiImpl;

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonCommonInfo;->getCode()I

    move-result v2

    invoke-static {v1, v2}, Lcom/chipsea/code/business/ApiImpl;->access$200(Lcom/chipsea/code/business/ApiImpl;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonCommonInfo;->getCode()I

    move-result p1

    invoke-interface {v0, v1, p1}, Lcom/chipsea/code/listener/ApiImplListener;->onFailure(Ljava/lang/String;I)V

    :cond_5e
    :goto_5e
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2

    .line 150
    check-cast p1, Lcom/chipsea/mode/json/JsonCommonInfo;

    invoke-virtual {p0, p1}, Lcom/chipsea/code/business/ApiImpl$1;->onPostExecute(Lcom/chipsea/mode/json/JsonCommonInfo;)V

    return-void
.end method
