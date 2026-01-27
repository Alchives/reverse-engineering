.class public Lcom/chipsea/code/business/ScaleParser;
.super Lcom/chipsea/code/util/PrefsUtil;
.source "ScaleParser.java"


# static fields
.field private static final KEY_BLUETOOTH_STATE:Ljava/lang/String; = "cur_bluetooth_state"

.field public static final STATE_BLUETOOTH_BOUND:I = 0x1

.field public static final STATE_BLUETOOTH_UNBOUND:I

.field private static instance:Lcom/chipsea/code/business/ScaleParser;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 27
    invoke-direct {p0, p1}, Lcom/chipsea/code/util/PrefsUtil;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/chipsea/code/business/ScaleParser;
    .registers 3

    .line 30
    sget-object v0, Lcom/chipsea/code/business/ScaleParser;->instance:Lcom/chipsea/code/business/ScaleParser;

    if-nez v0, :cond_1b

    .line 31
    const-class v0, Lcom/chipsea/code/business/ScaleParser;

    monitor-enter v0

    .line 32
    :try_start_7
    sget-object v1, Lcom/chipsea/code/business/ScaleParser;->instance:Lcom/chipsea/code/business/ScaleParser;

    if-nez v1, :cond_16

    .line 33
    new-instance v1, Lcom/chipsea/code/business/ScaleParser;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/chipsea/code/business/ScaleParser;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/chipsea/code/business/ScaleParser;->instance:Lcom/chipsea/code/business/ScaleParser;

    .line 35
    :cond_16
    monitor-exit v0

    goto :goto_1b

    :catchall_18
    move-exception p0

    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_18

    throw p0

    .line 37
    :cond_1b
    :goto_1b
    sget-object p0, Lcom/chipsea/code/business/ScaleParser;->instance:Lcom/chipsea/code/business/ScaleParser;

    return-object p0
.end method


# virtual methods
.method public getBluetoothState()I
    .registers 3

    const-string v0, "cur_bluetooth_state"

    const/4 v1, 0x0

    .line 131
    invoke-virtual {p0, v0, v1}, Lcom/chipsea/code/business/ScaleParser;->getValue(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getCompanyId()I
    .registers 3

    .line 119
    invoke-virtual {p0}, Lcom/chipsea/code/business/ScaleParser;->getProductInfo()Lcom/chipsea/mode/json/JsonProductInfo;

    move-result-object v0

    .line 120
    invoke-virtual {p0}, Lcom/chipsea/code/business/ScaleParser;->getProductInfo()Lcom/chipsea/mode/json/JsonProductInfo;

    move-result-object v1

    if-nez v1, :cond_d

    const/16 v0, 0x17

    goto :goto_11

    :cond_d
    invoke-virtual {v0}, Lcom/chipsea/mode/json/JsonProductInfo;->getCompany_id()I

    move-result v0

    :goto_11
    return v0
.end method

.method public getProductInfo()Lcom/chipsea/mode/json/JsonProductInfo;
    .registers 3

    .line 46
    invoke-virtual {p0}, Lcom/chipsea/code/business/ScaleParser;->getProductMap()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p0}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/ScaleInfo;->getProduct_id()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/json/JsonProductInfo;

    return-object v0
.end method

.method public getProductMap()Ljava/util/Map;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chipsea/mode/json/JsonProductInfo;",
            ">;"
        }
    .end annotation

    const-string v0, "cur_fproduct_info_map"

    const-string v1, "{}"

    .line 62
    invoke-virtual {p0, v0, v1}, Lcom/chipsea/code/business/ScaleParser;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 63
    new-instance v1, Lcom/chipsea/code/business/ScaleParser$1;

    invoke-direct {v1, p0}, Lcom/chipsea/code/business/ScaleParser$1;-><init>(Lcom/chipsea/code/business/ScaleParser;)V

    invoke-static {v0, v1}, Lcom/chipsea/code/business/JsonMapper;->fromJson(Ljava/lang/String;Lcom/fasterxml/jackson/core/type/TypeReference;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    return-object v0
.end method

.method public getScale()Lcom/chipsea/mode/ScaleInfo;
    .registers 5

    const-string v0, "cur_scale_info"

    const-string v1, "{}"

    .line 98
    invoke-virtual {p0, v0, v1}, Lcom/chipsea/code/business/ScaleParser;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 99
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7d

    .line 100
    new-instance v0, Lcom/chipsea/mode/ScaleInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/ScaleInfo;-><init>()V

    const-string v1, "cur_scale_id"

    const-string v2, "0"

    .line 101
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/business/ScaleParser;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/ScaleInfo;->setId(I)V

    const-string v1, "cur_scale_name"

    .line 102
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/business/ScaleParser;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/ScaleInfo;->setName(Ljava/lang/String;)V

    const-string v1, "cur_scale_mac"

    .line 103
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/business/ScaleParser;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/ScaleInfo;->setMac(Ljava/lang/String;)V

    const-string v1, "cur_scale_type_id"

    const-string v3, "-1"

    .line 104
    invoke-virtual {p0, v1, v3}, Lcom/chipsea/code/business/ScaleParser;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/ScaleInfo;->setType_id(I)V

    const-string v1, "cur_scale_product_id"

    .line 105
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/business/ScaleParser;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/ScaleInfo;->setProduct_id(I)V

    const-string v1, "cur_scale_last_time"

    .line 107
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/business/ScaleParser;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/ScaleInfo;->setLast_time(Ljava/lang/String;)V

    const-string v1, "cur_scale_account_id"

    .line 108
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/business/ScaleParser;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/ScaleInfo;->setAccount_id(I)V

    const-string v1, "cur_scale_version"

    .line 110
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/business/ScaleParser;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/ScaleInfo;->setVersion(I)V

    const-string v1, "cur_scale_procotalType"

    .line 111
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/business/ScaleParser;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/ScaleInfo;->setProcotalType(Ljava/lang/String;)V

    return-object v0

    .line 114
    :cond_7d
    const-class v1, Lcom/chipsea/mode/ScaleInfo;

    invoke-static {v0, v1}, Lcom/chipsea/code/business/JsonMapper;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/ScaleInfo;

    return-object v0
.end method

.method public isBluetoothBounded()Z
    .registers 4

    .line 148
    invoke-virtual {p0}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/ScaleInfo;->getMac()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_29

    invoke-virtual {p0}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/ScaleInfo;->getMac()Ljava/lang/String;

    move-result-object v0

    const-string v2, "null"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29

    .line 149
    invoke-virtual {p0}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/ScaleInfo;->getMac()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 150
    :cond_29
    invoke-virtual {p0, v1}, Lcom/chipsea/code/business/ScaleParser;->setBluetoothState(I)V

    .line 152
    :cond_2c
    invoke-virtual {p0}, Lcom/chipsea/code/business/ScaleParser;->getBluetoothState()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_34

    const/4 v1, 0x1

    :cond_34
    return v1
.end method

.method public isFatScale()Z
    .registers 3

    .line 162
    invoke-virtual {p0}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/ScaleInfo;->getType_id()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    goto :goto_d

    :cond_c
    const/4 v1, 0x0

    :goto_d
    return v1
.end method

.method public isOKOKV12()Z
    .registers 4

    .line 80
    invoke-virtual {p0}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/ScaleInfo;->getVersion()I

    move-result v0

    .line 81
    invoke-virtual {p0}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/ScaleInfo;->getProcotalType()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->OKOK:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {v2}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    const/16 v1, 0x10

    if-ne v0, v1, :cond_22

    const/4 v0, 0x1

    goto :goto_23

    :cond_22
    const/4 v0, 0x0

    :goto_23
    return v0
.end method

.method public isOKOKV15()Z
    .registers 3

    .line 86
    invoke-virtual {p0}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/ScaleInfo;->getVersion()I

    move-result v0

    const/16 v1, 0x11

    if-ne v0, v1, :cond_28

    .line 87
    invoke-virtual {p0}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/ScaleInfo;->getProcotalType()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->OKOK:Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;

    invoke-virtual {v1}, Lcom/chipsea/btlib/util/CsBtUtil_v11$Protocal_Type;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-virtual {p0}, Lcom/chipsea/code/business/ScaleParser;->isFatScale()Z

    move-result v0

    if-eqz v0, :cond_28

    const/4 v0, 0x1

    goto :goto_29

    :cond_28
    const/4 v0, 0x0

    :goto_29
    return v0
.end method

.method public setBluetoothState(I)V
    .registers 3

    const-string v0, "cur_bluetooth_state"

    .line 138
    invoke-virtual {p0, v0, p1}, Lcom/chipsea/code/business/ScaleParser;->setValue(Ljava/lang/String;I)V

    return-void
.end method

.method public setProductMap(Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chipsea/mode/json/JsonProductInfo;",
            ">;)V"
        }
    .end annotation

    .line 55
    invoke-static {p1}, Lcom/chipsea/code/business/JsonMapper;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "cur_fproduct_info_map"

    invoke-virtual {p0, v0, p1}, Lcom/chipsea/code/business/ScaleParser;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setScale(Lcom/chipsea/mode/ScaleInfo;)V
    .registers 3

    .line 71
    invoke-static {p1}, Lcom/chipsea/code/business/JsonMapper;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "cur_scale_info"

    invoke-virtual {p0, v0, p1}, Lcom/chipsea/code/business/ScaleParser;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
