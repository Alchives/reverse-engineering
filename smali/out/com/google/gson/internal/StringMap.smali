.class public final Lcom/google/gson/internal/StringMap;
.super Ljava/util/AbstractMap;
.source "StringMap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/gson/internal/StringMap$EntrySet;,
        Lcom/google/gson/internal/StringMap$Values;,
        Lcom/google/gson/internal/StringMap$KeySet;,
        Lcom/google/gson/internal/StringMap$LinkedHashIterator;,
        Lcom/google/gson/internal/StringMap$LinkedEntry;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/AbstractMap<",
        "Ljava/lang/String;",
        "TV;>;"
    }
.end annotation


# static fields
.field private static final EMPTY_TABLE:[Ljava/util/Map$Entry;

.field private static final MAXIMUM_CAPACITY:I = 0x40000000

.field private static final MINIMUM_CAPACITY:I = 0x4

.field private static final seed:I


# instance fields
.field private entrySet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "TV;>;>;"
        }
    .end annotation
.end field

.field private header:Lcom/google/gson/internal/StringMap$LinkedEntry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/gson/internal/StringMap$LinkedEntry<",
            "TV;>;"
        }
    .end annotation
.end field

.field private keySet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private size:I

.field private table:[Lcom/google/gson/internal/StringMap$LinkedEntry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lcom/google/gson/internal/StringMap$LinkedEntry<",
            "TV;>;"
        }
    .end annotation
.end field

.field private threshold:I

.field private values:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "TV;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/google/gson/internal/StringMap$LinkedEntry;

    .line 64
    sput-object v0, Lcom/google/gson/internal/StringMap;->EMPTY_TABLE:[Ljava/util/Map$Entry;

    .line 485
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    invoke-virtual {v0}, Ljava/util/Random;->nextInt()I

    move-result v0

    sput v0, Lcom/google/gson/internal/StringMap;->seed:I

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 91
    invoke-direct {p0}, Ljava/util/AbstractMap;-><init>()V

    .line 92
    sget-object v0, Lcom/google/gson/internal/StringMap;->EMPTY_TABLE:[Ljava/util/Map$Entry;

    check-cast v0, [Lcom/google/gson/internal/StringMap$LinkedEntry;

    check-cast v0, [Lcom/google/gson/internal/StringMap$LinkedEntry;

    iput-object v0, p0, Lcom/google/gson/internal/StringMap;->table:[Lcom/google/gson/internal/StringMap$LinkedEntry;

    const/4 v0, -0x1

    .line 93
    iput v0, p0, Lcom/google/gson/internal/StringMap;->threshold:I

    .line 94
    new-instance v0, Lcom/google/gson/internal/StringMap$LinkedEntry;

    invoke-direct {v0}, Lcom/google/gson/internal/StringMap$LinkedEntry;-><init>()V

    iput-object v0, p0, Lcom/google/gson/internal/StringMap;->header:Lcom/google/gson/internal/StringMap$LinkedEntry;

    return-void
.end method

.method static synthetic access$300(Lcom/google/gson/internal/StringMap;)Lcom/google/gson/internal/StringMap$LinkedEntry;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/google/gson/internal/StringMap;->header:Lcom/google/gson/internal/StringMap$LinkedEntry;

    return-object p0
.end method

.method static synthetic access$500(Lcom/google/gson/internal/StringMap;)I
    .registers 1

    .line 38
    iget p0, p0, Lcom/google/gson/internal/StringMap;->size:I

    return p0
.end method

.method static synthetic access$600(Lcom/google/gson/internal/StringMap;Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 3

    .line 38
    invoke-direct {p0, p1, p2}, Lcom/google/gson/internal/StringMap;->removeMapping(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private addNewEntry(Ljava/lang/String;Ljava/lang/Object;II)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "TV;II)V"
        }
    .end annotation

    .line 156
    iget-object v7, p0, Lcom/google/gson/internal/StringMap;->header:Lcom/google/gson/internal/StringMap$LinkedEntry;

    .line 159
    iget-object v8, v7, Lcom/google/gson/internal/StringMap$LinkedEntry;->prv:Lcom/google/gson/internal/StringMap$LinkedEntry;

    .line 160
    new-instance v9, Lcom/google/gson/internal/StringMap$LinkedEntry;

    iget-object v0, p0, Lcom/google/gson/internal/StringMap;->table:[Lcom/google/gson/internal/StringMap$LinkedEntry;

    aget-object v4, v0, p4

    move-object v0, v9

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v5, v7

    move-object v6, v8

    invoke-direct/range {v0 .. v6}, Lcom/google/gson/internal/StringMap$LinkedEntry;-><init>(Ljava/lang/String;Ljava/lang/Object;ILcom/google/gson/internal/StringMap$LinkedEntry;Lcom/google/gson/internal/StringMap$LinkedEntry;Lcom/google/gson/internal/StringMap$LinkedEntry;)V

    .line 162
    iget-object p1, p0, Lcom/google/gson/internal/StringMap;->table:[Lcom/google/gson/internal/StringMap$LinkedEntry;

    iput-object v9, v7, Lcom/google/gson/internal/StringMap$LinkedEntry;->prv:Lcom/google/gson/internal/StringMap$LinkedEntry;

    iput-object v9, v8, Lcom/google/gson/internal/StringMap$LinkedEntry;->nxt:Lcom/google/gson/internal/StringMap$LinkedEntry;

    aput-object v9, p1, p4

    return-void
.end method

.method private doubleCapacity()[Lcom/google/gson/internal/StringMap$LinkedEntry;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[",
            "Lcom/google/gson/internal/StringMap$LinkedEntry<",
            "TV;>;"
        }
    .end annotation

    .line 184
    iget-object v0, p0, Lcom/google/gson/internal/StringMap;->table:[Lcom/google/gson/internal/StringMap$LinkedEntry;

    .line 185
    array-length v1, v0

    const/high16 v2, 0x40000000    # 2.0f

    if-ne v1, v2, :cond_8

    return-object v0

    :cond_8
    mul-int/lit8 v2, v1, 0x2

    .line 190
    invoke-direct {p0, v2}, Lcom/google/gson/internal/StringMap;->makeTable(I)[Lcom/google/gson/internal/StringMap$LinkedEntry;

    move-result-object v2

    .line 191
    iget v3, p0, Lcom/google/gson/internal/StringMap;->size:I

    if-nez v3, :cond_13

    return-object v2

    :cond_13
    const/4 v3, 0x0

    :goto_14
    if-ge v3, v1, :cond_49

    .line 200
    aget-object v4, v0, v3

    if-nez v4, :cond_1b

    goto :goto_46

    .line 204
    :cond_1b
    iget v5, v4, Lcom/google/gson/internal/StringMap$LinkedEntry;->hash:I

    and-int/2addr v5, v1

    or-int v6, v3, v5

    .line 206
    aput-object v4, v2, v6

    .line 207
    iget-object v6, v4, Lcom/google/gson/internal/StringMap$LinkedEntry;->next:Lcom/google/gson/internal/StringMap$LinkedEntry;

    const/4 v7, 0x0

    move-object v8, v7

    move v10, v5

    move-object v5, v4

    move-object v4, v6

    move v6, v10

    :goto_2a
    if-eqz v4, :cond_42

    .line 208
    iget v9, v4, Lcom/google/gson/internal/StringMap$LinkedEntry;->hash:I

    and-int/2addr v9, v1

    if-eq v9, v6, :cond_3c

    if-nez v8, :cond_38

    or-int v6, v3, v9

    .line 211
    aput-object v4, v2, v6

    goto :goto_3a

    .line 213
    :cond_38
    iput-object v4, v8, Lcom/google/gson/internal/StringMap$LinkedEntry;->next:Lcom/google/gson/internal/StringMap$LinkedEntry;

    :goto_3a
    move-object v8, v5

    move v6, v9

    .line 207
    :cond_3c
    iget-object v5, v4, Lcom/google/gson/internal/StringMap$LinkedEntry;->next:Lcom/google/gson/internal/StringMap$LinkedEntry;

    move-object v10, v5

    move-object v5, v4

    move-object v4, v10

    goto :goto_2a

    :cond_42
    if-eqz v8, :cond_46

    .line 220
    iput-object v7, v8, Lcom/google/gson/internal/StringMap$LinkedEntry;->next:Lcom/google/gson/internal/StringMap$LinkedEntry;

    :cond_46
    :goto_46
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    :cond_49
    return-object v2
.end method

.method private getEntry(Ljava/lang/String;)Lcom/google/gson/internal/StringMap$LinkedEntry;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcom/google/gson/internal/StringMap$LinkedEntry<",
            "TV;>;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 119
    :cond_4
    invoke-static {p1}, Lcom/google/gson/internal/StringMap;->hash(Ljava/lang/String;)I

    move-result v1

    .line 120
    iget-object v2, p0, Lcom/google/gson/internal/StringMap;->table:[Lcom/google/gson/internal/StringMap$LinkedEntry;

    .line 121
    array-length v3, v2

    add-int/lit8 v3, v3, -0x1

    and-int/2addr v3, v1

    aget-object v2, v2, v3

    :goto_10
    if-eqz v2, :cond_25

    .line 122
    iget-object v3, v2, Lcom/google/gson/internal/StringMap$LinkedEntry;->key:Ljava/lang/String;

    if-eq v3, p1, :cond_24

    .line 123
    iget v4, v2, Lcom/google/gson/internal/StringMap$LinkedEntry;->hash:I

    if-ne v4, v1, :cond_21

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_21

    goto :goto_24

    .line 121
    :cond_21
    iget-object v2, v2, Lcom/google/gson/internal/StringMap$LinkedEntry;->next:Lcom/google/gson/internal/StringMap$LinkedEntry;

    goto :goto_10

    :cond_24
    :goto_24
    return-object v2

    :cond_25
    return-object v0
.end method

.method private static hash(Ljava/lang/String;)I
    .registers 4

    .line 498
    sget v0, Lcom/google/gson/internal/StringMap;->seed:I

    const/4 v1, 0x0

    .line 499
    :goto_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_17

    .line 500
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    add-int/2addr v0, v2

    add-int/2addr v0, v0

    shl-int/lit8 v0, v0, 0xa

    ushr-int/lit8 v2, v0, 0x6

    xor-int/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_17
    ushr-int/lit8 p0, v0, 0x14

    ushr-int/lit8 v1, v0, 0xc

    xor-int/2addr p0, v1

    xor-int/2addr p0, v0

    ushr-int/lit8 v0, p0, 0x7

    xor-int/2addr v0, p0

    ushr-int/lit8 p0, p0, 0x4

    xor-int/2addr p0, v0

    return p0
.end method

.method private makeTable(I)[Lcom/google/gson/internal/StringMap$LinkedEntry;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)[",
            "Lcom/google/gson/internal/StringMap$LinkedEntry<",
            "TV;>;"
        }
    .end annotation

    .line 171
    new-array v0, p1, [Lcom/google/gson/internal/StringMap$LinkedEntry;

    check-cast v0, [Lcom/google/gson/internal/StringMap$LinkedEntry;

    .line 172
    iput-object v0, p0, Lcom/google/gson/internal/StringMap;->table:[Lcom/google/gson/internal/StringMap$LinkedEntry;

    shr-int/lit8 v1, p1, 0x1

    shr-int/lit8 p1, p1, 0x2

    add-int/2addr v1, p1

    .line 173
    iput v1, p0, Lcom/google/gson/internal/StringMap;->threshold:I

    return-object v0
.end method

.method private removeMapping(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 12

    const/4 v0, 0x0

    if-eqz p1, :cond_4e

    .line 349
    instance-of v1, p1, Ljava/lang/String;

    if-nez v1, :cond_8

    goto :goto_4e

    .line 353
    :cond_8
    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/google/gson/internal/StringMap;->hash(Ljava/lang/String;)I

    move-result v1

    .line 354
    iget-object v2, p0, Lcom/google/gson/internal/StringMap;->table:[Lcom/google/gson/internal/StringMap$LinkedEntry;

    .line 355
    array-length v3, v2

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    and-int/2addr v3, v1

    .line 356
    aget-object v5, v2, v3

    const/4 v6, 0x0

    :goto_18
    if-eqz v5, :cond_4e

    .line 357
    iget v7, v5, Lcom/google/gson/internal/StringMap$LinkedEntry;->hash:I

    if-ne v7, v1, :cond_48

    iget-object v7, v5, Lcom/google/gson/internal/StringMap$LinkedEntry;->key:Ljava/lang/String;

    invoke-virtual {p1, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_48

    .line 358
    iget-object p1, v5, Lcom/google/gson/internal/StringMap$LinkedEntry;->value:Ljava/lang/Object;

    if-nez p2, :cond_2d

    if-eqz p1, :cond_34

    goto :goto_33

    :cond_2d
    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_34

    :goto_33
    return v0

    :cond_34
    if-nez v6, :cond_3b

    .line 362
    iget-object p1, v5, Lcom/google/gson/internal/StringMap$LinkedEntry;->next:Lcom/google/gson/internal/StringMap$LinkedEntry;

    aput-object p1, v2, v3

    goto :goto_3f

    .line 364
    :cond_3b
    iget-object p1, v5, Lcom/google/gson/internal/StringMap$LinkedEntry;->next:Lcom/google/gson/internal/StringMap$LinkedEntry;

    iput-object p1, v6, Lcom/google/gson/internal/StringMap$LinkedEntry;->next:Lcom/google/gson/internal/StringMap$LinkedEntry;

    .line 366
    :goto_3f
    iget p1, p0, Lcom/google/gson/internal/StringMap;->size:I

    sub-int/2addr p1, v4

    iput p1, p0, Lcom/google/gson/internal/StringMap;->size:I

    .line 367
    invoke-direct {p0, v5}, Lcom/google/gson/internal/StringMap;->unlink(Lcom/google/gson/internal/StringMap$LinkedEntry;)V

    return v4

    .line 356
    :cond_48
    iget-object v6, v5, Lcom/google/gson/internal/StringMap$LinkedEntry;->next:Lcom/google/gson/internal/StringMap$LinkedEntry;

    move-object v8, v6

    move-object v6, v5

    move-object v5, v8

    goto :goto_18

    :cond_4e
    :goto_4e
    return v0
.end method

.method private unlink(Lcom/google/gson/internal/StringMap$LinkedEntry;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/gson/internal/StringMap$LinkedEntry<",
            "TV;>;)V"
        }
    .end annotation

    .line 250
    iget-object v0, p1, Lcom/google/gson/internal/StringMap$LinkedEntry;->prv:Lcom/google/gson/internal/StringMap$LinkedEntry;

    iget-object v1, p1, Lcom/google/gson/internal/StringMap$LinkedEntry;->nxt:Lcom/google/gson/internal/StringMap$LinkedEntry;

    iput-object v1, v0, Lcom/google/gson/internal/StringMap$LinkedEntry;->nxt:Lcom/google/gson/internal/StringMap$LinkedEntry;

    .line 251
    iget-object v0, p1, Lcom/google/gson/internal/StringMap$LinkedEntry;->nxt:Lcom/google/gson/internal/StringMap$LinkedEntry;

    iget-object v1, p1, Lcom/google/gson/internal/StringMap$LinkedEntry;->prv:Lcom/google/gson/internal/StringMap$LinkedEntry;

    iput-object v1, v0, Lcom/google/gson/internal/StringMap$LinkedEntry;->prv:Lcom/google/gson/internal/StringMap$LinkedEntry;

    const/4 v0, 0x0

    .line 252
    iput-object v0, p1, Lcom/google/gson/internal/StringMap$LinkedEntry;->prv:Lcom/google/gson/internal/StringMap$LinkedEntry;

    iput-object v0, p1, Lcom/google/gson/internal/StringMap$LinkedEntry;->nxt:Lcom/google/gson/internal/StringMap$LinkedEntry;

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 5

    .line 256
    iget v0, p0, Lcom/google/gson/internal/StringMap;->size:I

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    .line 257
    iget-object v0, p0, Lcom/google/gson/internal/StringMap;->table:[Lcom/google/gson/internal/StringMap$LinkedEntry;

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 258
    iput v0, p0, Lcom/google/gson/internal/StringMap;->size:I

    .line 262
    :cond_d
    iget-object v0, p0, Lcom/google/gson/internal/StringMap;->header:Lcom/google/gson/internal/StringMap$LinkedEntry;

    .line 263
    iget-object v2, v0, Lcom/google/gson/internal/StringMap$LinkedEntry;->nxt:Lcom/google/gson/internal/StringMap$LinkedEntry;

    :goto_11
    if-eq v2, v0, :cond_1b

    .line 264
    iget-object v3, v2, Lcom/google/gson/internal/StringMap$LinkedEntry;->nxt:Lcom/google/gson/internal/StringMap$LinkedEntry;

    .line 265
    iput-object v1, v2, Lcom/google/gson/internal/StringMap$LinkedEntry;->prv:Lcom/google/gson/internal/StringMap$LinkedEntry;

    iput-object v1, v2, Lcom/google/gson/internal/StringMap$LinkedEntry;->nxt:Lcom/google/gson/internal/StringMap$LinkedEntry;

    move-object v2, v3

    goto :goto_11

    .line 269
    :cond_1b
    iput-object v0, v0, Lcom/google/gson/internal/StringMap$LinkedEntry;->prv:Lcom/google/gson/internal/StringMap$LinkedEntry;

    iput-object v0, v0, Lcom/google/gson/internal/StringMap$LinkedEntry;->nxt:Lcom/google/gson/internal/StringMap$LinkedEntry;

    return-void
.end method

.method public containsKey(Ljava/lang/Object;)Z
    .registers 3

    .line 102
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_e

    check-cast p1, Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/google/gson/internal/StringMap;->getEntry(Ljava/lang/String;)Lcom/google/gson/internal/StringMap$LinkedEntry;

    move-result-object p1

    if-eqz p1, :cond_e

    const/4 p1, 0x1

    goto :goto_f

    :cond_e
    const/4 p1, 0x0

    :goto_f
    return p1
.end method

.method public entrySet()Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "TV;>;>;"
        }
    .end annotation

    .line 283
    iget-object v0, p0, Lcom/google/gson/internal/StringMap;->entrySet:Ljava/util/Set;

    if-eqz v0, :cond_5

    goto :goto_d

    .line 284
    :cond_5
    new-instance v0, Lcom/google/gson/internal/StringMap$EntrySet;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/google/gson/internal/StringMap$EntrySet;-><init>(Lcom/google/gson/internal/StringMap;Lcom/google/gson/internal/StringMap$1;)V

    iput-object v0, p0, Lcom/google/gson/internal/StringMap;->entrySet:Ljava/util/Set;

    :goto_d
    return-object v0
.end method

.method public get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    .line 106
    instance-of v0, p1, Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    .line 107
    check-cast p1, Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/google/gson/internal/StringMap;->getEntry(Ljava/lang/String;)Lcom/google/gson/internal/StringMap$LinkedEntry;

    move-result-object p1

    if-eqz p1, :cond_f

    .line 108
    iget-object v1, p1, Lcom/google/gson/internal/StringMap$LinkedEntry;->value:Ljava/lang/Object;

    :cond_f
    return-object v1
.end method

.method public keySet()Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 273
    iget-object v0, p0, Lcom/google/gson/internal/StringMap;->keySet:Ljava/util/Set;

    if-eqz v0, :cond_5

    goto :goto_d

    .line 274
    :cond_5
    new-instance v0, Lcom/google/gson/internal/StringMap$KeySet;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/google/gson/internal/StringMap$KeySet;-><init>(Lcom/google/gson/internal/StringMap;Lcom/google/gson/internal/StringMap$1;)V

    iput-object v0, p0, Lcom/google/gson/internal/StringMap;->keySet:Ljava/util/Set;

    :goto_d
    return-object v0
.end method

.method public bridge synthetic put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 38
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/google/gson/internal/StringMap;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "TV;)TV;"
        }
    .end annotation

    const-string v0, "key == null"

    .line 132
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 135
    invoke-static {p1}, Lcom/google/gson/internal/StringMap;->hash(Ljava/lang/String;)I

    move-result v0

    .line 136
    iget-object v1, p0, Lcom/google/gson/internal/StringMap;->table:[Lcom/google/gson/internal/StringMap$LinkedEntry;

    .line 137
    array-length v2, v1

    add-int/lit8 v2, v2, -0x1

    and-int/2addr v2, v0

    .line 138
    aget-object v1, v1, v2

    :goto_11
    if-eqz v1, :cond_27

    .line 139
    iget v3, v1, Lcom/google/gson/internal/StringMap$LinkedEntry;->hash:I

    if-ne v3, v0, :cond_24

    iget-object v3, v1, Lcom/google/gson/internal/StringMap$LinkedEntry;->key:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_24

    .line 140
    iget-object p1, v1, Lcom/google/gson/internal/StringMap$LinkedEntry;->value:Ljava/lang/Object;

    .line 141
    iput-object p2, v1, Lcom/google/gson/internal/StringMap$LinkedEntry;->value:Ljava/lang/Object;

    return-object p1

    .line 138
    :cond_24
    iget-object v1, v1, Lcom/google/gson/internal/StringMap$LinkedEntry;->next:Lcom/google/gson/internal/StringMap$LinkedEntry;

    goto :goto_11

    .line 147
    :cond_27
    iget v1, p0, Lcom/google/gson/internal/StringMap;->size:I

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lcom/google/gson/internal/StringMap;->size:I

    iget v3, p0, Lcom/google/gson/internal/StringMap;->threshold:I

    if-le v1, v3, :cond_3a

    .line 148
    invoke-direct {p0}, Lcom/google/gson/internal/StringMap;->doubleCapacity()[Lcom/google/gson/internal/StringMap$LinkedEntry;

    move-result-object v1

    .line 149
    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    and-int v2, v0, v1

    .line 151
    :cond_3a
    invoke-direct {p0, p1, p2, v0, v2}, Lcom/google/gson/internal/StringMap;->addNewEntry(Ljava/lang/String;Ljava/lang/Object;II)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public remove(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_43

    .line 227
    instance-of v1, p1, Ljava/lang/String;

    if-nez v1, :cond_8

    goto :goto_43

    .line 230
    :cond_8
    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/google/gson/internal/StringMap;->hash(Ljava/lang/String;)I

    move-result v1

    .line 231
    iget-object v2, p0, Lcom/google/gson/internal/StringMap;->table:[Lcom/google/gson/internal/StringMap$LinkedEntry;

    .line 232
    array-length v3, v2

    add-int/lit8 v3, v3, -0x1

    and-int/2addr v3, v1

    .line 233
    aget-object v4, v2, v3

    move-object v5, v0

    :goto_18
    if-eqz v4, :cond_43

    .line 235
    iget v6, v4, Lcom/google/gson/internal/StringMap$LinkedEntry;->hash:I

    if-ne v6, v1, :cond_3d

    iget-object v6, v4, Lcom/google/gson/internal/StringMap$LinkedEntry;->key:Ljava/lang/String;

    invoke-virtual {p1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3d

    if-nez v5, :cond_2d

    .line 237
    iget-object p1, v4, Lcom/google/gson/internal/StringMap$LinkedEntry;->next:Lcom/google/gson/internal/StringMap$LinkedEntry;

    aput-object p1, v2, v3

    goto :goto_31

    .line 239
    :cond_2d
    iget-object p1, v4, Lcom/google/gson/internal/StringMap$LinkedEntry;->next:Lcom/google/gson/internal/StringMap$LinkedEntry;

    iput-object p1, v5, Lcom/google/gson/internal/StringMap$LinkedEntry;->next:Lcom/google/gson/internal/StringMap$LinkedEntry;

    .line 241
    :goto_31
    iget p1, p0, Lcom/google/gson/internal/StringMap;->size:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/google/gson/internal/StringMap;->size:I

    .line 242
    invoke-direct {p0, v4}, Lcom/google/gson/internal/StringMap;->unlink(Lcom/google/gson/internal/StringMap$LinkedEntry;)V

    .line 243
    iget-object p1, v4, Lcom/google/gson/internal/StringMap$LinkedEntry;->value:Ljava/lang/Object;

    return-object p1

    .line 234
    :cond_3d
    iget-object v5, v4, Lcom/google/gson/internal/StringMap$LinkedEntry;->next:Lcom/google/gson/internal/StringMap$LinkedEntry;

    move-object v7, v5

    move-object v5, v4

    move-object v4, v7

    goto :goto_18

    :cond_43
    :goto_43
    return-object v0
.end method

.method public size()I
    .registers 2

    .line 98
    iget v0, p0, Lcom/google/gson/internal/StringMap;->size:I

    return v0
.end method

.method public values()Ljava/util/Collection;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "TV;>;"
        }
    .end annotation

    .line 278
    iget-object v0, p0, Lcom/google/gson/internal/StringMap;->values:Ljava/util/Collection;

    if-eqz v0, :cond_5

    goto :goto_d

    .line 279
    :cond_5
    new-instance v0, Lcom/google/gson/internal/StringMap$Values;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/google/gson/internal/StringMap$Values;-><init>(Lcom/google/gson/internal/StringMap;Lcom/google/gson/internal/StringMap$1;)V

    iput-object v0, p0, Lcom/google/gson/internal/StringMap;->values:Ljava/util/Collection;

    :goto_d
    return-object v0
.end method
