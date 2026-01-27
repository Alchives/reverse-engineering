.class Lcom/chipsea/code/util/CacheUtil$FileLastModifSort;
.super Ljava/lang/Object;
.source "CacheUtil.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/code/util/CacheUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FileLastModifSort"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ljava/io/File;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/code/util/CacheUtil;


# direct methods
.method private constructor <init>(Lcom/chipsea/code/util/CacheUtil;)V
    .registers 2

    .line 369
    iput-object p1, p0, Lcom/chipsea/code/util/CacheUtil$FileLastModifSort;->this$0:Lcom/chipsea/code/util/CacheUtil;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/code/util/CacheUtil;Lcom/chipsea/code/util/CacheUtil$1;)V
    .registers 3

    .line 369
    invoke-direct {p0, p1}, Lcom/chipsea/code/util/CacheUtil$FileLastModifSort;-><init>(Lcom/chipsea/code/util/CacheUtil;)V

    return-void
.end method


# virtual methods
.method public compare(Ljava/io/File;Ljava/io/File;)I
    .registers 8

    .line 371
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-lez v4, :cond_e

    const/4 p1, 0x1

    return p1

    .line 373
    :cond_e
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide p1

    cmp-long v2, v0, p1

    if-nez v2, :cond_1c

    const/4 p1, 0x0

    return p1

    :cond_1c
    const/4 p1, -0x1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 369
    check-cast p1, Ljava/io/File;

    check-cast p2, Ljava/io/File;

    invoke-virtual {p0, p1, p2}, Lcom/chipsea/code/util/CacheUtil$FileLastModifSort;->compare(Ljava/io/File;Ljava/io/File;)I

    move-result p1

    return p1
.end method
