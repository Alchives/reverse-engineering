.class public Lcom/chipsea/btlib/protocal/syncLXInstruction;
.super Ljava/lang/Object;
.source "syncLXInstruction.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static GetMeasureData()[B
    .registers 1

    const/4 v0, 0x6

    new-array v0, v0, [B

    .line 63
    fill-array-data v0, :array_8

    return-object v0

    nop

    :array_8
    .array-data 1
        0x10t
        0x4t
        0x48t
        0x1t
        0x1t
        0x1t
    .end array-data
.end method

.method public static InitReply()[B
    .registers 6

    .line 50
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    long-to-int v1, v0

    const/16 v0, 0xa

    new-array v2, v0, [B

    const/16 v3, 0x10

    const/4 v4, 0x0

    aput-byte v3, v2, v4

    const/4 v3, 0x1

    const/16 v5, 0x8

    aput-byte v5, v2, v3

    const/4 v3, 0x2

    aput-byte v4, v2, v3

    const/4 v3, 0x3

    aput-byte v0, v2, v3

    const/4 v0, 0x4

    const/16 v3, 0x18

    aput-byte v3, v2, v0

    const/4 v0, 0x5

    .line 57
    invoke-static {v2, v1, v0}, Lcom/chipsea/btlib/util/BytesUtil;->putInt([BII)V

    const/16 v0, 0x9

    const/16 v1, 0x50

    aput-byte v1, v2, v0

    return-object v2
.end method

.method public static LoginReply([B)[B
    .registers 11

    const/16 v0, 0xd

    new-array v0, v0, [B

    const/16 v1, 0x10

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    const/4 v1, 0x1

    const/16 v3, 0xb

    aput-byte v3, v0, v1

    const/4 v4, 0x2

    aput-byte v2, v0, v4

    const/4 v5, 0x3

    const/16 v6, 0x8

    aput-byte v6, v0, v5

    const/4 v7, 0x4

    aput-byte v1, v0, v7

    .line 35
    aget-byte v8, p0, v2

    const/4 v9, 0x5

    aput-byte v8, v0, v9

    .line 36
    aget-byte v1, p0, v1

    const/4 v8, 0x6

    aput-byte v1, v0, v8

    .line 37
    aget-byte v1, p0, v4

    const/4 v8, 0x7

    aput-byte v1, v0, v8

    .line 38
    aget-byte v1, p0, v5

    aput-byte v1, v0, v6

    .line 39
    aget-byte v1, p0, v7

    const/16 v5, 0x9

    aput-byte v1, v0, v5

    .line 40
    aget-byte p0, p0, v9

    const/16 v1, 0xa

    aput-byte p0, v0, v1

    aput-byte v2, v0, v3

    const/16 p0, 0xc

    aput-byte v4, v0, p0

    return-object v0
.end method

.method public static Register(Ljava/lang/String;)[B
    .registers 9

    const/16 v0, 0xb

    new-array v0, v0, [B

    const/16 v1, 0x10

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    const/4 v1, 0x1

    const/16 v3, 0x9

    aput-byte v3, v0, v1

    const/4 v4, 0x2

    aput-byte v2, v0, v4

    const/4 v5, 0x3

    aput-byte v1, v0, v5

    .line 16
    invoke-static {p0}, Lcom/chipsea/btlib/util/BytesUtil;->getMacBytes(Ljava/lang/String;)[B

    move-result-object v6

    aget-byte v2, v6, v2

    const/4 v6, 0x4

    aput-byte v2, v0, v6

    .line 17
    invoke-static {p0}, Lcom/chipsea/btlib/util/BytesUtil;->getMacBytes(Ljava/lang/String;)[B

    move-result-object v2

    aget-byte v2, v2, v1

    const/4 v7, 0x5

    aput-byte v2, v0, v7

    .line 18
    invoke-static {p0}, Lcom/chipsea/btlib/util/BytesUtil;->getMacBytes(Ljava/lang/String;)[B

    move-result-object v2

    aget-byte v2, v2, v4

    const/4 v4, 0x6

    aput-byte v2, v0, v4

    .line 19
    invoke-static {p0}, Lcom/chipsea/btlib/util/BytesUtil;->getMacBytes(Ljava/lang/String;)[B

    move-result-object v2

    aget-byte v2, v2, v5

    const/4 v4, 0x7

    aput-byte v2, v0, v4

    .line 20
    invoke-static {p0}, Lcom/chipsea/btlib/util/BytesUtil;->getMacBytes(Ljava/lang/String;)[B

    move-result-object v2

    aget-byte v2, v2, v6

    const/16 v4, 0x8

    aput-byte v2, v0, v4

    .line 21
    invoke-static {p0}, Lcom/chipsea/btlib/util/BytesUtil;->getMacBytes(Ljava/lang/String;)[B

    move-result-object p0

    aget-byte p0, p0, v7

    aput-byte p0, v0, v3

    const/16 p0, 0xa

    aput-byte v1, v0, p0

    return-object v0
.end method
