.class Lcom/chipsea/view/gif/GifDecoder;
.super Ljava/lang/Object;
.source "GifDecoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;
    }
.end annotation


# static fields
.field private static final BYTES_PER_INTEGER:I = 0x4

.field private static final DISPOSAL_BACKGROUND:I = 0x2

.field private static final DISPOSAL_NONE:I = 0x1

.field private static final DISPOSAL_PREVIOUS:I = 0x3

.field private static final DISPOSAL_UNSPECIFIED:I = 0x0

.field private static final INITIAL_FRAME_POINTER:I = -0x1

.field private static final MAX_STACK_SIZE:I = 0x1000

.field private static final NULL_CODE:I = -0x1

.field static final STATUS_FORMAT_ERROR:I = 0x1

.field static final STATUS_OK:I = 0x0

.field static final STATUS_OPEN_ERROR:I = 0x2

.field static final STATUS_PARTIAL_DECODE:I = 0x3

.field private static final TAG:Ljava/lang/String; = "GifDecoder"

.field private static final WORK_BUFFER_SIZE:I = 0x4000


# instance fields
.field private act:[I

.field private bitmapProvider:Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;

.field private block:[B

.field private downsampledHeight:I

.field private downsampledWidth:I

.field private framePointer:I

.field private header:Lcom/chipsea/view/gif/GifHeader;

.field private isFirstFrameTransparent:Z

.field private mainPixels:[B

.field private mainScratch:[I

.field private parser:Lcom/chipsea/view/gif/GifHeaderParser;

.field private pixelStack:[B

.field private prefix:[S

.field private previousImage:Landroid/graphics/Bitmap;

.field private rawData:Ljava/nio/ByteBuffer;

.field private sampleSize:I

.field private savePrevious:Z

.field private status:I

.field private suffix:[B

.field private workBuffer:[B

.field private workBufferPosition:I

.field private workBufferSize:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method constructor <init>()V
    .registers 2

    .line 201
    new-instance v0, Lcom/chipsea/view/gif/SimpleBitmapProvider;

    invoke-direct {v0}, Lcom/chipsea/view/gif/SimpleBitmapProvider;-><init>()V

    invoke-direct {p0, v0}, Lcom/chipsea/view/gif/GifDecoder;-><init>(Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;)V

    return-void
.end method

.method constructor <init>(Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;)V
    .registers 3

    .line 195
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 116
    iput v0, p0, Lcom/chipsea/view/gif/GifDecoder;->workBufferSize:I

    .line 117
    iput v0, p0, Lcom/chipsea/view/gif/GifDecoder;->workBufferPosition:I

    .line 196
    iput-object p1, p0, Lcom/chipsea/view/gif/GifDecoder;->bitmapProvider:Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;

    .line 197
    new-instance p1, Lcom/chipsea/view/gif/GifHeader;

    invoke-direct {p1}, Lcom/chipsea/view/gif/GifHeader;-><init>()V

    iput-object p1, p0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    return-void
.end method

.method constructor <init>(Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;Lcom/chipsea/view/gif/GifHeader;Ljava/nio/ByteBuffer;)V
    .registers 5

    const/4 v0, 0x1

    .line 186
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/chipsea/view/gif/GifDecoder;-><init>(Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;Lcom/chipsea/view/gif/GifHeader;Ljava/nio/ByteBuffer;I)V

    return-void
.end method

.method constructor <init>(Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;Lcom/chipsea/view/gif/GifHeader;Ljava/nio/ByteBuffer;I)V
    .registers 5

    .line 191
    invoke-direct {p0, p1}, Lcom/chipsea/view/gif/GifDecoder;-><init>(Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;)V

    .line 192
    invoke-virtual {p0, p2, p3, p4}, Lcom/chipsea/view/gif/GifDecoder;->setData(Lcom/chipsea/view/gif/GifHeader;Ljava/nio/ByteBuffer;I)V

    return-void
.end method

.method private averageColorsNear(III)I
    .registers 13

    const/4 v0, 0x0

    move v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 617
    :goto_7
    iget v7, p0, Lcom/chipsea/view/gif/GifDecoder;->sampleSize:I

    add-int/2addr v7, p1

    if-ge v1, v7, :cond_34

    iget-object v7, p0, Lcom/chipsea/view/gif/GifDecoder;->mainPixels:[B

    array-length v8, v7

    if-ge v1, v8, :cond_34

    if-ge v1, p2, :cond_34

    .line 618
    aget-byte v7, v7, v1

    and-int/lit16 v7, v7, 0xff

    .line 619
    iget-object v8, p0, Lcom/chipsea/view/gif/GifDecoder;->act:[I

    aget v7, v8, v7

    if-eqz v7, :cond_31

    shr-int/lit8 v8, v7, 0x18

    and-int/lit16 v8, v8, 0xff

    add-int/2addr v2, v8

    shr-int/lit8 v8, v7, 0x10

    and-int/lit16 v8, v8, 0xff

    add-int/2addr v3, v8

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    add-int/2addr v4, v8

    and-int/lit16 v7, v7, 0xff

    add-int/2addr v5, v7

    add-int/lit8 v6, v6, 0x1

    :cond_31
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_34
    add-int/2addr p1, p3

    move p3, p1

    .line 631
    :goto_36
    iget v1, p0, Lcom/chipsea/view/gif/GifDecoder;->sampleSize:I

    add-int/2addr v1, p1

    if-ge p3, v1, :cond_63

    iget-object v1, p0, Lcom/chipsea/view/gif/GifDecoder;->mainPixels:[B

    array-length v7, v1

    if-ge p3, v7, :cond_63

    if-ge p3, p2, :cond_63

    .line 632
    aget-byte v1, v1, p3

    and-int/lit16 v1, v1, 0xff

    .line 633
    iget-object v7, p0, Lcom/chipsea/view/gif/GifDecoder;->act:[I

    aget v1, v7, v1

    if-eqz v1, :cond_60

    shr-int/lit8 v7, v1, 0x18

    and-int/lit16 v7, v7, 0xff

    add-int/2addr v2, v7

    shr-int/lit8 v7, v1, 0x10

    and-int/lit16 v7, v7, 0xff

    add-int/2addr v3, v7

    shr-int/lit8 v7, v1, 0x8

    and-int/lit16 v7, v7, 0xff

    add-int/2addr v4, v7

    and-int/lit16 v1, v1, 0xff

    add-int/2addr v5, v1

    add-int/lit8 v6, v6, 0x1

    :cond_60
    add-int/lit8 p3, p3, 0x1

    goto :goto_36

    :cond_63
    if-nez v6, :cond_66

    return v0

    .line 645
    :cond_66
    div-int/2addr v2, v6

    shl-int/lit8 p1, v2, 0x18

    div-int/2addr v3, v6

    shl-int/lit8 p2, v3, 0x10

    or-int/2addr p1, p2

    div-int/2addr v4, v6

    shl-int/lit8 p2, v4, 0x8

    or-int/2addr p1, p2

    div-int/2addr v5, v6

    or-int/2addr p1, v5

    return p1
.end method

.method private decodeBitmapData(Lcom/chipsea/view/gif/GifFrame;)V
    .registers 28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    .line 656
    iput v2, v0, Lcom/chipsea/view/gif/GifDecoder;->workBufferSize:I

    .line 657
    iput v2, v0, Lcom/chipsea/view/gif/GifDecoder;->workBufferPosition:I

    if-eqz v1, :cond_12

    .line 660
    iget-object v3, v0, Lcom/chipsea/view/gif/GifDecoder;->rawData:Ljava/nio/ByteBuffer;

    iget v4, v1, Lcom/chipsea/view/gif/GifFrame;->bufferFrameStart:I

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    :cond_12
    if-nez v1, :cond_1f

    .line 663
    iget-object v1, v0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    iget v1, v1, Lcom/chipsea/view/gif/GifHeader;->width:I

    iget-object v3, v0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    iget v3, v3, Lcom/chipsea/view/gif/GifHeader;->height:I

    mul-int v1, v1, v3

    goto :goto_25

    :cond_1f
    iget v3, v1, Lcom/chipsea/view/gif/GifFrame;->iw:I

    iget v1, v1, Lcom/chipsea/view/gif/GifFrame;->ih:I

    mul-int v1, v1, v3

    .line 668
    :goto_25
    iget-object v3, v0, Lcom/chipsea/view/gif/GifDecoder;->mainPixels:[B

    if-eqz v3, :cond_2c

    array-length v3, v3

    if-ge v3, v1, :cond_34

    .line 670
    :cond_2c
    iget-object v3, v0, Lcom/chipsea/view/gif/GifDecoder;->bitmapProvider:Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;

    invoke-interface {v3, v1}, Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;->obtainByteArray(I)[B

    move-result-object v3

    iput-object v3, v0, Lcom/chipsea/view/gif/GifDecoder;->mainPixels:[B

    .line 672
    :cond_34
    iget-object v3, v0, Lcom/chipsea/view/gif/GifDecoder;->prefix:[S

    const/16 v4, 0x1000

    if-nez v3, :cond_3e

    new-array v3, v4, [S

    .line 673
    iput-object v3, v0, Lcom/chipsea/view/gif/GifDecoder;->prefix:[S

    .line 675
    :cond_3e
    iget-object v3, v0, Lcom/chipsea/view/gif/GifDecoder;->suffix:[B

    if-nez v3, :cond_46

    new-array v3, v4, [B

    .line 676
    iput-object v3, v0, Lcom/chipsea/view/gif/GifDecoder;->suffix:[B

    .line 678
    :cond_46
    iget-object v3, v0, Lcom/chipsea/view/gif/GifDecoder;->pixelStack:[B

    if-nez v3, :cond_50

    const/16 v3, 0x1001

    new-array v3, v3, [B

    .line 679
    iput-object v3, v0, Lcom/chipsea/view/gif/GifDecoder;->pixelStack:[B

    .line 683
    :cond_50
    invoke-direct/range {p0 .. p0}, Lcom/chipsea/view/gif/GifDecoder;->readByte()I

    move-result v3

    const/4 v5, 0x1

    shl-int v6, v5, v3

    add-int/lit8 v7, v6, 0x1

    add-int/lit8 v8, v6, 0x2

    add-int/2addr v3, v5

    shl-int v9, v5, v3

    sub-int/2addr v9, v5

    const/4 v10, 0x0

    :goto_60
    if-ge v10, v6, :cond_6e

    .line 692
    iget-object v11, v0, Lcom/chipsea/view/gif/GifDecoder;->prefix:[S

    aput-short v2, v11, v10

    .line 693
    iget-object v11, v0, Lcom/chipsea/view/gif/GifDecoder;->suffix:[B

    int-to-byte v12, v10

    aput-byte v12, v11, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_60

    :cond_6e
    const/4 v10, -0x1

    move/from16 v19, v3

    move/from16 v17, v8

    move/from16 v18, v9

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v20, -0x1

    const/16 v21, 0x0

    const/16 v22, 0x0

    :goto_82
    if-ge v11, v1, :cond_16c

    const/4 v2, 0x3

    if-nez v12, :cond_92

    .line 702
    invoke-direct/range {p0 .. p0}, Lcom/chipsea/view/gif/GifDecoder;->readBlock()I

    move-result v12

    if-gtz v12, :cond_91

    .line 704
    iput v2, v0, Lcom/chipsea/view/gif/GifDecoder;->status:I

    goto/16 :goto_16c

    :cond_91
    const/4 v13, 0x0

    .line 710
    :cond_92
    iget-object v4, v0, Lcom/chipsea/view/gif/GifDecoder;->block:[B

    aget-byte v4, v4, v13

    and-int/lit16 v4, v4, 0xff

    shl-int/2addr v4, v14

    add-int/2addr v15, v4

    add-int/lit8 v14, v14, 0x8

    add-int/2addr v13, v5

    add-int/2addr v12, v10

    move/from16 v4, v17

    move/from16 v5, v19

    move/from16 v10, v20

    move/from16 v23, v21

    :goto_a6
    if-lt v14, v5, :cond_15b

    and-int v2, v15, v18

    shr-int/2addr v15, v5

    sub-int/2addr v14, v5

    if-ne v2, v6, :cond_b5

    move v5, v3

    move v4, v8

    move/from16 v18, v9

    const/4 v2, 0x3

    const/4 v10, -0x1

    goto :goto_a6

    :cond_b5
    if-le v2, v4, :cond_bd

    move/from16 v21, v3

    const/4 v3, 0x3

    .line 732
    iput v3, v0, Lcom/chipsea/view/gif/GifDecoder;->status:I

    goto :goto_c2

    :cond_bd
    move/from16 v21, v3

    const/4 v3, 0x3

    if-ne v2, v7, :cond_ce

    :goto_c2
    move/from16 v17, v4

    move/from16 v19, v5

    move/from16 v20, v10

    move/from16 v3, v21

    move/from16 v21, v23

    goto/16 :goto_165

    :cond_ce
    const/4 v3, -0x1

    if-ne v10, v3, :cond_e4

    .line 741
    iget-object v10, v0, Lcom/chipsea/view/gif/GifDecoder;->pixelStack:[B

    add-int/lit8 v19, v22, 0x1

    iget-object v3, v0, Lcom/chipsea/view/gif/GifDecoder;->suffix:[B

    aget-byte v3, v3, v2

    aput-byte v3, v10, v22

    move v10, v2

    move/from16 v23, v10

    move/from16 v22, v19

    move/from16 v3, v21

    :goto_e2
    const/4 v2, 0x3

    goto :goto_a6

    :cond_e4
    if-lt v2, v4, :cond_f5

    .line 748
    iget-object v3, v0, Lcom/chipsea/view/gif/GifDecoder;->pixelStack:[B

    add-int/lit8 v19, v22, 0x1

    move/from16 v24, v2

    move/from16 v2, v23

    int-to-byte v2, v2

    aput-byte v2, v3, v22

    move v2, v10

    move/from16 v22, v19

    goto :goto_f7

    :cond_f5
    move/from16 v24, v2

    :goto_f7
    if-lt v2, v6, :cond_10e

    .line 752
    iget-object v3, v0, Lcom/chipsea/view/gif/GifDecoder;->pixelStack:[B

    add-int/lit8 v19, v22, 0x1

    move/from16 v23, v6

    iget-object v6, v0, Lcom/chipsea/view/gif/GifDecoder;->suffix:[B

    aget-byte v6, v6, v2

    aput-byte v6, v3, v22

    .line 753
    iget-object v3, v0, Lcom/chipsea/view/gif/GifDecoder;->prefix:[S

    aget-short v2, v3, v2

    move/from16 v22, v19

    move/from16 v6, v23

    goto :goto_f7

    :cond_10e
    move/from16 v23, v6

    .line 755
    iget-object v3, v0, Lcom/chipsea/view/gif/GifDecoder;->suffix:[B

    aget-byte v2, v3, v2

    and-int/lit16 v2, v2, 0xff

    .line 756
    iget-object v6, v0, Lcom/chipsea/view/gif/GifDecoder;->pixelStack:[B

    add-int/lit8 v19, v22, 0x1

    move/from16 v25, v7

    int-to-byte v7, v2

    aput-byte v7, v6, v22

    const/16 v6, 0x1000

    if-ge v4, v6, :cond_139

    .line 760
    iget-object v6, v0, Lcom/chipsea/view/gif/GifDecoder;->prefix:[S

    int-to-short v10, v10

    aput-short v10, v6, v4

    .line 761
    aput-byte v7, v3, v4

    add-int/lit8 v4, v4, 0x1

    and-int v3, v4, v18

    if-nez v3, :cond_139

    const/16 v3, 0x1000

    if-ge v4, v3, :cond_13b

    add-int/lit8 v5, v5, 0x1

    add-int v18, v18, v4

    goto :goto_13b

    :cond_139
    const/16 v3, 0x1000

    :cond_13b
    :goto_13b
    move/from16 v22, v19

    :goto_13d
    if-lez v22, :cond_150

    .line 772
    iget-object v6, v0, Lcom/chipsea/view/gif/GifDecoder;->mainPixels:[B

    add-int/lit8 v7, v16, 0x1

    iget-object v10, v0, Lcom/chipsea/view/gif/GifDecoder;->pixelStack:[B

    add-int/lit8 v22, v22, -0x1

    aget-byte v10, v10, v22

    aput-byte v10, v6, v16

    add-int/lit8 v11, v11, 0x1

    move/from16 v16, v7

    goto :goto_13d

    :cond_150
    move/from16 v3, v21

    move/from16 v6, v23

    move/from16 v10, v24

    move/from16 v7, v25

    move/from16 v23, v2

    goto :goto_e2

    :cond_15b
    move/from16 v2, v23

    move/from16 v21, v2

    move/from16 v17, v4

    move/from16 v19, v5

    move/from16 v20, v10

    :goto_165
    const/4 v2, 0x0

    const/16 v4, 0x1000

    const/4 v5, 0x1

    const/4 v10, -0x1

    goto/16 :goto_82

    :cond_16c
    :goto_16c
    move/from16 v2, v16

    :goto_16e
    if-ge v2, v1, :cond_178

    .line 780
    iget-object v3, v0, Lcom/chipsea/view/gif/GifDecoder;->mainPixels:[B

    const/4 v4, 0x0

    aput-byte v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_16e

    :cond_178
    return-void
.end method

.method private getHeaderParser()Lcom/chipsea/view/gif/GifHeaderParser;
    .registers 2

    .line 474
    iget-object v0, p0, Lcom/chipsea/view/gif/GifDecoder;->parser:Lcom/chipsea/view/gif/GifHeaderParser;

    if-nez v0, :cond_b

    .line 475
    new-instance v0, Lcom/chipsea/view/gif/GifHeaderParser;

    invoke-direct {v0}, Lcom/chipsea/view/gif/GifHeaderParser;-><init>()V

    iput-object v0, p0, Lcom/chipsea/view/gif/GifDecoder;->parser:Lcom/chipsea/view/gif/GifHeaderParser;

    .line 477
    :cond_b
    iget-object v0, p0, Lcom/chipsea/view/gif/GifDecoder;->parser:Lcom/chipsea/view/gif/GifHeaderParser;

    return-object v0
.end method

.method private getNextBitmap()Landroid/graphics/Bitmap;
    .registers 5

    .line 849
    iget-boolean v0, p0, Lcom/chipsea/view/gif/GifDecoder;->isFirstFrameTransparent:Z

    if-eqz v0, :cond_7

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    goto :goto_9

    :cond_7
    sget-object v0, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    .line 851
    :goto_9
    iget-object v1, p0, Lcom/chipsea/view/gif/GifDecoder;->bitmapProvider:Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;

    iget v2, p0, Lcom/chipsea/view/gif/GifDecoder;->downsampledWidth:I

    iget v3, p0, Lcom/chipsea/view/gif/GifDecoder;->downsampledHeight:I

    invoke-interface {v1, v2, v3, v0}, Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;->obtain(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 852
    invoke-static {v0}, Lcom/chipsea/view/gif/GifDecoder;->setAlpha(Landroid/graphics/Bitmap;)V

    return-object v0
.end method

.method private readBlock()I
    .registers 8

    .line 818
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifDecoder;->readByte()I

    move-result v0

    if-lez v0, :cond_5f

    const/4 v1, 0x1

    .line 821
    :try_start_7
    iget-object v2, p0, Lcom/chipsea/view/gif/GifDecoder;->block:[B

    if-nez v2, :cond_15

    .line 822
    iget-object v2, p0, Lcom/chipsea/view/gif/GifDecoder;->bitmapProvider:Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;

    const/16 v3, 0xff

    invoke-interface {v2, v3}, Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;->obtainByteArray(I)[B

    move-result-object v2

    iput-object v2, p0, Lcom/chipsea/view/gif/GifDecoder;->block:[B

    .line 824
    :cond_15
    iget v2, p0, Lcom/chipsea/view/gif/GifDecoder;->workBufferSize:I

    iget v3, p0, Lcom/chipsea/view/gif/GifDecoder;->workBufferPosition:I

    sub-int/2addr v2, v3

    const/4 v4, 0x0

    if-lt v2, v0, :cond_2a

    .line 827
    iget-object v2, p0, Lcom/chipsea/view/gif/GifDecoder;->workBuffer:[B

    iget-object v5, p0, Lcom/chipsea/view/gif/GifDecoder;->block:[B

    invoke-static {v2, v3, v5, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 828
    iget v2, p0, Lcom/chipsea/view/gif/GifDecoder;->workBufferPosition:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/chipsea/view/gif/GifDecoder;->workBufferPosition:I

    goto :goto_5f

    .line 829
    :cond_2a
    iget-object v3, p0, Lcom/chipsea/view/gif/GifDecoder;->rawData:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    add-int/2addr v3, v2

    if-lt v3, v0, :cond_52

    .line 831
    iget-object v3, p0, Lcom/chipsea/view/gif/GifDecoder;->workBuffer:[B

    iget v5, p0, Lcom/chipsea/view/gif/GifDecoder;->workBufferPosition:I

    iget-object v6, p0, Lcom/chipsea/view/gif/GifDecoder;->block:[B

    invoke-static {v3, v5, v6, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 832
    iget v3, p0, Lcom/chipsea/view/gif/GifDecoder;->workBufferSize:I

    iput v3, p0, Lcom/chipsea/view/gif/GifDecoder;->workBufferPosition:I

    .line 833
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifDecoder;->readChunkIfNeeded()V

    sub-int v3, v0, v2

    .line 835
    iget-object v5, p0, Lcom/chipsea/view/gif/GifDecoder;->workBuffer:[B

    iget-object v6, p0, Lcom/chipsea/view/gif/GifDecoder;->block:[B

    invoke-static {v5, v4, v6, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 836
    iget v2, p0, Lcom/chipsea/view/gif/GifDecoder;->workBufferPosition:I

    add-int/2addr v2, v3

    iput v2, p0, Lcom/chipsea/view/gif/GifDecoder;->workBufferPosition:I

    goto :goto_5f

    .line 838
    :cond_52
    iput v1, p0, Lcom/chipsea/view/gif/GifDecoder;->status:I
    :try_end_54
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_54} :catch_55

    goto :goto_5f

    :catch_55
    move-exception v2

    .line 841
    sget-object v3, Lcom/chipsea/view/gif/GifDecoder;->TAG:Ljava/lang/String;

    const-string v4, "Error Reading Block"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 842
    iput v1, p0, Lcom/chipsea/view/gif/GifDecoder;->status:I

    :cond_5f
    :goto_5f
    return v0
.end method

.method private readByte()I
    .registers 4

    .line 804
    :try_start_0
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifDecoder;->readChunkIfNeeded()V

    .line 805
    iget-object v0, p0, Lcom/chipsea/view/gif/GifDecoder;->workBuffer:[B

    iget v1, p0, Lcom/chipsea/view/gif/GifDecoder;->workBufferPosition:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/chipsea/view/gif/GifDecoder;->workBufferPosition:I

    aget-byte v0, v0, v1
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_10

    and-int/lit16 v0, v0, 0xff

    return v0

    :catch_10
    const/4 v0, 0x1

    .line 807
    iput v0, p0, Lcom/chipsea/view/gif/GifDecoder;->status:I

    const/4 v0, 0x0

    return v0
.end method

.method private readChunkIfNeeded()V
    .registers 5

    .line 788
    iget v0, p0, Lcom/chipsea/view/gif/GifDecoder;->workBufferSize:I

    iget v1, p0, Lcom/chipsea/view/gif/GifDecoder;->workBufferPosition:I

    if-le v0, v1, :cond_7

    return-void

    .line 791
    :cond_7
    iget-object v0, p0, Lcom/chipsea/view/gif/GifDecoder;->workBuffer:[B

    const/16 v1, 0x4000

    if-nez v0, :cond_15

    .line 792
    iget-object v0, p0, Lcom/chipsea/view/gif/GifDecoder;->bitmapProvider:Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;

    invoke-interface {v0, v1}, Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;->obtainByteArray(I)[B

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/view/gif/GifDecoder;->workBuffer:[B

    :cond_15
    const/4 v0, 0x0

    .line 794
    iput v0, p0, Lcom/chipsea/view/gif/GifDecoder;->workBufferPosition:I

    .line 795
    iget-object v2, p0, Lcom/chipsea/view/gif/GifDecoder;->rawData:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, p0, Lcom/chipsea/view/gif/GifDecoder;->workBufferSize:I

    .line 796
    iget-object v2, p0, Lcom/chipsea/view/gif/GifDecoder;->rawData:Ljava/nio/ByteBuffer;

    iget-object v3, p0, Lcom/chipsea/view/gif/GifDecoder;->workBuffer:[B

    invoke-virtual {v2, v3, v0, v1}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    return-void
.end method

.method private static setAlpha(Landroid/graphics/Bitmap;)V
    .registers 3

    .line 858
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xc

    if-lt v0, v1, :cond_a

    const/4 v0, 0x1

    .line 859
    invoke-virtual {p0, v0}, Landroid/graphics/Bitmap;->setHasAlpha(Z)V

    :cond_a
    return-void
.end method

.method private setPixels(Lcom/chipsea/view/gif/GifFrame;Lcom/chipsea/view/gif/GifFrame;)Landroid/graphics/Bitmap;
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 501
    iget-object v10, v0, Lcom/chipsea/view/gif/GifDecoder;->mainScratch:[I

    const/4 v11, 0x3

    const/4 v12, 0x2

    const/4 v13, 0x0

    const/4 v14, 0x1

    if-eqz v2, :cond_3e

    .line 504
    iget v3, v2, Lcom/chipsea/view/gif/GifFrame;->dispose:I

    if-lez v3, :cond_3e

    .line 507
    iget v3, v2, Lcom/chipsea/view/gif/GifFrame;->dispose:I

    if-ne v3, v12, :cond_2a

    .line 510
    iget-boolean v2, v1, Lcom/chipsea/view/gif/GifFrame;->transparency:Z

    if-nez v2, :cond_1f

    .line 511
    iget-object v2, v0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    iget v2, v2, Lcom/chipsea/view/gif/GifHeader;->bgColor:I

    goto :goto_26

    .line 512
    :cond_1f
    iget v2, v0, Lcom/chipsea/view/gif/GifDecoder;->framePointer:I

    if-nez v2, :cond_25

    .line 516
    iput-boolean v14, v0, Lcom/chipsea/view/gif/GifDecoder;->isFirstFrameTransparent:Z

    :cond_25
    const/4 v2, 0x0

    .line 518
    :goto_26
    invoke-static {v10, v2}, Ljava/util/Arrays;->fill([II)V

    goto :goto_3e

    .line 519
    :cond_2a
    iget v2, v2, Lcom/chipsea/view/gif/GifFrame;->dispose:I

    if-ne v2, v11, :cond_3e

    iget-object v2, v0, Lcom/chipsea/view/gif/GifDecoder;->previousImage:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_3e

    const/4 v4, 0x0

    .line 521
    iget v8, v0, Lcom/chipsea/view/gif/GifDecoder;->downsampledWidth:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    iget v9, v0, Lcom/chipsea/view/gif/GifDecoder;->downsampledHeight:I

    move-object v3, v10

    move v5, v8

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 527
    :cond_3e
    :goto_3e
    invoke-direct/range {p0 .. p1}, Lcom/chipsea/view/gif/GifDecoder;->decodeBitmapData(Lcom/chipsea/view/gif/GifFrame;)V

    .line 529
    iget v2, v1, Lcom/chipsea/view/gif/GifFrame;->ih:I

    iget v3, v0, Lcom/chipsea/view/gif/GifDecoder;->sampleSize:I

    div-int/2addr v2, v3

    .line 530
    iget v3, v1, Lcom/chipsea/view/gif/GifFrame;->iy:I

    iget v4, v0, Lcom/chipsea/view/gif/GifDecoder;->sampleSize:I

    div-int/2addr v3, v4

    .line 531
    iget v4, v1, Lcom/chipsea/view/gif/GifFrame;->iw:I

    iget v5, v0, Lcom/chipsea/view/gif/GifDecoder;->sampleSize:I

    div-int/2addr v4, v5

    .line 532
    iget v5, v1, Lcom/chipsea/view/gif/GifFrame;->ix:I

    iget v6, v0, Lcom/chipsea/view/gif/GifDecoder;->sampleSize:I

    div-int/2addr v5, v6

    const/16 v6, 0x8

    .line 537
    iget v7, v0, Lcom/chipsea/view/gif/GifDecoder;->framePointer:I

    if-nez v7, :cond_5d

    const/4 v7, 0x1

    goto :goto_5e

    :cond_5d
    const/4 v7, 0x0

    :goto_5e
    const/4 v8, 0x0

    const/4 v9, 0x1

    :goto_60
    if-ge v13, v2, :cond_cd

    .line 540
    iget-boolean v15, v1, Lcom/chipsea/view/gif/GifFrame;->interlace:Z

    if-eqz v15, :cond_7c

    const/4 v15, 0x4

    if-lt v8, v2, :cond_79

    add-int/lit8 v9, v9, 0x1

    if-eq v9, v12, :cond_78

    if-eq v9, v11, :cond_75

    if-eq v9, v15, :cond_72

    goto :goto_79

    :cond_72
    const/4 v6, 0x2

    const/4 v8, 0x1

    goto :goto_79

    :cond_75
    const/4 v6, 0x4

    const/4 v8, 0x2

    goto :goto_79

    :cond_78
    const/4 v8, 0x4

    :cond_79
    :goto_79
    add-int v15, v8, v6

    goto :goto_7e

    :cond_7c
    move v15, v8

    move v8, v13

    :goto_7e
    add-int/2addr v8, v3

    .line 563
    iget v11, v0, Lcom/chipsea/view/gif/GifDecoder;->downsampledHeight:I

    if-ge v8, v11, :cond_c2

    .line 564
    iget v11, v0, Lcom/chipsea/view/gif/GifDecoder;->downsampledWidth:I

    mul-int v8, v8, v11

    add-int v16, v8, v5

    add-int v12, v16, v4

    add-int v14, v8, v11

    if-ge v14, v12, :cond_91

    add-int v12, v8, v11

    .line 574
    :cond_91
    iget v8, v0, Lcom/chipsea/view/gif/GifDecoder;->sampleSize:I

    mul-int v8, v8, v13

    iget v11, v1, Lcom/chipsea/view/gif/GifFrame;->iw:I

    mul-int v8, v8, v11

    sub-int v11, v12, v16

    .line 575
    iget v14, v0, Lcom/chipsea/view/gif/GifDecoder;->sampleSize:I

    mul-int v11, v11, v14

    add-int/2addr v11, v8

    move/from16 v14, v16

    :goto_a2
    if-ge v14, v12, :cond_c2

    move/from16 p2, v2

    .line 578
    iget v2, v1, Lcom/chipsea/view/gif/GifFrame;->iw:I

    invoke-direct {v0, v8, v11, v2}, Lcom/chipsea/view/gif/GifDecoder;->averageColorsNear(III)I

    move-result v2

    if-eqz v2, :cond_b1

    .line 580
    aput v2, v10, v14

    goto :goto_ba

    .line 581
    :cond_b1
    iget-boolean v2, v0, Lcom/chipsea/view/gif/GifDecoder;->isFirstFrameTransparent:Z

    if-nez v2, :cond_ba

    if-eqz v7, :cond_ba

    const/4 v2, 0x1

    .line 582
    iput-boolean v2, v0, Lcom/chipsea/view/gif/GifDecoder;->isFirstFrameTransparent:Z

    .line 584
    :cond_ba
    :goto_ba
    iget v2, v0, Lcom/chipsea/view/gif/GifDecoder;->sampleSize:I

    add-int/2addr v8, v2

    add-int/lit8 v14, v14, 0x1

    move/from16 v2, p2

    goto :goto_a2

    :cond_c2
    move/from16 p2, v2

    add-int/lit8 v13, v13, 0x1

    move/from16 v2, p2

    move v8, v15

    const/4 v11, 0x3

    const/4 v12, 0x2

    const/4 v14, 0x1

    goto :goto_60

    .line 591
    :cond_cd
    iget-boolean v2, v0, Lcom/chipsea/view/gif/GifDecoder;->savePrevious:Z

    if-eqz v2, :cond_f2

    iget v2, v1, Lcom/chipsea/view/gif/GifFrame;->dispose:I

    if-eqz v2, :cond_da

    iget v1, v1, Lcom/chipsea/view/gif/GifFrame;->dispose:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_f2

    .line 593
    :cond_da
    iget-object v1, v0, Lcom/chipsea/view/gif/GifDecoder;->previousImage:Landroid/graphics/Bitmap;

    if-nez v1, :cond_e4

    .line 594
    invoke-direct/range {p0 .. p0}, Lcom/chipsea/view/gif/GifDecoder;->getNextBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Lcom/chipsea/view/gif/GifDecoder;->previousImage:Landroid/graphics/Bitmap;

    .line 596
    :cond_e4
    iget-object v1, v0, Lcom/chipsea/view/gif/GifDecoder;->previousImage:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    iget v7, v0, Lcom/chipsea/view/gif/GifDecoder;->downsampledWidth:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    iget v8, v0, Lcom/chipsea/view/gif/GifDecoder;->downsampledHeight:I

    move-object v2, v10

    move v4, v7

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 601
    :cond_f2
    invoke-direct/range {p0 .. p0}, Lcom/chipsea/view/gif/GifDecoder;->getNextBitmap()Landroid/graphics/Bitmap;

    move-result-object v9

    const/4 v3, 0x0

    .line 602
    iget v7, v0, Lcom/chipsea/view/gif/GifDecoder;->downsampledWidth:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    iget v8, v0, Lcom/chipsea/view/gif/GifDecoder;->downsampledHeight:I

    move-object v1, v9

    move-object v2, v10

    move v4, v7

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-object v9
.end method


# virtual methods
.method advance()V
    .registers 3

    .line 231
    iget v0, p0, Lcom/chipsea/view/gif/GifDecoder;->framePointer:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    iget v1, v1, Lcom/chipsea/view/gif/GifHeader;->frameCount:I

    rem-int/2addr v0, v1

    iput v0, p0, Lcom/chipsea/view/gif/GifDecoder;->framePointer:I

    return-void
.end method

.method clear()V
    .registers 4

    const/4 v0, 0x0

    .line 409
    iput-object v0, p0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    .line 410
    iget-object v1, p0, Lcom/chipsea/view/gif/GifDecoder;->mainPixels:[B

    if-eqz v1, :cond_c

    .line 411
    iget-object v2, p0, Lcom/chipsea/view/gif/GifDecoder;->bitmapProvider:Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;

    invoke-interface {v2, v1}, Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;->release([B)V

    .line 413
    :cond_c
    iget-object v1, p0, Lcom/chipsea/view/gif/GifDecoder;->mainScratch:[I

    if-eqz v1, :cond_15

    .line 414
    iget-object v2, p0, Lcom/chipsea/view/gif/GifDecoder;->bitmapProvider:Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;

    invoke-interface {v2, v1}, Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;->release([I)V

    .line 416
    :cond_15
    iget-object v1, p0, Lcom/chipsea/view/gif/GifDecoder;->previousImage:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1e

    .line 417
    iget-object v2, p0, Lcom/chipsea/view/gif/GifDecoder;->bitmapProvider:Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;

    invoke-interface {v2, v1}, Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;->release(Landroid/graphics/Bitmap;)V

    .line 419
    :cond_1e
    iput-object v0, p0, Lcom/chipsea/view/gif/GifDecoder;->previousImage:Landroid/graphics/Bitmap;

    .line 420
    iput-object v0, p0, Lcom/chipsea/view/gif/GifDecoder;->rawData:Ljava/nio/ByteBuffer;

    const/4 v0, 0x0

    .line 421
    iput-boolean v0, p0, Lcom/chipsea/view/gif/GifDecoder;->isFirstFrameTransparent:Z

    .line 422
    iget-object v0, p0, Lcom/chipsea/view/gif/GifDecoder;->block:[B

    if-eqz v0, :cond_2e

    .line 423
    iget-object v1, p0, Lcom/chipsea/view/gif/GifDecoder;->bitmapProvider:Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;

    invoke-interface {v1, v0}, Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;->release([B)V

    .line 425
    :cond_2e
    iget-object v0, p0, Lcom/chipsea/view/gif/GifDecoder;->workBuffer:[B

    if-eqz v0, :cond_37

    .line 426
    iget-object v1, p0, Lcom/chipsea/view/gif/GifDecoder;->bitmapProvider:Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;

    invoke-interface {v1, v0}, Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;->release([B)V

    :cond_37
    return-void
.end method

.method getByteSize()I
    .registers 3

    .line 299
    iget-object v0, p0, Lcom/chipsea/view/gif/GifDecoder;->rawData:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    iget-object v1, p0, Lcom/chipsea/view/gif/GifDecoder;->mainPixels:[B

    array-length v1, v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/chipsea/view/gif/GifDecoder;->mainScratch:[I

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x4

    add-int/2addr v0, v1

    return v0
.end method

.method getCurrentFrameIndex()I
    .registers 2

    .line 274
    iget v0, p0, Lcom/chipsea/view/gif/GifDecoder;->framePointer:I

    return v0
.end method

.method getData()Ljava/nio/ByteBuffer;
    .registers 2

    .line 213
    iget-object v0, p0, Lcom/chipsea/view/gif/GifDecoder;->rawData:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method getDelay(I)I
    .registers 3

    if-ltz p1, :cond_15

    .line 242
    iget-object v0, p0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    iget v0, v0, Lcom/chipsea/view/gif/GifHeader;->frameCount:I

    if-ge p1, v0, :cond_15

    .line 243
    iget-object v0, p0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    iget-object v0, v0, Lcom/chipsea/view/gif/GifHeader;->frames:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/view/gif/GifFrame;

    iget p1, p1, Lcom/chipsea/view/gif/GifFrame;->delay:I

    goto :goto_16

    :cond_15
    const/4 p1, -0x1

    :goto_16
    return p1
.end method

.method getFrameCount()I
    .registers 2

    .line 265
    iget-object v0, p0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    iget v0, v0, Lcom/chipsea/view/gif/GifHeader;->frameCount:I

    return v0
.end method

.method getHeight()I
    .registers 2

    .line 209
    iget-object v0, p0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    iget v0, v0, Lcom/chipsea/view/gif/GifHeader;->height:I

    return v0
.end method

.method getLoopCount()I
    .registers 2

    .line 291
    iget-object v0, p0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    iget v0, v0, Lcom/chipsea/view/gif/GifHeader;->loopCount:I

    return v0
.end method

.method getNextDelay()I
    .registers 2

    .line 252
    iget-object v0, p0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    iget v0, v0, Lcom/chipsea/view/gif/GifHeader;->frameCount:I

    if-lez v0, :cond_10

    iget v0, p0, Lcom/chipsea/view/gif/GifDecoder;->framePointer:I

    if-gez v0, :cond_b

    goto :goto_10

    .line 256
    :cond_b
    invoke-virtual {p0, v0}, Lcom/chipsea/view/gif/GifDecoder;->getDelay(I)I

    move-result v0

    return v0

    :cond_10
    :goto_10
    const/4 v0, 0x0

    return v0
.end method

.method declared-synchronized getNextFrame()Landroid/graphics/Bitmap;
    .registers 11

    monitor-enter p0

    .line 308
    :try_start_1
    iget-object v0, p0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    iget v0, v0, Lcom/chipsea/view/gif/GifHeader;->frameCount:I

    const/4 v1, 0x3

    const/4 v2, 0x1

    if-lez v0, :cond_d

    iget v0, p0, Lcom/chipsea/view/gif/GifDecoder;->framePointer:I

    if-gez v0, :cond_3d

    .line 309
    :cond_d
    sget-object v0, Lcom/chipsea/view/gif/GifDecoder;->TAG:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_3b

    .line 310
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "unable to decode frame, frameCount="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    iget v4, v4, Lcom/chipsea/view/gif/GifHeader;->frameCount:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " framePointer="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/chipsea/view/gif/GifDecoder;->framePointer:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    :cond_3b
    iput v2, p0, Lcom/chipsea/view/gif/GifDecoder;->status:I

    .line 315
    :cond_3d
    iget v0, p0, Lcom/chipsea/view/gif/GifDecoder;->status:I

    const/4 v3, 0x0

    if-eq v0, v2, :cond_ce

    const/4 v4, 0x2

    if-ne v0, v4, :cond_47

    goto/16 :goto_ce

    :cond_47
    const/4 v0, 0x0

    .line 321
    iput v0, p0, Lcom/chipsea/view/gif/GifDecoder;->status:I

    .line 323
    iget-object v4, p0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    iget-object v4, v4, Lcom/chipsea/view/gif/GifHeader;->frames:Ljava/util/List;

    iget v5, p0, Lcom/chipsea/view/gif/GifDecoder;->framePointer:I

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/view/gif/GifFrame;

    .line 325
    iget v5, p0, Lcom/chipsea/view/gif/GifDecoder;->framePointer:I

    sub-int/2addr v5, v2

    if-ltz v5, :cond_66

    .line 327
    iget-object v6, p0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    iget-object v6, v6, Lcom/chipsea/view/gif/GifHeader;->frames:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chipsea/view/gif/GifFrame;

    goto :goto_75

    .line 329
    :cond_66
    iget-object v5, p0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    iget-object v5, v5, Lcom/chipsea/view/gif/GifHeader;->frames:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/view/gif/GifDecoder;->getFrameCount()I

    move-result v6

    sub-int/2addr v6, v2

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chipsea/view/gif/GifFrame;

    .line 332
    :goto_75
    iget-object v6, p0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    iget v6, v6, Lcom/chipsea/view/gif/GifHeader;->bgColor:I

    .line 335
    iget-object v7, v4, Lcom/chipsea/view/gif/GifFrame;->lct:[I

    if-nez v7, :cond_84

    .line 336
    iget-object v7, p0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    iget-object v7, v7, Lcom/chipsea/view/gif/GifHeader;->gct:[I

    iput-object v7, p0, Lcom/chipsea/view/gif/GifDecoder;->act:[I

    goto :goto_94

    .line 338
    :cond_84
    iget-object v7, v4, Lcom/chipsea/view/gif/GifFrame;->lct:[I

    iput-object v7, p0, Lcom/chipsea/view/gif/GifDecoder;->act:[I

    .line 339
    iget-object v7, p0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    iget v7, v7, Lcom/chipsea/view/gif/GifHeader;->bgIndex:I

    iget v8, v4, Lcom/chipsea/view/gif/GifFrame;->transIndex:I

    if-ne v7, v8, :cond_94

    .line 340
    iget-object v7, p0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    iput v0, v7, Lcom/chipsea/view/gif/GifHeader;->bgColor:I

    .line 345
    :cond_94
    :goto_94
    iget-boolean v7, v4, Lcom/chipsea/view/gif/GifFrame;->transparency:Z

    if-eqz v7, :cond_a5

    .line 346
    iget-object v7, p0, Lcom/chipsea/view/gif/GifDecoder;->act:[I

    iget v8, v4, Lcom/chipsea/view/gif/GifFrame;->transIndex:I

    aget v7, v7, v8

    .line 348
    iget-object v8, p0, Lcom/chipsea/view/gif/GifDecoder;->act:[I

    iget v9, v4, Lcom/chipsea/view/gif/GifFrame;->transIndex:I

    aput v0, v8, v9

    move v0, v7

    .line 350
    :cond_a5
    iget-object v7, p0, Lcom/chipsea/view/gif/GifDecoder;->act:[I

    if-nez v7, :cond_ba

    .line 351
    sget-object v0, Lcom/chipsea/view/gif/GifDecoder;->TAG:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_b6

    const-string v1, "No Valid Color Table"

    .line 352
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 355
    :cond_b6
    iput v2, p0, Lcom/chipsea/view/gif/GifDecoder;->status:I
    :try_end_b8
    .catchall {:try_start_1 .. :try_end_b8} :catchall_f0

    .line 356
    monitor-exit p0

    return-object v3

    .line 360
    :cond_ba
    :try_start_ba
    invoke-direct {p0, v4, v5}, Lcom/chipsea/view/gif/GifDecoder;->setPixels(Lcom/chipsea/view/gif/GifFrame;Lcom/chipsea/view/gif/GifFrame;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 363
    iget-boolean v2, v4, Lcom/chipsea/view/gif/GifFrame;->transparency:Z

    if-eqz v2, :cond_c8

    .line 364
    iget-object v2, p0, Lcom/chipsea/view/gif/GifDecoder;->act:[I

    iget v3, v4, Lcom/chipsea/view/gif/GifFrame;->transIndex:I

    aput v0, v2, v3

    .line 366
    :cond_c8
    iget-object v0, p0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    iput v6, v0, Lcom/chipsea/view/gif/GifHeader;->bgColor:I
    :try_end_cc
    .catchall {:try_start_ba .. :try_end_cc} :catchall_f0

    .line 368
    monitor-exit p0

    return-object v1

    .line 316
    :cond_ce
    :goto_ce
    :try_start_ce
    sget-object v0, Lcom/chipsea/view/gif/GifDecoder;->TAG:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_ee

    .line 317
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unable to decode frame, status="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/chipsea/view/gif/GifDecoder;->status:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ee
    .catchall {:try_start_ce .. :try_end_ee} :catchall_f0

    .line 319
    :cond_ee
    monitor-exit p0

    return-object v3

    :catchall_f0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method getStatus()I
    .registers 2

    .line 224
    iget v0, p0, Lcom/chipsea/view/gif/GifDecoder;->status:I

    return v0
.end method

.method getWidth()I
    .registers 2

    .line 205
    iget-object v0, p0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    iget v0, v0, Lcom/chipsea/view/gif/GifHeader;->width:I

    return v0
.end method

.method read(Ljava/io/InputStream;I)I
    .registers 8

    if-eqz p1, :cond_32

    const/16 v0, 0x4000

    if-lez p2, :cond_9

    add-int/lit16 p2, p2, 0x1000

    goto :goto_b

    :cond_9
    const/16 p2, 0x4000

    .line 381
    :goto_b
    :try_start_b
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1, p2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    new-array p2, v0, [B

    :goto_12
    const/4 v2, 0x0

    .line 384
    invoke-virtual {p1, p2, v2, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1e

    .line 385
    invoke-virtual {v1, p2, v2, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_12

    .line 387
    :cond_1e
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 389
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/chipsea/view/gif/GifDecoder;->read([B)I
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_28} :catch_29

    goto :goto_35

    :catch_29
    move-exception p2

    .line 391
    sget-object v0, Lcom/chipsea/view/gif/GifDecoder;->TAG:Ljava/lang/String;

    const-string v1, "Error reading data from stream"

    invoke-static {v0, v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_35

    :cond_32
    const/4 p2, 0x2

    .line 394
    iput p2, p0, Lcom/chipsea/view/gif/GifDecoder;->status:I

    :goto_35
    if-eqz p1, :cond_43

    .line 399
    :try_start_37
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3a
    .catch Ljava/io/IOException; {:try_start_37 .. :try_end_3a} :catch_3b

    goto :goto_43

    :catch_3b
    move-exception p1

    .line 402
    sget-object p2, Lcom/chipsea/view/gif/GifDecoder;->TAG:Ljava/lang/String;

    const-string v0, "Error closing stream"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 405
    :cond_43
    :goto_43
    iget p1, p0, Lcom/chipsea/view/gif/GifDecoder;->status:I

    return p1
.end method

.method declared-synchronized read([B)I
    .registers 3

    monitor-enter p0

    .line 487
    :try_start_1
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifDecoder;->getHeaderParser()Lcom/chipsea/view/gif/GifHeaderParser;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/chipsea/view/gif/GifHeaderParser;->setData([B)Lcom/chipsea/view/gif/GifHeaderParser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/view/gif/GifHeaderParser;->parseHeader()Lcom/chipsea/view/gif/GifHeader;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    if-eqz p1, :cond_14

    .line 489
    invoke-virtual {p0, v0, p1}, Lcom/chipsea/view/gif/GifDecoder;->setData(Lcom/chipsea/view/gif/GifHeader;[B)V

    .line 492
    :cond_14
    iget p1, p0, Lcom/chipsea/view/gif/GifDecoder;->status:I
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_18

    monitor-exit p0

    return p1

    :catchall_18
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method resetFrameIndex()V
    .registers 2

    const/4 v0, -0x1

    .line 282
    iput v0, p0, Lcom/chipsea/view/gif/GifDecoder;->framePointer:I

    return-void
.end method

.method declared-synchronized setData(Lcom/chipsea/view/gif/GifHeader;Ljava/nio/ByteBuffer;)V
    .registers 4

    monitor-enter p0

    const/4 v0, 0x1

    .line 435
    :try_start_2
    invoke-virtual {p0, p1, p2, v0}, Lcom/chipsea/view/gif/GifDecoder;->setData(Lcom/chipsea/view/gif/GifHeader;Ljava/nio/ByteBuffer;I)V
    :try_end_5
    .catchall {:try_start_2 .. :try_end_5} :catchall_7

    .line 436
    monitor-exit p0

    return-void

    :catchall_7
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized setData(Lcom/chipsea/view/gif/GifHeader;Ljava/nio/ByteBuffer;I)V
    .registers 6

    monitor-enter p0

    if-lez p3, :cond_6b

    .line 443
    :try_start_3
    invoke-static {p3}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result p3

    const/4 v0, 0x0

    .line 444
    iput v0, p0, Lcom/chipsea/view/gif/GifDecoder;->status:I

    .line 445
    iput-object p1, p0, Lcom/chipsea/view/gif/GifDecoder;->header:Lcom/chipsea/view/gif/GifHeader;

    .line 446
    iput-boolean v0, p0, Lcom/chipsea/view/gif/GifDecoder;->isFirstFrameTransparent:Z

    const/4 v1, -0x1

    .line 447
    iput v1, p0, Lcom/chipsea/view/gif/GifDecoder;->framePointer:I

    .line 449
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->asReadOnlyBuffer()Ljava/nio/ByteBuffer;

    move-result-object p2

    iput-object p2, p0, Lcom/chipsea/view/gif/GifDecoder;->rawData:Ljava/nio/ByteBuffer;

    .line 450
    invoke-virtual {p2, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 451
    iget-object p2, p0, Lcom/chipsea/view/gif/GifDecoder;->rawData:Ljava/nio/ByteBuffer;

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p2, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 454
    iput-boolean v0, p0, Lcom/chipsea/view/gif/GifDecoder;->savePrevious:Z

    .line 455
    iget-object p2, p1, Lcom/chipsea/view/gif/GifHeader;->frames:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_29
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3d

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/gif/GifFrame;

    .line 456
    iget v0, v0, Lcom/chipsea/view/gif/GifFrame;->dispose:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_29

    const/4 p2, 0x1

    .line 457
    iput-boolean p2, p0, Lcom/chipsea/view/gif/GifDecoder;->savePrevious:Z

    .line 462
    :cond_3d
    iput p3, p0, Lcom/chipsea/view/gif/GifDecoder;->sampleSize:I

    .line 466
    iget-object p2, p0, Lcom/chipsea/view/gif/GifDecoder;->bitmapProvider:Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;

    iget v0, p1, Lcom/chipsea/view/gif/GifHeader;->width:I

    iget v1, p1, Lcom/chipsea/view/gif/GifHeader;->height:I

    mul-int v0, v0, v1

    invoke-interface {p2, v0}, Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;->obtainByteArray(I)[B

    move-result-object p2

    iput-object p2, p0, Lcom/chipsea/view/gif/GifDecoder;->mainPixels:[B

    .line 467
    iget-object p2, p0, Lcom/chipsea/view/gif/GifDecoder;->bitmapProvider:Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;

    iget v0, p1, Lcom/chipsea/view/gif/GifHeader;->width:I

    div-int/2addr v0, p3

    iget v1, p1, Lcom/chipsea/view/gif/GifHeader;->height:I

    div-int/2addr v1, p3

    mul-int v0, v0, v1

    .line 468
    invoke-interface {p2, v0}, Lcom/chipsea/view/gif/GifDecoder$BitmapProvider;->obtainIntArray(I)[I

    move-result-object p2

    iput-object p2, p0, Lcom/chipsea/view/gif/GifDecoder;->mainScratch:[I

    .line 469
    iget p2, p1, Lcom/chipsea/view/gif/GifHeader;->width:I

    div-int/2addr p2, p3

    iput p2, p0, Lcom/chipsea/view/gif/GifDecoder;->downsampledWidth:I

    .line 470
    iget p1, p1, Lcom/chipsea/view/gif/GifHeader;->height:I

    div-int/2addr p1, p3

    iput p1, p0, Lcom/chipsea/view/gif/GifDecoder;->downsampledHeight:I
    :try_end_67
    .catchall {:try_start_3 .. :try_end_67} :catchall_69

    .line 471
    monitor-exit p0

    return-void

    :catchall_69
    move-exception p1

    goto :goto_84

    .line 440
    :cond_6b
    :try_start_6b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Sample size must be >=0, not: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_84
    .catchall {:try_start_6b .. :try_end_84} :catchall_69

    :goto_84
    monitor-exit p0

    throw p1
.end method

.method declared-synchronized setData(Lcom/chipsea/view/gif/GifHeader;[B)V
    .registers 3

    monitor-enter p0

    .line 431
    :try_start_1
    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/chipsea/view/gif/GifDecoder;->setData(Lcom/chipsea/view/gif/GifHeader;Ljava/nio/ByteBuffer;)V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    .line 432
    monitor-exit p0

    return-void

    :catchall_a
    move-exception p1

    monitor-exit p0

    throw p1
.end method
