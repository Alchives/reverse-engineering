.class public final Lcom/fasterxml/jackson/core/io/NumberOutput;
.super Ljava/lang/Object;
.source "NumberOutput.java"


# static fields
.field private static BILLION:I = 0x3b9aca00

.field static final FULL_3:[C

.field static final FULL_TRIPLETS_B:[B

.field static final LEAD_3:[C

.field private static MAX_INT_AS_LONG:J = 0x7fffffffL

.field private static MILLION:I = 0xf4240

.field private static MIN_INT_AS_LONG:J = -0x80000000L

.field private static final NC:C = '\u0000'

.field static final SMALLEST_LONG:Ljava/lang/String;

.field private static TEN_BILLION_L:J = 0x2540be400L

.field private static THOUSAND_L:J = 0x3e8L

.field static final sSmallIntStrs:[Ljava/lang/String;

.field static final sSmallIntStrs2:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 15

    const-wide/high16 v0, -0x8000000000000000L

    .line 15
    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/fasterxml/jackson/core/io/NumberOutput;->SMALLEST_LONG:Ljava/lang/String;

    const/16 v0, 0xfa0

    new-array v1, v0, [C

    .line 17
    sput-object v1, Lcom/fasterxml/jackson/core/io/NumberOutput;->LEAD_3:[C

    new-array v1, v0, [C

    .line 18
    sput-object v1, Lcom/fasterxml/jackson/core/io/NumberOutput;->FULL_3:[C

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_15
    const/16 v4, 0xa

    if-ge v2, v4, :cond_53

    add-int/lit8 v5, v2, 0x30

    int-to-char v5, v5

    if-nez v2, :cond_20

    const/4 v6, 0x0

    goto :goto_21

    :cond_20
    move v6, v5

    :goto_21
    const/4 v7, 0x0

    :goto_22
    if-ge v7, v4, :cond_50

    add-int/lit8 v8, v7, 0x30

    int-to-char v8, v8

    if-nez v2, :cond_2d

    if-nez v7, :cond_2d

    const/4 v9, 0x0

    goto :goto_2e

    :cond_2d
    move v9, v8

    :goto_2e
    const/4 v10, 0x0

    :goto_2f
    if-ge v10, v4, :cond_4d

    add-int/lit8 v11, v10, 0x30

    int-to-char v11, v11

    .line 33
    sget-object v12, Lcom/fasterxml/jackson/core/io/NumberOutput;->LEAD_3:[C

    aput-char v6, v12, v3

    add-int/lit8 v13, v3, 0x1

    .line 34
    aput-char v9, v12, v13

    add-int/lit8 v14, v3, 0x2

    .line 35
    aput-char v11, v12, v14

    .line 36
    sget-object v12, Lcom/fasterxml/jackson/core/io/NumberOutput;->FULL_3:[C

    aput-char v5, v12, v3

    .line 37
    aput-char v8, v12, v13

    .line 38
    aput-char v11, v12, v14

    add-int/lit8 v3, v3, 0x4

    add-int/lit8 v10, v10, 0x1

    goto :goto_2f

    :cond_4d
    add-int/lit8 v7, v7, 0x1

    goto :goto_22

    :cond_50
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    :cond_53
    new-array v2, v0, [B

    .line 45
    sput-object v2, Lcom/fasterxml/jackson/core/io/NumberOutput;->FULL_TRIPLETS_B:[B

    :goto_57
    if-ge v1, v0, :cond_65

    .line 48
    sget-object v2, Lcom/fasterxml/jackson/core/io/NumberOutput;->FULL_TRIPLETS_B:[B

    sget-object v3, Lcom/fasterxml/jackson/core/io/NumberOutput;->FULL_3:[C

    aget-char v3, v3, v1

    int-to-byte v3, v3

    aput-byte v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_57

    :cond_65
    const-string v2, "0"

    const-string v3, "1"

    const-string v4, "2"

    const-string v5, "3"

    const-string v6, "4"

    const-string v7, "5"

    const-string v8, "6"

    const-string v9, "7"

    const-string v10, "8"

    const-string v11, "9"

    const-string v12, "10"

    .line 52
    filled-new-array/range {v2 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/fasterxml/jackson/core/io/NumberOutput;->sSmallIntStrs:[Ljava/lang/String;

    const-string v1, "-1"

    const-string v2, "-2"

    const-string v3, "-3"

    const-string v4, "-4"

    const-string v5, "-5"

    const-string v6, "-6"

    const-string v7, "-7"

    const-string v8, "-8"

    const-string v9, "-9"

    const-string v10, "-10"

    .line 55
    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/fasterxml/jackson/core/io/NumberOutput;->sSmallIntStrs2:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static calcLongStrLength(J)I
    .registers 8

    .line 383
    sget-wide v0, Lcom/fasterxml/jackson/core/io/NumberOutput;->TEN_BILLION_L:J

    const/16 v2, 0xa

    :goto_4
    cmp-long v3, p0, v0

    if-ltz v3, :cond_16

    const/16 v3, 0x13

    if-ne v2, v3, :cond_d

    goto :goto_16

    :cond_d
    add-int/lit8 v2, v2, 0x1

    const/4 v3, 0x3

    shl-long v3, v0, v3

    const/4 v5, 0x1

    shl-long/2addr v0, v5

    add-long/2addr v0, v3

    goto :goto_4

    :cond_16
    :goto_16
    return v2
.end method

.method private static full3(I[BI)I
    .registers 6

    shl-int/lit8 p0, p0, 0x2

    add-int/lit8 v0, p2, 0x1

    .line 369
    sget-object v1, Lcom/fasterxml/jackson/core/io/NumberOutput;->FULL_TRIPLETS_B:[B

    add-int/lit8 v2, p0, 0x1

    aget-byte p0, v1, p0

    aput-byte p0, p1, p2

    add-int/lit8 p0, v0, 0x1

    add-int/lit8 p2, v2, 0x1

    .line 370
    aget-byte v2, v1, v2

    aput-byte v2, p1, v0

    add-int/lit8 v0, p0, 0x1

    .line 371
    aget-byte p2, v1, p2

    aput-byte p2, p1, p0

    return v0
.end method

.method private static full3(I[CI)I
    .registers 6

    shl-int/lit8 p0, p0, 0x2

    add-int/lit8 v0, p2, 0x1

    .line 360
    sget-object v1, Lcom/fasterxml/jackson/core/io/NumberOutput;->FULL_3:[C

    add-int/lit8 v2, p0, 0x1

    aget-char p0, v1, p0

    aput-char p0, p1, p2

    add-int/lit8 p0, v0, 0x1

    add-int/lit8 p2, v2, 0x1

    .line 361
    aget-char v2, v1, v2

    aput-char v2, p1, v0

    add-int/lit8 v0, p0, 0x1

    .line 362
    aget-char p2, v1, p2

    aput-char p2, p1, p0

    return v0
.end method

.method private static leading3(I[BI)I
    .registers 6

    shl-int/lit8 p0, p0, 0x2

    .line 344
    sget-object v0, Lcom/fasterxml/jackson/core/io/NumberOutput;->LEAD_3:[C

    add-int/lit8 v1, p0, 0x1

    aget-char p0, v0, p0

    if-eqz p0, :cond_10

    add-int/lit8 v2, p2, 0x1

    int-to-byte p0, p0

    .line 346
    aput-byte p0, p1, p2

    move p2, v2

    :cond_10
    add-int/lit8 p0, v1, 0x1

    .line 348
    aget-char v1, v0, v1

    if-eqz v1, :cond_1c

    add-int/lit8 v2, p2, 0x1

    int-to-byte v1, v1

    .line 350
    aput-byte v1, p1, p2

    move p2, v2

    :cond_1c
    add-int/lit8 v1, p2, 0x1

    .line 353
    aget-char p0, v0, p0

    int-to-byte p0, p0

    aput-byte p0, p1, p2

    return v1
.end method

.method private static leading3(I[CI)I
    .registers 6

    shl-int/lit8 p0, p0, 0x2

    .line 328
    sget-object v0, Lcom/fasterxml/jackson/core/io/NumberOutput;->LEAD_3:[C

    add-int/lit8 v1, p0, 0x1

    aget-char p0, v0, p0

    if-eqz p0, :cond_f

    add-int/lit8 v2, p2, 0x1

    .line 330
    aput-char p0, p1, p2

    move p2, v2

    :cond_f
    add-int/lit8 p0, v1, 0x1

    .line 332
    aget-char v1, v0, v1

    if-eqz v1, :cond_1a

    add-int/lit8 v2, p2, 0x1

    .line 334
    aput-char v1, p1, p2

    move p2, v2

    :cond_1a
    add-int/lit8 v1, p2, 0x1

    .line 337
    aget-char p0, v0, p0

    aput-char p0, p1, p2

    return v1
.end method

.method public static outputInt(I[BI)I
    .registers 7

    if-gez p0, :cond_14

    const/high16 v0, -0x80000000

    if-ne p0, v0, :cond_c

    int-to-long v0, p0

    .line 133
    invoke-static {v0, v1, p1, p2}, Lcom/fasterxml/jackson/core/io/NumberOutput;->outputLong(J[BI)I

    move-result p0

    return p0

    :cond_c
    add-int/lit8 v0, p2, 0x1

    const/16 v1, 0x2d

    .line 135
    aput-byte v1, p1, p2

    neg-int p0, p0

    move p2, v0

    .line 139
    :cond_14
    sget v0, Lcom/fasterxml/jackson/core/io/NumberOutput;->MILLION:I

    if-ge p0, v0, :cond_3b

    const/16 v0, 0x3e8

    if-ge p0, v0, :cond_2d

    const/16 v0, 0xa

    if-ge p0, v0, :cond_28

    add-int/lit8 v0, p2, 0x1

    add-int/lit8 p0, p0, 0x30

    int-to-byte p0, p0

    .line 142
    aput-byte p0, p1, p2

    goto :goto_3a

    .line 144
    :cond_28
    invoke-static {p0, p1, p2}, Lcom/fasterxml/jackson/core/io/NumberOutput;->leading3(I[BI)I

    move-result v0

    goto :goto_3a

    .line 147
    :cond_2d
    div-int/lit16 v0, p0, 0x3e8

    mul-int/lit16 v1, v0, 0x3e8

    sub-int/2addr p0, v1

    .line 149
    invoke-static {v0, p1, p2}, Lcom/fasterxml/jackson/core/io/NumberOutput;->leading3(I[BI)I

    move-result p2

    .line 150
    invoke-static {p0, p1, p2}, Lcom/fasterxml/jackson/core/io/NumberOutput;->full3(I[BI)I

    move-result v0

    :goto_3a
    return v0

    .line 154
    :cond_3b
    sget v0, Lcom/fasterxml/jackson/core/io/NumberOutput;->BILLION:I

    if-lt p0, v0, :cond_41

    const/4 v1, 0x1

    goto :goto_42

    :cond_41
    const/4 v1, 0x0

    :goto_42
    if-eqz v1, :cond_56

    sub-int/2addr p0, v0

    if-lt p0, v0, :cond_4f

    sub-int/2addr p0, v0

    add-int/lit8 v0, p2, 0x1

    const/16 v2, 0x32

    .line 159
    aput-byte v2, p1, p2

    goto :goto_55

    :cond_4f
    add-int/lit8 v0, p2, 0x1

    const/16 v2, 0x31

    .line 161
    aput-byte v2, p1, p2

    :goto_55
    move p2, v0

    .line 164
    :cond_56
    div-int/lit16 v0, p0, 0x3e8

    mul-int/lit16 v2, v0, 0x3e8

    sub-int/2addr p0, v2

    .line 167
    div-int/lit16 v2, v0, 0x3e8

    mul-int/lit16 v3, v2, 0x3e8

    sub-int/2addr v0, v3

    if-eqz v1, :cond_67

    .line 171
    invoke-static {v2, p1, p2}, Lcom/fasterxml/jackson/core/io/NumberOutput;->full3(I[BI)I

    move-result p2

    goto :goto_6b

    .line 173
    :cond_67
    invoke-static {v2, p1, p2}, Lcom/fasterxml/jackson/core/io/NumberOutput;->leading3(I[BI)I

    move-result p2

    .line 175
    :goto_6b
    invoke-static {v0, p1, p2}, Lcom/fasterxml/jackson/core/io/NumberOutput;->full3(I[BI)I

    move-result p2

    .line 176
    invoke-static {p0, p1, p2}, Lcom/fasterxml/jackson/core/io/NumberOutput;->full3(I[BI)I

    move-result p0

    return p0
.end method

.method public static outputInt(I[CI)I
    .registers 7

    if-gez p0, :cond_14

    const/high16 v0, -0x80000000

    if-ne p0, v0, :cond_c

    int-to-long v0, p0

    .line 75
    invoke-static {v0, v1, p1, p2}, Lcom/fasterxml/jackson/core/io/NumberOutput;->outputLong(J[CI)I

    move-result p0

    return p0

    :cond_c
    add-int/lit8 v0, p2, 0x1

    const/16 v1, 0x2d

    .line 77
    aput-char v1, p1, p2

    neg-int p0, p0

    move p2, v0

    .line 81
    :cond_14
    sget v0, Lcom/fasterxml/jackson/core/io/NumberOutput;->MILLION:I

    if-ge p0, v0, :cond_3b

    const/16 v0, 0x3e8

    if-ge p0, v0, :cond_2d

    const/16 v0, 0xa

    if-ge p0, v0, :cond_28

    add-int/lit8 v0, p2, 0x1

    add-int/lit8 p0, p0, 0x30

    int-to-char p0, p0

    .line 84
    aput-char p0, p1, p2

    goto :goto_3a

    .line 86
    :cond_28
    invoke-static {p0, p1, p2}, Lcom/fasterxml/jackson/core/io/NumberOutput;->leading3(I[CI)I

    move-result v0

    goto :goto_3a

    .line 89
    :cond_2d
    div-int/lit16 v0, p0, 0x3e8

    mul-int/lit16 v1, v0, 0x3e8

    sub-int/2addr p0, v1

    .line 91
    invoke-static {v0, p1, p2}, Lcom/fasterxml/jackson/core/io/NumberOutput;->leading3(I[CI)I

    move-result p2

    .line 92
    invoke-static {p0, p1, p2}, Lcom/fasterxml/jackson/core/io/NumberOutput;->full3(I[CI)I

    move-result v0

    :goto_3a
    return v0

    .line 102
    :cond_3b
    sget v0, Lcom/fasterxml/jackson/core/io/NumberOutput;->BILLION:I

    if-lt p0, v0, :cond_41

    const/4 v1, 0x1

    goto :goto_42

    :cond_41
    const/4 v1, 0x0

    :goto_42
    if-eqz v1, :cond_56

    sub-int/2addr p0, v0

    if-lt p0, v0, :cond_4f

    sub-int/2addr p0, v0

    add-int/lit8 v0, p2, 0x1

    const/16 v2, 0x32

    .line 107
    aput-char v2, p1, p2

    goto :goto_55

    :cond_4f
    add-int/lit8 v0, p2, 0x1

    const/16 v2, 0x31

    .line 109
    aput-char v2, p1, p2

    :goto_55
    move p2, v0

    .line 112
    :cond_56
    div-int/lit16 v0, p0, 0x3e8

    mul-int/lit16 v2, v0, 0x3e8

    sub-int/2addr p0, v2

    .line 115
    div-int/lit16 v2, v0, 0x3e8

    mul-int/lit16 v3, v2, 0x3e8

    sub-int/2addr v0, v3

    if-eqz v1, :cond_67

    .line 120
    invoke-static {v2, p1, p2}, Lcom/fasterxml/jackson/core/io/NumberOutput;->full3(I[CI)I

    move-result p2

    goto :goto_6b

    .line 122
    :cond_67
    invoke-static {v2, p1, p2}, Lcom/fasterxml/jackson/core/io/NumberOutput;->leading3(I[CI)I

    move-result p2

    .line 124
    :goto_6b
    invoke-static {v0, p1, p2}, Lcom/fasterxml/jackson/core/io/NumberOutput;->full3(I[CI)I

    move-result p2

    .line 125
    invoke-static {p0, p1, p2}, Lcom/fasterxml/jackson/core/io/NumberOutput;->full3(I[CI)I

    move-result p0

    return p0
.end method

.method public static outputLong(J[BI)I
    .registers 10

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gez v2, :cond_3a

    .line 240
    sget-wide v0, Lcom/fasterxml/jackson/core/io/NumberOutput;->MIN_INT_AS_LONG:J

    cmp-long v2, p0, v0

    if-lez v2, :cond_12

    long-to-int p1, p0

    .line 241
    invoke-static {p1, p2, p3}, Lcom/fasterxml/jackson/core/io/NumberOutput;->outputInt(I[BI)I

    move-result p0

    return p0

    :cond_12
    const-wide/high16 v0, -0x8000000000000000L

    cmp-long v2, p0, v0

    if-nez v2, :cond_31

    .line 245
    sget-object p0, Lcom/fasterxml/jackson/core/io/NumberOutput;->SMALLEST_LONG:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/4 p1, 0x0

    :goto_1f
    if-ge p1, p0, :cond_30

    add-int/lit8 v0, p3, 0x1

    .line 247
    sget-object v1, Lcom/fasterxml/jackson/core/io/NumberOutput;->SMALLEST_LONG:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    int-to-byte v1, v1

    aput-byte v1, p2, p3

    add-int/lit8 p1, p1, 0x1

    move p3, v0

    goto :goto_1f

    :cond_30
    return p3

    :cond_31
    add-int/lit8 v0, p3, 0x1

    const/16 v1, 0x2d

    .line 251
    aput-byte v1, p2, p3

    neg-long p0, p0

    move p3, v0

    goto :goto_46

    .line 254
    :cond_3a
    sget-wide v0, Lcom/fasterxml/jackson/core/io/NumberOutput;->MAX_INT_AS_LONG:J

    cmp-long v2, p0, v0

    if-gtz v2, :cond_46

    long-to-int p1, p0

    .line 255
    invoke-static {p1, p2, p3}, Lcom/fasterxml/jackson/core/io/NumberOutput;->outputInt(I[BI)I

    move-result p0

    return p0

    .line 259
    :cond_46
    :goto_46
    invoke-static {p0, p1}, Lcom/fasterxml/jackson/core/io/NumberOutput;->calcLongStrLength(J)I

    move-result v0

    add-int/2addr v0, p3

    move v1, v0

    .line 263
    :goto_4c
    sget-wide v2, Lcom/fasterxml/jackson/core/io/NumberOutput;->MAX_INT_AS_LONG:J

    cmp-long v4, p0, v2

    if-lez v4, :cond_61

    add-int/lit8 v1, v1, -0x3

    .line 265
    sget-wide v2, Lcom/fasterxml/jackson/core/io/NumberOutput;->THOUSAND_L:J

    div-long v4, p0, v2

    mul-long v2, v2, v4

    sub-long/2addr p0, v2

    long-to-int p1, p0

    .line 267
    invoke-static {p1, p2, v1}, Lcom/fasterxml/jackson/core/io/NumberOutput;->full3(I[BI)I

    move-wide p0, v4

    goto :goto_4c

    :cond_61
    long-to-int p1, p0

    :goto_62
    const/16 p0, 0x3e8

    if-lt p1, p0, :cond_72

    add-int/lit8 v1, v1, -0x3

    .line 274
    div-int/lit16 p0, p1, 0x3e8

    mul-int/lit16 v2, p0, 0x3e8

    sub-int/2addr p1, v2

    .line 276
    invoke-static {p1, p2, v1}, Lcom/fasterxml/jackson/core/io/NumberOutput;->full3(I[BI)I

    move p1, p0

    goto :goto_62

    .line 279
    :cond_72
    invoke-static {p1, p2, p3}, Lcom/fasterxml/jackson/core/io/NumberOutput;->leading3(I[BI)I

    return v0
.end method

.method public static outputLong(J[CI)I
    .registers 10

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gez v2, :cond_2d

    .line 190
    sget-wide v0, Lcom/fasterxml/jackson/core/io/NumberOutput;->MIN_INT_AS_LONG:J

    cmp-long v2, p0, v0

    if-lez v2, :cond_12

    long-to-int p1, p0

    .line 191
    invoke-static {p1, p2, p3}, Lcom/fasterxml/jackson/core/io/NumberOutput;->outputInt(I[CI)I

    move-result p0

    return p0

    :cond_12
    const-wide/high16 v0, -0x8000000000000000L

    cmp-long v2, p0, v0

    if-nez v2, :cond_24

    .line 195
    sget-object p0, Lcom/fasterxml/jackson/core/io/NumberOutput;->SMALLEST_LONG:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v0, 0x0

    .line 196
    invoke-virtual {p0, v0, p1, p2, p3}, Ljava/lang/String;->getChars(II[CI)V

    add-int/2addr p3, p1

    return p3

    :cond_24
    add-int/lit8 v0, p3, 0x1

    const/16 v1, 0x2d

    .line 199
    aput-char v1, p2, p3

    neg-long p0, p0

    move p3, v0

    goto :goto_39

    .line 202
    :cond_2d
    sget-wide v0, Lcom/fasterxml/jackson/core/io/NumberOutput;->MAX_INT_AS_LONG:J

    cmp-long v2, p0, v0

    if-gtz v2, :cond_39

    long-to-int p1, p0

    .line 203
    invoke-static {p1, p2, p3}, Lcom/fasterxml/jackson/core/io/NumberOutput;->outputInt(I[CI)I

    move-result p0

    return p0

    .line 211
    :cond_39
    :goto_39
    invoke-static {p0, p1}, Lcom/fasterxml/jackson/core/io/NumberOutput;->calcLongStrLength(J)I

    move-result v0

    add-int/2addr v0, p3

    move v1, v0

    .line 215
    :goto_3f
    sget-wide v2, Lcom/fasterxml/jackson/core/io/NumberOutput;->MAX_INT_AS_LONG:J

    cmp-long v4, p0, v2

    if-lez v4, :cond_54

    add-int/lit8 v1, v1, -0x3

    .line 217
    sget-wide v2, Lcom/fasterxml/jackson/core/io/NumberOutput;->THOUSAND_L:J

    div-long v4, p0, v2

    mul-long v2, v2, v4

    sub-long/2addr p0, v2

    long-to-int p1, p0

    .line 219
    invoke-static {p1, p2, v1}, Lcom/fasterxml/jackson/core/io/NumberOutput;->full3(I[CI)I

    move-wide p0, v4

    goto :goto_3f

    :cond_54
    long-to-int p1, p0

    :goto_55
    const/16 p0, 0x3e8

    if-lt p1, p0, :cond_65

    add-int/lit8 v1, v1, -0x3

    .line 226
    div-int/lit16 p0, p1, 0x3e8

    mul-int/lit16 v2, p0, 0x3e8

    sub-int/2addr p1, v2

    .line 228
    invoke-static {p1, p2, v1}, Lcom/fasterxml/jackson/core/io/NumberOutput;->full3(I[CI)I

    move p1, p0

    goto :goto_55

    .line 232
    :cond_65
    invoke-static {p1, p2, p3}, Lcom/fasterxml/jackson/core/io/NumberOutput;->leading3(I[CI)I

    return v0
.end method

.method public static toString(D)Ljava/lang/String;
    .registers 2

    .line 316
    invoke-static {p0, p1}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toString(I)Ljava/lang/String;
    .registers 4

    .line 296
    sget-object v0, Lcom/fasterxml/jackson/core/io/NumberOutput;->sSmallIntStrs:[Ljava/lang/String;

    array-length v1, v0

    if-ge p0, v1, :cond_15

    if-ltz p0, :cond_a

    .line 298
    aget-object p0, v0, p0

    return-object p0

    :cond_a
    neg-int v0, p0

    add-int/lit8 v0, v0, -0x1

    .line 301
    sget-object v1, Lcom/fasterxml/jackson/core/io/NumberOutput;->sSmallIntStrs2:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_15

    .line 302
    aget-object p0, v1, v0

    return-object p0

    .line 305
    :cond_15
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toString(J)Ljava/lang/String;
    .registers 5

    const-wide/32 v0, 0x7fffffff

    cmp-long v2, p0, v0

    if-gtz v2, :cond_14

    const-wide/32 v0, -0x80000000

    cmp-long v2, p0, v0

    if-ltz v2, :cond_14

    long-to-int p1, p0

    .line 310
    invoke-static {p1}, Lcom/fasterxml/jackson/core/io/NumberOutput;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 312
    :cond_14
    invoke-static {p0, p1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
