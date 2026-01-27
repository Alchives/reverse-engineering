.class public Lcom/chipsea/code/util/RandomNumberGenerator;
.super Ljava/lang/Object;
.source "RandomNumberGenerator.java"


# static fields
.field private static final LENGTH:I = 0x8


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static generateNumber()J
    .registers 9

    const/16 v0, 0xa

    new-array v1, v0, [I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_6
    if-ge v3, v0, :cond_d

    .line 27
    aput v3, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 29
    :cond_d
    new-instance v3, Ljava/util/Random;

    invoke-direct {v3}, Ljava/util/Random;-><init>()V

    const/16 v4, 0x8

    new-array v5, v4, [I

    const/4 v6, 0x0

    :goto_17
    if-ge v6, v4, :cond_2b

    .line 36
    invoke-virtual {v3, v0}, Ljava/util/Random;->nextInt(I)I

    move-result v7

    .line 37
    aget v8, v1, v7

    aput v8, v5, v6

    add-int/lit8 v8, v0, -0x1

    .line 39
    invoke-static {v7, v8, v1}, Lcom/chipsea/code/util/RandomNumberGenerator;->swap(II[I)V

    add-int/lit8 v0, v0, -0x1

    add-int/lit8 v6, v6, 0x1

    goto :goto_17

    :cond_2b
    const-string v0, ""

    :goto_2d
    if-ge v2, v4, :cond_45

    .line 44
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v1, v5, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_2d

    .line 48
    :cond_45
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static generateNumber2()Ljava/lang/String;
    .registers 7

    const/16 v0, 0x8

    new-array v1, v0, [I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_6
    if-ge v3, v0, :cond_27

    .line 64
    new-instance v4, Ljava/util/Random;

    invoke-direct {v4}, Ljava/util/Random;-><init>()V

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Ljava/util/Random;->nextInt(I)I

    move-result v4

    aput v4, v1, v3

    .line 65
    aget v4, v1, v3

    const/4 v5, 0x0

    :goto_18
    if-ge v5, v3, :cond_24

    .line 67
    aget v6, v1, v5

    if-ne v6, v4, :cond_21

    add-int/lit8 v3, v3, -0x1

    goto :goto_24

    :cond_21
    add-int/lit8 v5, v5, 0x1

    goto :goto_18

    :cond_24
    :goto_24
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_27
    const-string v3, ""

    :goto_29
    if-ge v2, v0, :cond_41

    .line 75
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v4, v1, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_29

    :cond_41
    return-object v3
.end method

.method private static swap(II[I)V
    .registers 5

    .line 54
    aget v0, p2, p0

    .line 55
    aget v1, p2, p1

    aput v1, p2, p0

    .line 56
    aput v0, p2, p1

    return-void
.end method
