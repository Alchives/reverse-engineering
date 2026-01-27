.class public Lcom/chipsea/view/gif/GifHeaderParser;
.super Ljava/lang/Object;
.source "GifHeaderParser.java"


# static fields
.field static final DEFAULT_FRAME_DELAY:I = 0xa

.field private static final MAX_BLOCK_SIZE:I = 0x100

.field static final MIN_FRAME_DELAY:I = 0x2

.field public static final TAG:Ljava/lang/String; = "GifHeaderParser"


# instance fields
.field private final block:[B

.field private blockSize:I

.field private header:Lcom/chipsea/view/gif/GifHeader;

.field private rawData:Ljava/nio/ByteBuffer;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x100

    new-array v0, v0, [B

    .line 43
    iput-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->block:[B

    const/4 v0, 0x0

    .line 47
    iput v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->blockSize:I

    return-void
.end method

.method private err()Z
    .registers 2

    .line 418
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget v0, v0, Lcom/chipsea/view/gif/GifHeader;->status:I

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private read()I
    .registers 3

    .line 402
    :try_start_0
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6} :catch_9

    and-int/lit16 v0, v0, 0xff

    goto :goto_f

    .line 404
    :catch_9
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    const/4 v1, 0x1

    iput v1, v0, Lcom/chipsea/view/gif/GifHeader;->status:I

    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method private readBitmap()V
    .registers 9

    .line 220
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget-object v0, v0, Lcom/chipsea/view/gif/GifHeader;->currentFrame:Lcom/chipsea/view/gif/GifFrame;

    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->readShort()I

    move-result v1

    iput v1, v0, Lcom/chipsea/view/gif/GifFrame;->ix:I

    .line 221
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget-object v0, v0, Lcom/chipsea/view/gif/GifHeader;->currentFrame:Lcom/chipsea/view/gif/GifFrame;

    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->readShort()I

    move-result v1

    iput v1, v0, Lcom/chipsea/view/gif/GifFrame;->iy:I

    .line 222
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget-object v0, v0, Lcom/chipsea/view/gif/GifHeader;->currentFrame:Lcom/chipsea/view/gif/GifFrame;

    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->readShort()I

    move-result v1

    iput v1, v0, Lcom/chipsea/view/gif/GifFrame;->iw:I

    .line 223
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget-object v0, v0, Lcom/chipsea/view/gif/GifHeader;->currentFrame:Lcom/chipsea/view/gif/GifFrame;

    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->readShort()I

    move-result v1

    iput v1, v0, Lcom/chipsea/view/gif/GifFrame;->ih:I

    .line 225
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->read()I

    move-result v0

    and-int/lit16 v1, v0, 0x80

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_34

    const/4 v1, 0x1

    goto :goto_35

    :cond_34
    const/4 v1, 0x0

    :goto_35
    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    and-int/lit8 v6, v0, 0x7

    add-int/2addr v6, v3

    int-to-double v6, v6

    .line 228
    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    double-to-int v4, v4

    .line 232
    iget-object v5, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget-object v5, v5, Lcom/chipsea/view/gif/GifHeader;->currentFrame:Lcom/chipsea/view/gif/GifFrame;

    and-int/lit8 v0, v0, 0x40

    if-eqz v0, :cond_49

    const/4 v2, 0x1

    :cond_49
    iput-boolean v2, v5, Lcom/chipsea/view/gif/GifFrame;->interlace:Z

    if-eqz v1, :cond_58

    .line 235
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget-object v0, v0, Lcom/chipsea/view/gif/GifHeader;->currentFrame:Lcom/chipsea/view/gif/GifFrame;

    invoke-direct {p0, v4}, Lcom/chipsea/view/gif/GifHeaderParser;->readColorTable(I)[I

    move-result-object v1

    iput-object v1, v0, Lcom/chipsea/view/gif/GifFrame;->lct:[I

    goto :goto_5f

    .line 238
    :cond_58
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget-object v0, v0, Lcom/chipsea/view/gif/GifHeader;->currentFrame:Lcom/chipsea/view/gif/GifFrame;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/chipsea/view/gif/GifFrame;->lct:[I

    .line 242
    :goto_5f
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget-object v0, v0, Lcom/chipsea/view/gif/GifHeader;->currentFrame:Lcom/chipsea/view/gif/GifFrame;

    iget-object v1, p0, Lcom/chipsea/view/gif/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    iput v1, v0, Lcom/chipsea/view/gif/GifFrame;->bufferFrameStart:I

    .line 245
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->skipImageData()V

    .line 247
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->err()Z

    move-result v0

    if-eqz v0, :cond_75

    return-void

    .line 251
    :cond_75
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget v1, v0, Lcom/chipsea/view/gif/GifHeader;->frameCount:I

    add-int/2addr v1, v3

    iput v1, v0, Lcom/chipsea/view/gif/GifHeader;->frameCount:I

    .line 253
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget-object v0, v0, Lcom/chipsea/view/gif/GifHeader;->frames:Ljava/util/List;

    iget-object v1, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget-object v1, v1, Lcom/chipsea/view/gif/GifHeader;->currentFrame:Lcom/chipsea/view/gif/GifFrame;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private readBlock()I
    .registers 7

    .line 374
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->read()I

    move-result v0

    iput v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->blockSize:I

    const/4 v1, 0x0

    if-lez v0, :cond_53

    const/4 v0, 0x0

    .line 379
    :goto_a
    :try_start_a
    iget v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->blockSize:I

    if-ge v1, v0, :cond_53

    sub-int/2addr v0, v1

    .line 381
    iget-object v2, p0, Lcom/chipsea/view/gif/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;

    iget-object v3, p0, Lcom/chipsea/view/gif/GifHeaderParser;->block:[B

    invoke-virtual {v2, v3, v1, v0}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_16} :catch_18

    add-int/2addr v1, v0

    goto :goto_a

    :catch_18
    move-exception v2

    const/4 v3, 0x3

    const-string v4, "GifHeaderParser"

    .line 386
    invoke-static {v4, v3}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_4e

    .line 387
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error Reading Block n: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " count: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " blockSize: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lcom/chipsea/view/gif/GifHeaderParser;->blockSize:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 390
    :cond_4e
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    const/4 v2, 0x1

    iput v2, v0, Lcom/chipsea/view/gif/GifHeader;->status:I

    :cond_53
    return v1
.end method

.method private readColorTable(I)[I
    .registers 11

    mul-int/lit8 v0, p1, 0x3

    .line 321
    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 324
    :try_start_5
    iget-object v2, p0, Lcom/chipsea/view/gif/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    const/16 v2, 0x100

    new-array v1, v2, [I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_10
    if-ge v2, p1, :cond_48

    add-int/lit8 v4, v3, 0x1

    .line 332
    aget-byte v3, v0, v3

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v5, v4, 0x1

    .line 333
    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v6, v5, 0x1

    .line 334
    aget-byte v5, v0, v5

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v7, v2, 0x1

    const/high16 v8, -0x1000000

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v3, v8

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v3, v4

    or-int/2addr v3, v5

    .line 335
    aput v3, v1, v2
    :try_end_31
    .catch Ljava/nio/BufferUnderflowException; {:try_start_5 .. :try_end_31} :catch_34

    move v3, v6

    move v2, v7

    goto :goto_10

    :catch_34
    move-exception p1

    const-string v0, "GifHeaderParser"

    const/4 v2, 0x3

    .line 338
    invoke-static {v0, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_43

    const-string v2, "Format Error Reading Color Table"

    .line 339
    invoke-static {v0, v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 341
    :cond_43
    iget-object p1, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    const/4 v0, 0x1

    iput v0, p1, Lcom/chipsea/view/gif/GifHeader;->status:I

    :cond_48
    return-object v1
.end method

.method private readContents()V
    .registers 2

    const v0, 0x7fffffff

    .line 114
    invoke-direct {p0, v0}, Lcom/chipsea/view/gif/GifHeaderParser;->readContents(I)V

    return-void
.end method

.method private readContents(I)V
    .registers 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    if-nez v1, :cond_9d

    .line 123
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->err()Z

    move-result v2

    if-nez v2, :cond_9d

    iget-object v2, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget v2, v2, Lcom/chipsea/view/gif/GifHeader;->frameCount:I

    if-gt v2, p1, :cond_9d

    .line 124
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->read()I

    move-result v2

    const/16 v3, 0x21

    const/4 v4, 0x1

    if-eq v2, v3, :cond_3b

    const/16 v3, 0x2c

    if-eq v2, v3, :cond_28

    const/16 v3, 0x3b

    if-eq v2, v3, :cond_26

    .line 182
    iget-object v2, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iput v4, v2, Lcom/chipsea/view/gif/GifHeader;->status:I

    goto :goto_2

    :cond_26
    const/4 v1, 0x1

    goto :goto_2

    .line 133
    :cond_28
    iget-object v2, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget-object v2, v2, Lcom/chipsea/view/gif/GifHeader;->currentFrame:Lcom/chipsea/view/gif/GifFrame;

    if-nez v2, :cond_37

    .line 134
    iget-object v2, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    new-instance v3, Lcom/chipsea/view/gif/GifFrame;

    invoke-direct {v3}, Lcom/chipsea/view/gif/GifFrame;-><init>()V

    iput-object v3, v2, Lcom/chipsea/view/gif/GifHeader;->currentFrame:Lcom/chipsea/view/gif/GifFrame;

    .line 136
    :cond_37
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->readBitmap()V

    goto :goto_2

    .line 140
    :cond_3b
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->read()I

    move-result v2

    if-eq v2, v4, :cond_98

    const/16 v3, 0xf9

    if-eq v2, v3, :cond_8a

    const/16 v3, 0xfe

    if-eq v2, v3, :cond_85

    const/16 v3, 0xff

    if-eq v2, v3, :cond_51

    .line 172
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->skip()V

    goto :goto_2

    .line 150
    :cond_51
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->readBlock()I

    const-string v2, ""

    const/4 v3, 0x0

    :goto_57
    const/16 v4, 0xb

    if-ge v3, v4, :cond_74

    .line 153
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Lcom/chipsea/view/gif/GifHeaderParser;->block:[B

    aget-byte v4, v4, v3

    int-to-char v4, v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v3, v3, 0x1

    goto :goto_57

    :cond_74
    const-string v3, "NETSCAPE2.0"

    .line 155
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_80

    .line 156
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->readNetscapeExt()V

    goto :goto_2

    .line 159
    :cond_80
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->skip()V

    goto/16 :goto_2

    .line 164
    :cond_85
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->skip()V

    goto/16 :goto_2

    .line 145
    :cond_8a
    iget-object v2, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    new-instance v3, Lcom/chipsea/view/gif/GifFrame;

    invoke-direct {v3}, Lcom/chipsea/view/gif/GifFrame;-><init>()V

    iput-object v3, v2, Lcom/chipsea/view/gif/GifHeader;->currentFrame:Lcom/chipsea/view/gif/GifFrame;

    .line 146
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->readGraphicControlExt()V

    goto/16 :goto_2

    .line 168
    :cond_98
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->skip()V

    goto/16 :goto_2

    :cond_9d
    return-void
.end method

.method private readGraphicControlExt()V
    .registers 5

    .line 192
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->read()I

    .line 194
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->read()I

    move-result v0

    .line 196
    iget-object v1, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget-object v1, v1, Lcom/chipsea/view/gif/GifHeader;->currentFrame:Lcom/chipsea/view/gif/GifFrame;

    and-int/lit8 v2, v0, 0x1c

    const/4 v3, 0x2

    shr-int/2addr v2, v3

    iput v2, v1, Lcom/chipsea/view/gif/GifFrame;->dispose:I

    .line 197
    iget-object v1, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget-object v1, v1, Lcom/chipsea/view/gif/GifHeader;->currentFrame:Lcom/chipsea/view/gif/GifFrame;

    iget v1, v1, Lcom/chipsea/view/gif/GifFrame;->dispose:I

    const/4 v2, 0x1

    if-nez v1, :cond_20

    .line 199
    iget-object v1, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget-object v1, v1, Lcom/chipsea/view/gif/GifHeader;->currentFrame:Lcom/chipsea/view/gif/GifFrame;

    iput v2, v1, Lcom/chipsea/view/gif/GifFrame;->dispose:I

    .line 201
    :cond_20
    iget-object v1, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget-object v1, v1, Lcom/chipsea/view/gif/GifHeader;->currentFrame:Lcom/chipsea/view/gif/GifFrame;

    and-int/2addr v0, v2

    if-eqz v0, :cond_28

    goto :goto_29

    :cond_28
    const/4 v2, 0x0

    :goto_29
    iput-boolean v2, v1, Lcom/chipsea/view/gif/GifFrame;->transparency:Z

    .line 203
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->readShort()I

    move-result v0

    const/16 v1, 0xa

    if-ge v0, v3, :cond_35

    const/16 v0, 0xa

    .line 208
    :cond_35
    iget-object v2, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget-object v2, v2, Lcom/chipsea/view/gif/GifHeader;->currentFrame:Lcom/chipsea/view/gif/GifFrame;

    mul-int/lit8 v0, v0, 0xa

    iput v0, v2, Lcom/chipsea/view/gif/GifFrame;->delay:I

    .line 210
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget-object v0, v0, Lcom/chipsea/view/gif/GifHeader;->currentFrame:Lcom/chipsea/view/gif/GifFrame;

    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->read()I

    move-result v1

    iput v1, v0, Lcom/chipsea/view/gif/GifFrame;->transIndex:I

    .line 212
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->read()I

    return-void
.end method

.method private readHeader()V
    .registers 4

    const-string v0, ""

    const/4 v1, 0x0

    :goto_3
    const/4 v2, 0x6

    if-ge v1, v2, :cond_1f

    .line 278
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->read()I

    move-result v2

    int-to-char v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_1f
    const-string v1, "GIF"

    .line 280
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2d

    .line 281
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    const/4 v1, 0x1

    iput v1, v0, Lcom/chipsea/view/gif/GifHeader;->status:I

    return-void

    .line 284
    :cond_2d
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->readLSD()V

    .line 285
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget-boolean v0, v0, Lcom/chipsea/view/gif/GifHeader;->gctFlag:Z

    if-eqz v0, :cond_52

    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->err()Z

    move-result v0

    if-nez v0, :cond_52

    .line 286
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget v1, v0, Lcom/chipsea/view/gif/GifHeader;->gctSize:I

    invoke-direct {p0, v1}, Lcom/chipsea/view/gif/GifHeaderParser;->readColorTable(I)[I

    move-result-object v1

    iput-object v1, v0, Lcom/chipsea/view/gif/GifHeader;->gct:[I

    .line 287
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget-object v1, v0, Lcom/chipsea/view/gif/GifHeader;->gct:[I

    iget-object v2, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget v2, v2, Lcom/chipsea/view/gif/GifHeader;->bgIndex:I

    aget v1, v1, v2

    iput v1, v0, Lcom/chipsea/view/gif/GifHeader;->bgColor:I

    :cond_52
    return-void
.end method

.method private readLSD()V
    .registers 4

    .line 296
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->readShort()I

    move-result v1

    iput v1, v0, Lcom/chipsea/view/gif/GifHeader;->width:I

    .line 297
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->readShort()I

    move-result v1

    iput v1, v0, Lcom/chipsea/view/gif/GifHeader;->height:I

    .line 299
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->read()I

    move-result v0

    .line 301
    iget-object v1, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    and-int/lit16 v2, v0, 0x80

    if-eqz v2, :cond_1c

    const/4 v2, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v2, 0x0

    :goto_1d
    iput-boolean v2, v1, Lcom/chipsea/view/gif/GifHeader;->gctFlag:Z

    .line 305
    iget-object v1, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    const/4 v2, 0x2

    and-int/lit8 v0, v0, 0x7

    shl-int v0, v2, v0

    iput v0, v1, Lcom/chipsea/view/gif/GifHeader;->gctSize:I

    .line 307
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->read()I

    move-result v1

    iput v1, v0, Lcom/chipsea/view/gif/GifHeader;->bgIndex:I

    .line 309
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->read()I

    move-result v1

    iput v1, v0, Lcom/chipsea/view/gif/GifHeader;->pixelAspect:I

    return-void
.end method

.method private readNetscapeExt()V
    .registers 4

    .line 261
    :cond_0
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->readBlock()I

    .line 262
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->block:[B

    const/4 v1, 0x0

    aget-byte v1, v0, v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1b

    .line 264
    aget-byte v1, v0, v2

    and-int/lit16 v1, v1, 0xff

    const/4 v2, 0x2

    .line 265
    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    .line 266
    iget-object v2, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v1

    iput v0, v2, Lcom/chipsea/view/gif/GifHeader;->loopCount:I

    .line 268
    :cond_1b
    iget v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->blockSize:I

    if-lez v0, :cond_25

    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->err()Z

    move-result v0

    if-eqz v0, :cond_0

    :cond_25
    return-void
.end method

.method private readShort()I
    .registers 2

    .line 414
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    return v0
.end method

.method private reset()V
    .registers 3

    const/4 v0, 0x0

    .line 73
    iput-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;

    .line 74
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->block:[B

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 75
    new-instance v0, Lcom/chipsea/view/gif/GifHeader;

    invoke-direct {v0}, Lcom/chipsea/view/gif/GifHeader;-><init>()V

    iput-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    .line 76
    iput v1, p0, Lcom/chipsea/view/gif/GifHeaderParser;->blockSize:I

    return-void
.end method

.method private skip()V
    .registers 4

    .line 363
    :cond_0
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->read()I

    move-result v0

    .line 364
    iget-object v1, p0, Lcom/chipsea/view/gif/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    if-gtz v0, :cond_0

    return-void
.end method

.method private skipImageData()V
    .registers 1

    .line 352
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->read()I

    .line 354
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->skip()V

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 2

    const/4 v0, 0x0

    .line 68
    iput-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;

    .line 69
    iput-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    return-void
.end method

.method public isAnimated()Z
    .registers 3

    .line 103
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->readHeader()V

    .line 104
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->err()Z

    move-result v0

    if-nez v0, :cond_d

    const/4 v0, 0x2

    .line 105
    invoke-direct {p0, v0}, Lcom/chipsea/view/gif/GifHeaderParser;->readContents(I)V

    .line 107
    :cond_d
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget v0, v0, Lcom/chipsea/view/gif/GifHeader;->frameCount:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_15

    goto :goto_16

    :cond_15
    const/4 v1, 0x0

    :goto_16
    return v1
.end method

.method public parseHeader()Lcom/chipsea/view/gif/GifHeader;
    .registers 3

    .line 80
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_27

    .line 83
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->err()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 84
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    return-object v0

    .line 87
    :cond_d
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->readHeader()V

    .line 88
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->err()Z

    move-result v0

    if-nez v0, :cond_24

    .line 89
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->readContents()V

    .line 90
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    iget v0, v0, Lcom/chipsea/view/gif/GifHeader;->frameCount:I

    if-gez v0, :cond_24

    .line 91
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    const/4 v1, 0x1

    iput v1, v0, Lcom/chipsea/view/gif/GifHeader;->status:I

    .line 95
    :cond_24
    iget-object v0, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    return-object v0

    .line 81
    :cond_27
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "You must call setData() before parseHeader()"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setData(Ljava/nio/ByteBuffer;)Lcom/chipsea/view/gif/GifHeaderParser;
    .registers 3

    .line 50
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifHeaderParser;->reset()V

    .line 51
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asReadOnlyBuffer()Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/view/gif/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;

    const/4 v0, 0x0

    .line 52
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 53
    iget-object p1, p0, Lcom/chipsea/view/gif/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public setData([B)Lcom/chipsea/view/gif/GifHeaderParser;
    .registers 3

    if-eqz p1, :cond_a

    .line 59
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chipsea/view/gif/GifHeaderParser;->setData(Ljava/nio/ByteBuffer;)Lcom/chipsea/view/gif/GifHeaderParser;

    goto :goto_12

    :cond_a
    const/4 p1, 0x0

    .line 61
    iput-object p1, p0, Lcom/chipsea/view/gif/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;

    .line 62
    iget-object p1, p0, Lcom/chipsea/view/gif/GifHeaderParser;->header:Lcom/chipsea/view/gif/GifHeader;

    const/4 v0, 0x2

    iput v0, p1, Lcom/chipsea/view/gif/GifHeader;->status:I

    :goto_12
    return-object p0
.end method
