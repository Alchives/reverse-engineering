.class Lcom/chipsea/code/business/ImageBusiness$1;
.super Landroid/os/AsyncTask;
.source "ImageBusiness.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/code/business/ImageBusiness;->getImage(Ljava/lang/String;)V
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
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field private responseCode:I

.field final synthetic this$0:Lcom/chipsea/code/business/ImageBusiness;

.field final synthetic val$finalUrl:Ljava/lang/String;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/chipsea/code/business/ImageBusiness;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 37
    iput-object p1, p0, Lcom/chipsea/code/business/ImageBusiness$1;->this$0:Lcom/chipsea/code/business/ImageBusiness;

    iput-object p2, p0, Lcom/chipsea/code/business/ImageBusiness$1;->val$url:Ljava/lang/String;

    iput-object p3, p0, Lcom/chipsea/code/business/ImageBusiness$1;->val$finalUrl:Ljava/lang/String;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Landroid/graphics/Bitmap;
    .registers 4

    .line 42
    iget-object p1, p0, Lcom/chipsea/code/business/ImageBusiness$1;->this$0:Lcom/chipsea/code/business/ImageBusiness;

    invoke-static {p1}, Lcom/chipsea/code/business/ImageBusiness;->access$000(Lcom/chipsea/code/business/ImageBusiness;)Lcom/chipsea/code/engine/HttpsEngine;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/logo/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/code/business/ImageBusiness$1;->val$url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/chipsea/code/engine/HttpsEngine;->getBitmap(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 43
    iget-object v0, p0, Lcom/chipsea/code/business/ImageBusiness$1;->this$0:Lcom/chipsea/code/business/ImageBusiness;

    invoke-static {v0}, Lcom/chipsea/code/business/ImageBusiness;->access$000(Lcom/chipsea/code/business/ImageBusiness;)Lcom/chipsea/code/engine/HttpsEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/engine/HttpsEngine;->getResponseCode()I

    move-result v0

    iput v0, p0, Lcom/chipsea/code/business/ImageBusiness$1;->responseCode:I

    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 37
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/chipsea/code/business/ImageBusiness$1;->doInBackground([Ljava/lang/Void;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Landroid/graphics/Bitmap;)V
    .registers 4

    if-eqz p1, :cond_18

    .line 50
    iget-object v0, p0, Lcom/chipsea/code/business/ImageBusiness$1;->this$0:Lcom/chipsea/code/business/ImageBusiness;

    invoke-static {v0}, Lcom/chipsea/code/business/ImageBusiness;->access$100(Lcom/chipsea/code/business/ImageBusiness;)Lcom/chipsea/code/util/CacheUtil;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/code/business/ImageBusiness$1;->val$finalUrl:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/chipsea/code/util/CacheUtil;->addBitmapToMemoryCache(Ljava/lang/String;Landroid/graphics/Bitmap;)V

    .line 51
    iget-object v0, p0, Lcom/chipsea/code/business/ImageBusiness$1;->this$0:Lcom/chipsea/code/business/ImageBusiness;

    invoke-static {v0}, Lcom/chipsea/code/business/ImageBusiness;->access$100(Lcom/chipsea/code/business/ImageBusiness;)Lcom/chipsea/code/util/CacheUtil;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/code/business/ImageBusiness$1;->val$finalUrl:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/chipsea/code/util/CacheUtil;->saveBitmapToFileCache(Ljava/lang/String;Landroid/graphics/Bitmap;)V

    .line 53
    :cond_18
    iget p1, p0, Lcom/chipsea/code/business/ImageBusiness$1;->responseCode:I

    const/16 v0, 0x194

    if-ne p1, v0, :cond_34

    .line 54
    iget-object p1, p0, Lcom/chipsea/code/business/ImageBusiness$1;->this$0:Lcom/chipsea/code/business/ImageBusiness;

    invoke-static {p1}, Lcom/chipsea/code/business/ImageBusiness;->access$100(Lcom/chipsea/code/business/ImageBusiness;)Lcom/chipsea/code/util/CacheUtil;

    move-result-object p1

    iget-object v0, p0, Lcom/chipsea/code/business/ImageBusiness$1;->val$finalUrl:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/chipsea/code/util/CacheUtil;->removeImageCache(Ljava/lang/String;)V

    .line 55
    iget-object p1, p0, Lcom/chipsea/code/business/ImageBusiness$1;->this$0:Lcom/chipsea/code/business/ImageBusiness;

    invoke-static {p1}, Lcom/chipsea/code/business/ImageBusiness;->access$100(Lcom/chipsea/code/business/ImageBusiness;)Lcom/chipsea/code/util/CacheUtil;

    move-result-object p1

    iget-object v0, p0, Lcom/chipsea/code/business/ImageBusiness$1;->val$finalUrl:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/chipsea/code/util/CacheUtil;->deleteFile(Ljava/lang/String;)V

    :cond_34
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2

    .line 37
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lcom/chipsea/code/business/ImageBusiness$1;->onPostExecute(Landroid/graphics/Bitmap;)V

    return-void
.end method
