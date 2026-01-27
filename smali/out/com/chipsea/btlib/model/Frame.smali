.class public Lcom/chipsea/btlib/model/Frame;
.super Ljava/lang/Object;
.source "Frame.java"


# static fields
.field private static startByte:B = -0x36t


# instance fields
.field private checkByte:B

.field private dataArea:Lcom/chipsea/btlib/model/FrameData;

.field private dataAreaLen:B

.field private frameFull:[B

.field private frameVers:B


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(BLcom/chipsea/btlib/model/FrameData;)V
    .registers 6

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    invoke-direct {p0, p1}, Lcom/chipsea/btlib/model/Frame;->setFrameVers(B)V

    .line 26
    invoke-virtual {p2}, Lcom/chipsea/btlib/model/FrameData;->length()I

    move-result v0

    int-to-byte v0, v0

    invoke-direct {p0, v0}, Lcom/chipsea/btlib/model/Frame;->setDataAreaLen(B)V

    .line 27
    invoke-direct {p0, p2}, Lcom/chipsea/btlib/model/Frame;->setDatasArea(Lcom/chipsea/btlib/model/FrameData;)V

    .line 31
    iget-byte v0, p0, Lcom/chipsea/btlib/model/Frame;->dataAreaLen:B

    xor-int/2addr v0, p1

    int-to-byte v0, v0

    .line 32
    invoke-virtual {p2}, Lcom/chipsea/btlib/model/FrameData;->getDatasXor()B

    move-result v1

    xor-int/2addr v0, v1

    int-to-byte v0, v0

    .line 33
    invoke-direct {p0, v0}, Lcom/chipsea/btlib/model/Frame;->setCheckByte(B)V

    .line 38
    invoke-virtual {p0}, Lcom/chipsea/btlib/model/Frame;->length()I

    move-result v0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/chipsea/btlib/model/Frame;->frameFull:[B

    .line 40
    sget-byte v1, Lcom/chipsea/btlib/model/Frame;->startByte:B

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    const/4 v1, 0x1

    .line 43
    aput-byte p1, v0, v1

    .line 46
    iget-byte p1, p0, Lcom/chipsea/btlib/model/Frame;->dataAreaLen:B

    const/4 v1, 0x2

    aput-byte p1, v0, v1

    const/4 p1, 0x3

    .line 49
    :goto_34
    invoke-virtual {p2}, Lcom/chipsea/btlib/model/FrameData;->length()I

    move-result v0

    if-ge v2, v0, :cond_49

    .line 50
    iget-object v0, p0, Lcom/chipsea/btlib/model/Frame;->frameFull:[B

    invoke-virtual {p2}, Lcom/chipsea/btlib/model/FrameData;->getFull()[B

    move-result-object v1

    aget-byte v1, v1, v2

    aput-byte v1, v0, p1

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 p1, p1, 0x1

    goto :goto_34

    .line 53
    :cond_49
    iget-object p2, p0, Lcom/chipsea/btlib/model/Frame;->frameFull:[B

    iget-byte v0, p0, Lcom/chipsea/btlib/model/Frame;->checkByte:B

    aput-byte v0, p2, p1

    return-void
.end method

.method public constructor <init>([B)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;
        }
    .end annotation

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_68

    const/4 v0, 0x0

    .line 64
    aget-byte v0, p1, v0

    const/16 v1, -0x36

    if-ne v0, v1, :cond_60

    const/4 v0, 0x2

    .line 66
    aget-byte v1, p1, v0

    array-length v2, p1

    const/4 v3, 0x4

    sub-int/2addr v2, v3

    if-ne v1, v2, :cond_58

    const/4 v1, 0x1

    .line 73
    aget-byte v2, p1, v1

    invoke-direct {p0, v2}, Lcom/chipsea/btlib/model/Frame;->setFrameVers(B)V

    .line 74
    aget-byte v2, p1, v0

    invoke-direct {p0, v2}, Lcom/chipsea/btlib/model/Frame;->setDataAreaLen(B)V

    .line 75
    array-length v2, p1

    sub-int/2addr v2, v1

    aget-byte v2, p1, v2

    invoke-direct {p0, v2}, Lcom/chipsea/btlib/model/Frame;->setCheckByte(B)V

    const/4 v2, 0x5

    .line 79
    aget-byte v4, p1, v0

    sub-int/2addr v4, v0

    invoke-static {p1, v2, v4}, Lcom/chipsea/btlib/util/BytesUtil;->subBytes([BII)[B

    move-result-object v2

    .line 81
    new-instance v4, Lcom/chipsea/btlib/model/FrameData;

    const/4 v5, 0x3

    aget-byte v5, p1, v5

    aget-byte v3, p1, v3

    invoke-direct {v4, v5, v3, v2}, Lcom/chipsea/btlib/model/FrameData;-><init>(BB[B)V

    .line 83
    invoke-direct {p0, v4}, Lcom/chipsea/btlib/model/Frame;->setDatasArea(Lcom/chipsea/btlib/model/FrameData;)V

    .line 86
    aget-byte v1, p1, v1

    .line 87
    aget-byte v0, p1, v0

    xor-int/2addr v0, v1

    int-to-byte v0, v0

    .line 88
    invoke-virtual {v4}, Lcom/chipsea/btlib/model/FrameData;->getDatasXor()B

    move-result v1

    xor-int/2addr v0, v1

    int-to-byte v0, v0

    .line 90
    invoke-virtual {p0}, Lcom/chipsea/btlib/model/Frame;->getCheckByte()B

    move-result v1

    if-ne v0, v1, :cond_50

    .line 95
    iput-object p1, p0, Lcom/chipsea/btlib/model/Frame;->frameFull:[B

    return-void

    .line 91
    :cond_50
    new-instance p1, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;

    const-string v0, "\u5e27\u683c\u5f0f\u9519\u8bef -- \u5b9e\u9645\u5f02\u6216\u503c\u4e0e\u83b7\u5f97\u5f02\u6216\u503c\u4e0d\u4e00\u81f4"

    invoke-direct {p1, v0}, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 67
    :cond_58
    new-instance p1, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;

    const-string v0, "\u5e27\u683c\u5f0f\u9519\u8bef -- \u6570\u636e\u957f\u5ea6\u4e0d\u5339\u914d"

    invoke-direct {p1, v0}, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 65
    :cond_60
    new-instance p1, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;

    const-string v0, "\u5e27\u683c\u5f0f\u9519\u8bef -- \u4e0d\u662f\u6b63\u786e\u7684\u5e27\u5934"

    invoke-direct {p1, v0}, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 63
    :cond_68
    new-instance p1, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;

    const-string v0, "\u5e27\u683c\u5f0f\u9519\u8bef -- \u5e27\u4e3a\u7a7a"

    invoke-direct {p1, v0}, Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private setCheckByte(B)V
    .registers 2

    .line 114
    iput-byte p1, p0, Lcom/chipsea/btlib/model/Frame;->checkByte:B

    return-void
.end method

.method private setDataAreaLen(B)V
    .registers 2

    .line 106
    iput-byte p1, p0, Lcom/chipsea/btlib/model/Frame;->dataAreaLen:B

    return-void
.end method

.method private setDatasArea(Lcom/chipsea/btlib/model/FrameData;)V
    .registers 2

    .line 110
    iput-object p1, p0, Lcom/chipsea/btlib/model/Frame;->dataArea:Lcom/chipsea/btlib/model/FrameData;

    return-void
.end method

.method private setFrameVers(B)V
    .registers 2

    .line 102
    iput-byte p1, p0, Lcom/chipsea/btlib/model/Frame;->frameVers:B

    return-void
.end method


# virtual methods
.method public getCheckByte()B
    .registers 2

    .line 131
    iget-byte v0, p0, Lcom/chipsea/btlib/model/Frame;->checkByte:B

    return v0
.end method

.method public getDataAreaLen()B
    .registers 2

    .line 123
    iget-byte v0, p0, Lcom/chipsea/btlib/model/Frame;->dataAreaLen:B

    return v0
.end method

.method public getDatasArea()Lcom/chipsea/btlib/model/FrameData;
    .registers 2

    .line 127
    iget-object v0, p0, Lcom/chipsea/btlib/model/Frame;->dataArea:Lcom/chipsea/btlib/model/FrameData;

    return-object v0
.end method

.method public getFrameFull()[B
    .registers 2

    .line 135
    iget-object v0, p0, Lcom/chipsea/btlib/model/Frame;->frameFull:[B

    return-object v0
.end method

.method public getFrameVers()B
    .registers 2

    .line 119
    iget-byte v0, p0, Lcom/chipsea/btlib/model/Frame;->frameVers:B

    return v0
.end method

.method public length()I
    .registers 2

    .line 142
    iget-object v0, p0, Lcom/chipsea/btlib/model/Frame;->frameFull:[B

    array-length v0, v0

    return v0
.end method
