.class public Lcom/chipsea/btlib/protocal/syncChipseaInstruction;
.super Ljava/lang/Object;
.source "syncChipseaInstruction.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getAgeThroughBirthday(Ljava/lang/String;)I
    .registers 5

    .line 13
    new-instance v0, Ljava/text/SimpleDateFormat;

    .line 14
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    const-string v2, "yyyy-MM-dd"

    invoke-direct {v0, v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 15
    new-instance v1, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    .line 16
    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x4

    .line 18
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 19
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sub-int/2addr v0, p0

    return v0
.end method

.method private static mergePackageField(BB)B
    .registers 2

    shl-int/lit8 p0, p0, 0x4

    int-to-byte p0, p0

    or-int/2addr p0, p1

    int-to-byte p0, p0

    return p0
.end method

.method private static mergeSexAndAge(BB)B
    .registers 3

    const/4 v0, 0x1

    if-ne p0, v0, :cond_6

    or-int/lit16 p0, p1, 0x80

    goto :goto_8

    :cond_6
    and-int/lit8 p0, p1, 0x7f

    :goto_8
    int-to-byte p0, p0

    return p0
.end method

.method public static sycnAllRoleInfo_v11(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/btlib/protocal/RoleInfo;",
            ">;)",
            "Ljava/util/ArrayList<",
            "[B>;"
        }
    .end annotation

    .line 101
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 108
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    long-to-int v2, v1

    .line 110
    invoke-virtual/range {p0 .. p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x3

    const/16 v4, -0x36

    const/16 v5, 0x11

    const/4 v6, 0x5

    const/16 v7, 0x10

    const/4 v8, 0x2

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-ne v1, v11, :cond_6f

    move-object/from16 v1, p0

    .line 111
    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/btlib/protocal/RoleInfo;

    const/16 v12, 0x14

    new-array v12, v12, [B

    aput-byte v4, v12, v10

    aput-byte v5, v12, v11

    aput-byte v7, v12, v8

    aput-byte v7, v12, v3

    .line 118
    invoke-static {v11, v11}, Lcom/chipsea/btlib/protocal/syncChipseaInstruction;->mergePackageField(BB)B

    move-result v3

    aput-byte v3, v12, v9

    .line 127
    invoke-static {v12, v2, v6}, Lcom/chipsea/btlib/util/BytesUtil;->putInt([BII)V

    const/16 v2, 0x9

    aput-byte v10, v12, v2

    const/16 v2, 0xa

    aput-byte v10, v12, v2

    .line 131
    iget v2, v1, Lcom/chipsea/btlib/protocal/RoleInfo;->roleId:I

    const/16 v3, 0xb

    invoke-static {v12, v2, v3}, Lcom/chipsea/btlib/util/BytesUtil;->putInt([BII)V

    const/16 v2, 0xf

    .line 132
    iget-byte v3, v1, Lcom/chipsea/btlib/protocal/RoleInfo;->sex:B

    iget-byte v4, v1, Lcom/chipsea/btlib/protocal/RoleInfo;->age:B

    invoke-static {v3, v4}, Lcom/chipsea/btlib/protocal/syncChipseaInstruction;->mergeSexAndAge(BB)B

    move-result v3

    aput-byte v3, v12, v2

    .line 133
    iget-byte v2, v1, Lcom/chipsea/btlib/protocal/RoleInfo;->height:B

    aput-byte v2, v12, v7

    .line 134
    iget-short v1, v1, Lcom/chipsea/btlib/protocal/RoleInfo;->weight:S

    invoke-static {v12, v1, v5}, Lcom/chipsea/btlib/util/BytesUtil;->putShort([BSI)V

    const/16 v1, 0x13

    const/16 v2, 0x12

    .line 135
    invoke-static {v12, v11, v2}, Lcom/chipsea/btlib/util/BytesUtil;->getDatasXor([BII)B

    move-result v2

    aput-byte v2, v12, v1

    .line 136
    invoke-virtual {v0, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_f9

    :cond_6f
    move-object/from16 v1, p0

    .line 139
    invoke-virtual/range {p0 .. p0}, Ljava/util/ArrayList;->size()I

    move-result v12

    mul-int/lit8 v12, v12, 0x8

    const/4 v13, 0x6

    add-int/2addr v12, v13

    .line 140
    new-array v14, v12, [B

    .line 147
    invoke-static {v14, v2, v10}, Lcom/chipsea/btlib/util/BytesUtil;->putInt([BII)V

    .line 148
    aput-byte v10, v14, v9

    .line 149
    aput-byte v10, v14, v6

    .line 151
    invoke-virtual/range {p0 .. p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_86
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/btlib/protocal/RoleInfo;

    .line 152
    iget v15, v2, Lcom/chipsea/btlib/protocal/RoleInfo;->roleId:I

    invoke-static {v14, v15, v13}, Lcom/chipsea/btlib/util/BytesUtil;->putInt([BII)V

    add-int/2addr v13, v9

    .line 154
    iget-byte v15, v2, Lcom/chipsea/btlib/protocal/RoleInfo;->sex:B

    iget-byte v6, v2, Lcom/chipsea/btlib/protocal/RoleInfo;->age:B

    invoke-static {v15, v6}, Lcom/chipsea/btlib/protocal/syncChipseaInstruction;->mergeSexAndAge(BB)B

    move-result v6

    aput-byte v6, v14, v13

    add-int/2addr v13, v11

    .line 156
    iget-byte v6, v2, Lcom/chipsea/btlib/protocal/RoleInfo;->height:B

    aput-byte v6, v14, v13

    add-int/2addr v13, v11

    .line 158
    iget-short v2, v2, Lcom/chipsea/btlib/protocal/RoleInfo;->weight:S

    invoke-static {v14, v2, v13}, Lcom/chipsea/btlib/util/BytesUtil;->putShort([BSI)V

    add-int/2addr v13, v8

    const/4 v6, 0x5

    goto :goto_86

    .line 165
    :cond_b0
    div-int/lit8 v1, v12, 0xe

    const/16 v2, 0xe

    .line 166
    rem-int/2addr v12, v2

    if-lez v12, :cond_b9

    add-int/lit8 v1, v1, 0x1

    :cond_b9
    const/4 v6, 0x0

    :goto_ba
    if-ge v6, v1, :cond_f9

    add-int/lit8 v13, v1, -0x1

    if-ne v6, v13, :cond_c5

    if-nez v12, :cond_c3

    goto :goto_c5

    :cond_c3
    move v13, v12

    goto :goto_c7

    :cond_c5
    :goto_c5
    const/16 v13, 0xe

    :goto_c7
    add-int/lit8 v15, v13, 0x6

    .line 179
    new-array v15, v15, [B

    .line 180
    aput-byte v4, v15, v10

    .line 181
    aput-byte v5, v15, v11

    add-int/lit8 v2, v13, 0x2

    int-to-byte v2, v2

    .line 182
    aput-byte v2, v15, v8

    .line 183
    aput-byte v7, v15, v3

    add-int/lit8 v2, v6, 0x1

    int-to-byte v3, v2

    int-to-byte v4, v1

    .line 184
    invoke-static {v3, v4}, Lcom/chipsea/btlib/protocal/syncChipseaInstruction;->mergePackageField(BB)B

    move-result v3

    aput-byte v3, v15, v9

    mul-int/lit8 v6, v6, 0xe

    const/4 v3, 0x5

    .line 187
    invoke-static {v14, v6, v15, v3, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v13, v3

    add-int/lit8 v4, v13, -0x1

    .line 189
    invoke-static {v15, v11, v4}, Lcom/chipsea/btlib/util/BytesUtil;->getDatasXor([BII)B

    move-result v4

    aput-byte v4, v15, v13

    .line 190
    invoke-virtual {v0, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v6, v2

    const/16 v2, 0xe

    const/4 v3, 0x3

    const/16 v4, -0x36

    goto :goto_ba

    :cond_f9
    :goto_f9
    return-object v0
.end method

.method public static sycnRetrieveHistoryData_v11()[B
    .registers 6

    const/16 v0, 0x14

    new-array v1, v0, [B

    const/16 v2, -0x36

    const/4 v3, 0x0

    aput-byte v2, v1, v3

    const/4 v2, 0x1

    const/16 v4, 0x11

    aput-byte v4, v1, v2

    const/4 v5, 0x2

    aput-byte v5, v1, v5

    const/4 v5, 0x3

    aput-byte v4, v1, v5

    const/4 v4, 0x4

    aput-byte v2, v1, v4

    .line 69
    invoke-static {v1, v2, v4}, Lcom/chipsea/btlib/util/BytesUtil;->getDatasXor([BII)B

    move-result v2

    const/4 v4, 0x5

    aput-byte v2, v1, v4

    const/4 v2, 0x6

    :goto_1f
    if-ge v2, v0, :cond_26

    .line 71
    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    :cond_26
    return-object v1
.end method

.method public static syncRoleInfo_v10(IBBLjava/lang/String;)[B
    .registers 15

    const/16 v0, 0x14

    new-array v0, v0, [B

    .line 214
    new-instance v1, Ljava/text/SimpleDateFormat;

    .line 215
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    const-string v3, "yy:MM:dd:HH:mm:ss"

    invoke-direct {v1, v3, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 216
    new-instance v2, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-direct {v2, v3, v4}, Ljava/util/Date;-><init>(J)V

    .line 217
    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ":"

    .line 218
    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/16 v2, -0x36

    const/4 v3, 0x0

    aput-byte v2, v0, v3

    const/4 v2, 0x1

    const/16 v4, 0x10

    aput-byte v4, v0, v2

    const/4 v5, 0x2

    const/16 v6, 0xe

    aput-byte v6, v0, v5

    const/4 v7, 0x3

    aput-byte v2, v0, v7

    .line 224
    aget-object v8, v1, v3

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/4 v9, 0x4

    aput-byte v8, v0, v9

    .line 225
    aget-object v8, v1, v2

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/4 v10, 0x5

    aput-byte v8, v0, v10

    .line 226
    aget-object v5, v1, v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    const/4 v8, 0x6

    aput-byte v5, v0, v8

    .line 227
    aget-object v5, v1, v7

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    const/4 v7, 0x7

    aput-byte v5, v0, v7

    .line 228
    aget-object v5, v1, v9

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    const/16 v7, 0x8

    aput-byte v5, v0, v7

    .line 229
    aget-object v1, v1, v10

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/16 v5, 0x9

    aput-byte v1, v0, v5

    const/16 v1, 0xa

    .line 230
    invoke-static {v0, p0, v1}, Lcom/chipsea/btlib/util/BytesUtil;->putInt([BII)V

    and-int/lit16 p0, p1, 0xff

    int-to-byte p0, p0

    aput-byte p0, v0, v6

    .line 232
    invoke-static {p3}, Lcom/chipsea/btlib/protocal/syncChipseaInstruction;->getAgeThroughBirthday(Ljava/lang/String;)I

    move-result p0

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    const/16 p1, 0xf

    aput-byte p0, v0, p1

    and-int/lit16 p0, p2, 0xff

    int-to-byte p0, p0

    aput-byte p0, v0, v4

    .line 234
    invoke-static {v0, v2, v4}, Lcom/chipsea/btlib/util/BytesUtil;->getDatasXor([BII)B

    move-result p0

    const/16 p1, 0x11

    aput-byte p0, v0, p1

    const/16 p0, 0x12

    aput-byte v3, v0, p0

    const/16 p0, 0x13

    aput-byte v3, v0, p0

    return-object v0
.end method

.method public static syncSelectedUserId(I)[B
    .registers 5

    const/16 v0, 0x9

    new-array v0, v0, [B

    const/4 v1, 0x0

    const/16 v2, -0x36

    aput-byte v2, v0, v1

    const/16 v1, 0x11

    const/4 v2, 0x1

    aput-byte v1, v0, v2

    const/4 v1, 0x2

    const/4 v3, 0x5

    aput-byte v3, v0, v1

    const/4 v1, 0x3

    const/16 v3, 0x15

    aput-byte v3, v0, v1

    const/4 v1, 0x4

    .line 88
    invoke-static {v0, p0, v1}, Lcom/chipsea/btlib/util/BytesUtil;->putInt([BII)V

    const/4 p0, 0x7

    .line 89
    invoke-static {v0, v2, p0}, Lcom/chipsea/btlib/util/BytesUtil;->getDatasXor([BII)B

    move-result p0

    const/16 v1, 0x8

    aput-byte p0, v0, v1

    return-object v0
.end method
