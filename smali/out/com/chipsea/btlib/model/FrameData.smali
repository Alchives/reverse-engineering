.class public Lcom/chipsea/btlib/model/FrameData;
.super Ljava/lang/Object;
.source "FrameData.java"


# instance fields
.field private data:[B

.field private deviceType:B

.field private full:[B

.field private insCmd:B


# direct methods
.method public constructor <init>(BB[B)V
    .registers 7

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    invoke-direct {p0, p1}, Lcom/chipsea/btlib/model/FrameData;->setDeviceType(B)V

    .line 21
    invoke-direct {p0, p2}, Lcom/chipsea/btlib/model/FrameData;->setInsCmd(B)V

    .line 22
    invoke-direct {p0, p3}, Lcom/chipsea/btlib/model/FrameData;->setDatas([B)V

    .line 26
    invoke-virtual {p0}, Lcom/chipsea/btlib/model/FrameData;->length()I

    move-result v0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/chipsea/btlib/model/FrameData;->full:[B

    const/4 v1, 0x0

    .line 29
    aput-byte p1, v0, v1

    const/4 p1, 0x1

    .line 32
    aput-byte p2, v0, p1

    const/4 p2, 0x2

    .line 35
    :goto_1b
    array-length v0, p3

    if-ge v1, v0, :cond_28

    .line 36
    iget-object v0, p0, Lcom/chipsea/btlib/model/FrameData;->full:[B

    aget-byte v2, p3, v1

    aput-byte v2, v0, p2

    add-int/lit8 v1, v1, 0x1

    add-int/2addr p2, p1

    goto :goto_1b

    :cond_28
    return-void
.end method

.method private setDatas([B)V
    .registers 2

    .line 50
    iput-object p1, p0, Lcom/chipsea/btlib/model/FrameData;->data:[B

    return-void
.end method

.method private setDeviceType(B)V
    .registers 2

    .line 42
    iput-byte p1, p0, Lcom/chipsea/btlib/model/FrameData;->deviceType:B

    return-void
.end method

.method private setInsCmd(B)V
    .registers 2

    .line 46
    iput-byte p1, p0, Lcom/chipsea/btlib/model/FrameData;->insCmd:B

    return-void
.end method


# virtual methods
.method public getDatas()[B
    .registers 2

    .line 62
    iget-object v0, p0, Lcom/chipsea/btlib/model/FrameData;->data:[B

    return-object v0
.end method

.method public getDatasXor()B
    .registers 5

    .line 84
    iget-byte v0, p0, Lcom/chipsea/btlib/model/FrameData;->deviceType:B

    .line 85
    iget-byte v1, p0, Lcom/chipsea/btlib/model/FrameData;->insCmd:B

    xor-int/2addr v0, v1

    int-to-byte v0, v0

    const/4 v1, 0x0

    .line 86
    :goto_7
    iget-object v2, p0, Lcom/chipsea/btlib/model/FrameData;->data:[B

    array-length v3, v2

    if-ge v1, v3, :cond_13

    .line 87
    aget-byte v2, v2, v1

    xor-int/2addr v0, v2

    int-to-byte v0, v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_13
    return v0
.end method

.method public getDeviceType()B
    .registers 2

    .line 54
    iget-byte v0, p0, Lcom/chipsea/btlib/model/FrameData;->deviceType:B

    return v0
.end method

.method public getFull()[B
    .registers 2

    .line 66
    iget-object v0, p0, Lcom/chipsea/btlib/model/FrameData;->full:[B

    return-object v0
.end method

.method public getInsCmd()B
    .registers 2

    .line 58
    iget-byte v0, p0, Lcom/chipsea/btlib/model/FrameData;->insCmd:B

    return v0
.end method

.method public length()I
    .registers 2

    .line 74
    iget-object v0, p0, Lcom/chipsea/btlib/model/FrameData;->data:[B

    array-length v0, v0

    add-int/lit8 v0, v0, 0x2

    return v0
.end method
