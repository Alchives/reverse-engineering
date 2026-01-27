.class public Lcom/chipsea/code/business/ImageBusiness;
.super Ljava/lang/Object;
.source "ImageBusiness.java"


# instance fields
.field private mCacheUtil:Lcom/chipsea/code/util/CacheUtil;

.field private mHttpsEngine:Lcom/chipsea/code/engine/HttpsEngine;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    invoke-static {p1}, Lcom/chipsea/code/util/CacheUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/CacheUtil;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/code/business/ImageBusiness;->mCacheUtil:Lcom/chipsea/code/util/CacheUtil;

    .line 29
    invoke-static {}, Lcom/chipsea/code/engine/HttpsEngine;->getInstance()Lcom/chipsea/code/engine/HttpsEngine;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/code/business/ImageBusiness;->mHttpsEngine:Lcom/chipsea/code/engine/HttpsEngine;

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/code/business/ImageBusiness;)Lcom/chipsea/code/engine/HttpsEngine;
    .registers 1

    .line 22
    iget-object p0, p0, Lcom/chipsea/code/business/ImageBusiness;->mHttpsEngine:Lcom/chipsea/code/engine/HttpsEngine;

    return-object p0
.end method

.method static synthetic access$100(Lcom/chipsea/code/business/ImageBusiness;)Lcom/chipsea/code/util/CacheUtil;
    .registers 1

    .line 22
    iget-object p0, p0, Lcom/chipsea/code/business/ImageBusiness;->mCacheUtil:Lcom/chipsea/code/util/CacheUtil;

    return-object p0
.end method

.method public static setIcon(Landroid/widget/ImageView;Ljava/lang/String;I)V
    .registers 6

    .line 90
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://api.chips-cloud.com/v3/icon/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/DrawableTypeRequest;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bumptech/glide/DrawableTypeRequest;->asBitmap()Lcom/bumptech/glide/BitmapTypeRequest;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/bumptech/glide/BitmapTypeRequest;->placeholder(I)Lcom/bumptech/glide/BitmapRequestBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bumptech/glide/BitmapRequestBuilder;->centerCrop()Lcom/bumptech/glide/BitmapRequestBuilder;

    move-result-object p1

    new-instance p2, Lcom/chipsea/code/business/ImageBusiness$2;

    invoke-direct {p2, p0}, Lcom/chipsea/code/business/ImageBusiness$2;-><init>(Landroid/widget/ImageView;)V

    invoke-virtual {p1, p2}, Lcom/bumptech/glide/BitmapRequestBuilder;->into(Lcom/bumptech/glide/request/target/Target;)Lcom/bumptech/glide/request/target/Target;

    return-void
.end method

.method public static setProduct(Landroid/widget/ImageView;Ljava/lang/String;I)V
    .registers 6

    .line 69
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://api.chips-cloud.com/v3/logo/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/DrawableTypeRequest;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/bumptech/glide/DrawableTypeRequest;->placeholder(I)Lcom/bumptech/glide/DrawableRequestBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/bumptech/glide/DrawableRequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/Target;

    return-void
.end method


# virtual methods
.method public getImage(Ljava/lang/String;)V
    .registers 4

    const-string v0, "/"

    const-string v1, ""

    .line 33
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 34
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_f

    return-void

    .line 37
    :cond_f
    new-instance v1, Lcom/chipsea/code/business/ImageBusiness$1;

    invoke-direct {v1, p0, p1, v0}, Lcom/chipsea/code/business/ImageBusiness$1;-><init>(Lcom/chipsea/code/business/ImageBusiness;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Void;

    .line 58
    invoke-virtual {v1, p1}, Lcom/chipsea/code/business/ImageBusiness$1;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public setPush(Landroid/widget/ImageView;Ljava/lang/String;I)V
    .registers 7

    .line 80
    invoke-virtual {p1}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://api.chips-cloud.com/v3/article/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/DrawableTypeRequest;

    move-result-object p2

    invoke-virtual {p2, p3}, Lcom/bumptech/glide/DrawableTypeRequest;->placeholder(I)Lcom/bumptech/glide/DrawableRequestBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/bumptech/glide/DrawableRequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/Target;

    return-void
.end method
