.class Lcom/chipsea/code/util/CacheUtil$1;
.super Ljava/util/LinkedHashMap;
.source "CacheUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/code/util/CacheUtil;->initMemoryCache(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/LinkedHashMap<",
        "Ljava/lang/String;",
        "Ljava/lang/ref/SoftReference<",
        "Landroid/graphics/Bitmap;",
        ">;>;"
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x53d2c26f372235cdL


# instance fields
.field final synthetic this$0:Lcom/chipsea/code/util/CacheUtil;


# direct methods
.method constructor <init>(Lcom/chipsea/code/util/CacheUtil;IFZ)V
    .registers 5

    .line 59
    iput-object p1, p0, Lcom/chipsea/code/util/CacheUtil$1;->this$0:Lcom/chipsea/code/util/CacheUtil;

    invoke-direct {p0, p2, p3, p4}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    return-void
.end method


# virtual methods
.method protected removeEldestEntry(Ljava/util/Map$Entry;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/ref/SoftReference<",
            "Landroid/graphics/Bitmap;",
            ">;>;)Z"
        }
    .end annotation

    .line 66
    invoke-virtual {p0}, Lcom/chipsea/code/util/CacheUtil$1;->size()I

    move-result p1

    const/16 v0, 0xf

    if-le p1, v0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method
