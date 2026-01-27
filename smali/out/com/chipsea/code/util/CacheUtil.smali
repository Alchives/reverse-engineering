.class public Lcom/chipsea/code/util/CacheUtil;
.super Ljava/lang/Object;
.source "CacheUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/code/util/CacheUtil$FileLastModifSort;
    }
.end annotation


# static fields
.field private static final CACHE_SIZE:I = 0xa

.field private static final FREE_SD_SPACE_NEEDED_TO_CACHE:I = 0xa

.field private static final MB:I = 0x100000

.field private static final SOFT_CACHE_SIZE:I = 0xf

.field private static final WHOLESALE_CONV:Ljava/lang/String; = ".cach"

.field private static instance:Lcom/chipsea/code/util/CacheUtil;

.field private static mLruCache:Landroidx/collection/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static mSoftCache:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/ref/SoftReference<",
            "Landroid/graphics/Bitmap;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    invoke-direct {p0, p1}, Lcom/chipsea/code/util/CacheUtil;->initMemoryCache(Landroid/content/Context;)V

    .line 44
    invoke-direct {p0}, Lcom/chipsea/code/util/CacheUtil;->initFileCache()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/LinkedHashMap;
    .registers 1

    .line 22
    sget-object v0, Lcom/chipsea/code/util/CacheUtil;->mSoftCache:Ljava/util/LinkedHashMap;

    return-object v0
.end method

.method private convertUrlToFileName(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, "/"

    .line 354
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 355
    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    aget-object p1, p1, v0

    return-object p1
.end method

.method private freeSpaceOnSd()I
    .registers 6

    .line 342
    new-instance v0, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    .line 343
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 345
    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBlocks()I

    move-result v1

    int-to-double v1, v1

    .line 346
    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockSize()I

    move-result v0

    int-to-double v3, v0

    mul-double v1, v1, v3

    const-wide/high16 v3, 0x4130000000000000L    # 1048576.0

    div-double/2addr v1, v3

    double-to-int v0, v1

    return v0
.end method

.method private getDirectory()Ljava/lang/String;
    .registers 2

    const-string v0, "/leaone/icon/"

    .line 362
    invoke-static {v0}, Lcom/chipsea/code/util/FileUtil;->createSDDir(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/CacheUtil;
    .registers 2

    .line 48
    sget-object v0, Lcom/chipsea/code/util/CacheUtil;->instance:Lcom/chipsea/code/util/CacheUtil;

    if-nez v0, :cond_9

    .line 49
    new-instance v0, Lcom/chipsea/code/util/CacheUtil;

    invoke-direct {v0, p0}, Lcom/chipsea/code/util/CacheUtil;-><init>(Landroid/content/Context;)V

    :cond_9
    return-object v0
.end method

.method private initFileCache()V
    .registers 2

    .line 196
    invoke-direct {p0}, Lcom/chipsea/code/util/CacheUtil;->getDirectory()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chipsea/code/util/CacheUtil;->removeCache(Ljava/lang/String;)Z

    return-void
.end method

.method private initMemoryCache(Landroid/content/Context;)V
    .registers 6

    .line 56
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v0

    const-wide/32 v2, 0x100000

    div-long/2addr v0, v2

    long-to-int p1, v0

    .line 57
    div-int/lit8 p1, p1, 0x8

    .line 58
    new-instance v0, Lcom/chipsea/code/util/CacheUtil$1;

    const/16 v1, 0xf

    const/high16 v2, 0x3f400000    # 0.75f

    const/4 v3, 0x1

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/chipsea/code/util/CacheUtil$1;-><init>(Lcom/chipsea/code/util/CacheUtil;IFZ)V

    sput-object v0, Lcom/chipsea/code/util/CacheUtil;->mSoftCache:Ljava/util/LinkedHashMap;

    .line 73
    sget-object v0, Lcom/chipsea/code/util/CacheUtil;->mLruCache:Landroidx/collection/LruCache;

    if-eqz v0, :cond_20

    goto :goto_27

    .line 75
    :cond_20
    new-instance v0, Lcom/chipsea/code/util/CacheUtil$2;

    invoke-direct {v0, p0, p1}, Lcom/chipsea/code/util/CacheUtil$2;-><init>(Lcom/chipsea/code/util/CacheUtil;I)V

    sput-object v0, Lcom/chipsea/code/util/CacheUtil;->mLruCache:Landroidx/collection/LruCache;

    :goto_27
    return-void
.end method

.method private removeCache(Ljava/lang/String;)Z
    .registers 12

    .line 270
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 271
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    const/4 v0, 0x1

    if-nez p1, :cond_d

    return v0

    .line 275
    :cond_d
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v1

    const-string v2, "mounted"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1b

    return v2

    :cond_1b
    const/4 v1, 0x0

    const/4 v3, 0x0

    .line 281
    :goto_1d
    array-length v4, p1

    const-string v5, ".cach"

    if-ge v1, v4, :cond_3a

    .line 282
    aget-object v4, p1, v1

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_37

    int-to-long v3, v3

    .line 283
    aget-object v5, p1, v1

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v5

    add-long/2addr v3, v5

    long-to-int v3, v3

    :cond_37
    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    :cond_3a
    const/high16 v1, 0xa00000

    const/16 v4, 0xa

    if-gt v3, v1, :cond_46

    .line 288
    invoke-direct {p0}, Lcom/chipsea/code/util/CacheUtil;->freeSpaceOnSd()I

    move-result v1

    if-le v4, v1, :cond_73

    :cond_46
    const-wide v6, 0x3fd999999999999aL    # 0.4

    .line 289
    array-length v1, p1

    int-to-double v8, v1

    mul-double v8, v8, v6

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    add-double/2addr v8, v6

    double-to-int v1, v8

    .line 290
    new-instance v3, Lcom/chipsea/code/util/CacheUtil$FileLastModifSort;

    const/4 v6, 0x0

    invoke-direct {v3, p0, v6}, Lcom/chipsea/code/util/CacheUtil$FileLastModifSort;-><init>(Lcom/chipsea/code/util/CacheUtil;Lcom/chipsea/code/util/CacheUtil$1;)V

    invoke-static {p1, v3}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    const/4 v3, 0x0

    :goto_5d
    if-ge v3, v1, :cond_73

    .line 292
    aget-object v6, p1, v3

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_70

    .line 293
    aget-object v6, p1, v3

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    :cond_70
    add-int/lit8 v3, v3, 0x1

    goto :goto_5d

    .line 298
    :cond_73
    invoke-direct {p0}, Lcom/chipsea/code/util/CacheUtil;->freeSpaceOnSd()I

    move-result p1

    if-gt p1, v4, :cond_7a

    return v2

    :cond_7a
    return v0
.end method


# virtual methods
.method public addBitmapToMemoryCache(Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .registers 5

    .line 167
    sget-object v0, Lcom/chipsea/code/util/CacheUtil;->mLruCache:Landroidx/collection/LruCache;

    invoke-virtual {v0, p1}, Landroidx/collection/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_19

    if-eqz p1, :cond_3f

    if-eqz p2, :cond_3f

    .line 169
    sget-object v0, Lcom/chipsea/code/util/CacheUtil;->mLruCache:Landroidx/collection/LruCache;

    monitor-enter v0

    .line 170
    :try_start_f
    sget-object v1, Lcom/chipsea/code/util/CacheUtil;->mLruCache:Landroidx/collection/LruCache;

    invoke-virtual {v1, p1, p2}, Landroidx/collection/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    monitor-exit v0

    goto :goto_3f

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_f .. :try_end_18} :catchall_16

    throw p1

    .line 174
    :cond_19
    sget-object v0, Lcom/chipsea/code/util/CacheUtil;->mLruCache:Landroidx/collection/LruCache;

    invoke-virtual {v0, p1}, Landroidx/collection/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result v1

    if-eq v0, v1, :cond_38

    .line 175
    sget-object v0, Lcom/chipsea/code/util/CacheUtil;->mLruCache:Landroidx/collection/LruCache;

    monitor-enter v0

    .line 176
    :try_start_2e
    sget-object v1, Lcom/chipsea/code/util/CacheUtil;->mLruCache:Landroidx/collection/LruCache;

    invoke-virtual {v1, p1, p2}, Landroidx/collection/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    monitor-exit v0

    goto :goto_38

    :catchall_35
    move-exception p1

    monitor-exit v0
    :try_end_37
    .catchall {:try_start_2e .. :try_end_37} :catchall_35

    throw p1

    :cond_38
    :goto_38
    const-string p1, "CacheUtils"

    const-string p2, "the res is aready exits"

    .line 179
    invoke-static {p1, p2}, Lcom/chipsea/code/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3f
    :goto_3f
    return-void
.end method

.method public clearCache()V
    .registers 4

    .line 98
    sget-object v0, Lcom/chipsea/code/util/CacheUtil;->mLruCache:Landroidx/collection/LruCache;

    if-eqz v0, :cond_4c

    .line 99
    invoke-virtual {v0}, Landroidx/collection/LruCache;->size()I

    move-result v0

    if-lez v0, :cond_49

    .line 100
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mMemoryCache.size() "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/chipsea/code/util/CacheUtil;->mLruCache:Landroidx/collection/LruCache;

    .line 101
    invoke-virtual {v1}, Landroidx/collection/LruCache;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CacheUtils"

    .line 100
    invoke-static {v1, v0}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    sget-object v0, Lcom/chipsea/code/util/CacheUtil;->mLruCache:Landroidx/collection/LruCache;

    invoke-virtual {v0}, Landroidx/collection/LruCache;->evictAll()V

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mMemoryCache.size()"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/chipsea/code/util/CacheUtil;->mLruCache:Landroidx/collection/LruCache;

    .line 104
    invoke-virtual {v2}, Landroidx/collection/LruCache;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 103
    invoke-static {v1, v0}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_49
    const/4 v0, 0x0

    .line 106
    sput-object v0, Lcom/chipsea/code/util/CacheUtil;->mLruCache:Landroidx/collection/LruCache;

    :cond_4c
    return-void
.end method

.method public clearFile(Ljava/lang/String;)V
    .registers 5

    .line 317
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 318
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    const/4 v1, 0x0

    .line 319
    :goto_a
    array-length v2, p1

    if-ge v1, v2, :cond_25

    .line 321
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 322
    aget-object v2, p1, v1

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/chipsea/code/util/CacheUtil;->clearFile(Ljava/lang/String;)V

    goto :goto_22

    .line 324
    :cond_1d
    aget-object v2, p1, v1

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :goto_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_25
    return-void
.end method

.method public deleteFile(Ljava/lang/String;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    .line 308
    :cond_3
    invoke-direct {p0, p1}, Lcom/chipsea/code/util/CacheUtil;->convertUrlToFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 309
    invoke-direct {p0}, Lcom/chipsea/code/util/CacheUtil;->getDirectory()Ljava/lang/String;

    move-result-object v0

    .line 310
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 311
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_30

    .line 312
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_30
    return-void
.end method

.method public getBitmapFromMemCache(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 134
    :cond_4
    sget-object v1, Lcom/chipsea/code/util/CacheUtil;->mLruCache:Landroidx/collection/LruCache;

    monitor-enter v1

    .line 135
    :try_start_7
    sget-object v2, Lcom/chipsea/code/util/CacheUtil;->mLruCache:Landroidx/collection/LruCache;

    invoke-virtual {v2, p1}, Landroidx/collection/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    if-eqz v2, :cond_24

    .line 138
    sget-object v0, Lcom/chipsea/code/util/CacheUtil;->mLruCache:Landroidx/collection/LruCache;

    invoke-virtual {v0, p1}, Landroidx/collection/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    sget-object v0, Lcom/chipsea/code/util/CacheUtil;->mLruCache:Landroidx/collection/LruCache;

    invoke-virtual {v0, p1, v2}, Landroidx/collection/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "getBitmapFromMemCache"

    const-string v0, "mLruCache"

    .line 140
    invoke-static {p1, v0}, Lcom/chipsea/code/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    monitor-exit v1

    return-object v2

    .line 143
    :cond_24
    monitor-exit v1
    :try_end_25
    .catchall {:try_start_7 .. :try_end_25} :catchall_57

    .line 145
    sget-object v2, Lcom/chipsea/code/util/CacheUtil;->mSoftCache:Ljava/util/LinkedHashMap;

    monitor-enter v2

    .line 146
    :try_start_28
    sget-object v1, Lcom/chipsea/code/util/CacheUtil;->mSoftCache:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/SoftReference;

    if-eqz v1, :cond_52

    .line 148
    invoke-virtual {v1}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_4d

    .line 151
    sget-object v0, Lcom/chipsea/code/util/CacheUtil;->mLruCache:Landroidx/collection/LruCache;

    invoke-virtual {v0, p1, v1}, Landroidx/collection/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    sget-object v0, Lcom/chipsea/code/util/CacheUtil;->mSoftCache:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "getBitmapFromMemCache"

    const-string v0, "mSoftCache"

    .line 153
    invoke-static {p1, v0}, Lcom/chipsea/code/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    monitor-exit v2

    return-object v1

    .line 156
    :cond_4d
    sget-object v1, Lcom/chipsea/code/util/CacheUtil;->mSoftCache:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 159
    :cond_52
    monitor-exit v2

    return-object v0

    :catchall_54
    move-exception p1

    monitor-exit v2
    :try_end_56
    .catchall {:try_start_28 .. :try_end_56} :catchall_54

    throw p1

    :catchall_57
    move-exception p1

    .line 143
    :try_start_58
    monitor-exit v1
    :try_end_59
    .catchall {:try_start_58 .. :try_end_59} :catchall_57

    throw p1
.end method

.method public getImageFromFile(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 4

    .line 238
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/chipsea/code/util/FileUtil;->PATH_ICON_PATH:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/chipsea/code/util/CacheUtil;->convertUrlToFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 239
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 241
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_30

    .line 253
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_2c

    .line 255
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    goto :goto_30

    .line 257
    :cond_2c
    invoke-virtual {p0, p1}, Lcom/chipsea/code/util/CacheUtil;->updateFileTime(Ljava/lang/String;)V

    return-object v1

    :cond_30
    :goto_30
    const/4 p1, 0x0

    return-object p1
.end method

.method public declared-synchronized removeImageCache(Ljava/lang/String;)V
    .registers 3

    monitor-enter p0

    if-eqz p1, :cond_16

    .line 117
    :try_start_3
    sget-object v0, Lcom/chipsea/code/util/CacheUtil;->mLruCache:Landroidx/collection/LruCache;

    if-eqz v0, :cond_16

    .line 118
    invoke-virtual {v0, p1}, Landroidx/collection/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    if-eqz p1, :cond_16

    .line 120
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_13

    goto :goto_16

    :catchall_13
    move-exception p1

    monitor-exit p0

    throw p1

    .line 123
    :cond_16
    :goto_16
    monitor-exit p0

    return-void
.end method

.method public saveBitmapToFileCache(Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .registers 7

    const-string v0, "ImageFileCache"

    if-nez p2, :cond_5

    return-void

    :cond_5
    const/16 v1, 0xa

    .line 207
    invoke-direct {p0}, Lcom/chipsea/code/util/CacheUtil;->freeSpaceOnSd()I

    move-result v2

    if-le v1, v2, :cond_e

    return-void

    .line 211
    :cond_e
    invoke-direct {p0, p1}, Lcom/chipsea/code/util/CacheUtil;->convertUrlToFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 212
    invoke-direct {p0}, Lcom/chipsea/code/util/CacheUtil;->getDirectory()Ljava/lang/String;

    move-result-object v1

    .line 213
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 214
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_24

    .line 215
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 216
    :cond_24
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 218
    :try_start_40
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_49

    .line 219
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 221
    :cond_49
    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z

    .line 222
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 223
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x64

    invoke-virtual {p2, v1, v2, p1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 224
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 225
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_5e
    .catch Ljava/io/FileNotFoundException; {:try_start_40 .. :try_end_5e} :catch_65
    .catch Ljava/io/IOException; {:try_start_40 .. :try_end_5e} :catch_5f

    goto :goto_6a

    :catch_5f
    const-string p1, "IOException"

    .line 229
    invoke-static {v0, p1}, Lcom/chipsea/code/util/LogUtil;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6a

    :catch_65
    const-string p1, "FileNotFoundException"

    .line 227
    invoke-static {v0, p1}, Lcom/chipsea/code/util/LogUtil;->w(Ljava/lang/String;Ljava/lang/String;)V

    :goto_6a
    return-void
.end method

.method public updateFileTime(Ljava/lang/String;)V
    .registers 5

    .line 333
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 334
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 335
    invoke-virtual {v0, v1, v2}, Ljava/io/File;->setLastModified(J)Z

    return-void
.end method
