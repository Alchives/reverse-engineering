.class public Lcom/chipsea/btlib/protocal/syncJdInstruction;
.super Ljava/lang/Object;
.source "syncJdInstruction.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static syncDeviceInformation()[B
    .registers 5

    const/16 v0, 0x14

    new-array v1, v0, [B

    const/4 v2, 0x0

    aput-byte v2, v1, v2

    const/16 v3, -0x10

    const/4 v4, 0x1

    aput-byte v3, v1, v4

    const/4 v3, 0x2

    :goto_d
    if-ge v3, v0, :cond_14

    .line 32
    aput-byte v2, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    :cond_14
    return-object v1
.end method

.method public static syncUserInformation(BBS)[B
    .registers 9

    const/16 v0, 0x14

    new-array v1, v0, [B

    const/4 v2, 0x0

    aput-byte v2, v1, v2

    const/16 v3, -0xf

    const/4 v4, 0x1

    aput-byte v3, v1, v4

    const/4 v3, 0x2

    const/4 v5, 0x5

    aput-byte v5, v1, v3

    const/4 v3, 0x3

    aput-byte v4, v1, v3

    const/4 v3, 0x4

    aput-byte p0, v1, v3

    aput-byte p1, v1, v5

    .line 15
    invoke-static {p2}, Lcom/chipsea/btlib/util/BytesUtil;->shortToByteArray(S)[B

    move-result-object p0

    .line 16
    aget-byte p1, p0, v2

    const/4 p2, 0x6

    aput-byte p1, v1, p2

    .line 17
    aget-byte p0, p0, v4

    const/4 p1, 0x7

    aput-byte p0, v1, p1

    const/16 p0, 0x8

    :goto_28
    if-ge p0, v0, :cond_2f

    .line 20
    aput-byte v2, v1, p0

    add-int/lit8 p0, p0, 0x1

    goto :goto_28

    :cond_2f
    return-object v1
.end method
