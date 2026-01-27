.class public Lcom/chipsea/code/business/ApiImpl;
.super Ljava/lang/Object;
.source "ApiImpl.java"

# interfaces
.implements Lcom/chipsea/code/business/Api;


# static fields
.field private static final TAG:Ljava/lang/String; = "ApiImpl"


# instance fields
.field private context:Landroid/content/Context;

.field private httpsEngine:Lcom/chipsea/code/engine/HttpsEngine;

.field private listener:Lcom/chipsea/code/listener/ApiImplListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lcom/chipsea/code/business/ApiImpl;->context:Landroid/content/Context;

    .line 52
    invoke-static {}, Lcom/chipsea/code/engine/HttpsEngine;->getInstance()Lcom/chipsea/code/engine/HttpsEngine;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/code/business/ApiImpl;->httpsEngine:Lcom/chipsea/code/engine/HttpsEngine;

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/code/business/ApiImpl;)Lcom/chipsea/code/listener/ApiImplListener;
    .registers 1

    .line 43
    iget-object p0, p0, Lcom/chipsea/code/business/ApiImpl;->listener:Lcom/chipsea/code/listener/ApiImplListener;

    return-object p0
.end method

.method static synthetic access$100(Lcom/chipsea/code/business/ApiImpl;)Landroid/content/Context;
    .registers 1

    .line 43
    iget-object p0, p0, Lcom/chipsea/code/business/ApiImpl;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$200(Lcom/chipsea/code/business/ApiImpl;I)Ljava/lang/String;
    .registers 2

    .line 43
    invoke-direct {p0, p1}, Lcom/chipsea/code/business/ApiImpl;->resolveCode(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lcom/chipsea/code/business/ApiImpl;)Lcom/chipsea/code/engine/HttpsEngine;
    .registers 1

    .line 43
    iget-object p0, p0, Lcom/chipsea/code/business/ApiImpl;->httpsEngine:Lcom/chipsea/code/engine/HttpsEngine;

    return-object p0
.end method

.method private joinParams(Ljava/util/Map;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 543
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 544
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_39

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 545
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_20

    goto :goto_d

    .line 547
    :cond_20
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "="

    .line 548
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 549
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "&"

    .line 550
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_d

    :cond_39
    const/4 p1, 0x0

    .line 552
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, p1, v1}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private resolveCode(I)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x2

    if-ne p1, v0, :cond_9

    .line 420
    invoke-virtual {p0}, Lcom/chipsea/code/business/ApiImpl;->onTokenOver()V

    const-string p1, ""

    return-object p1

    :cond_9
    packed-switch p1, :pswitch_data_8e

    packed-switch p1, :pswitch_data_aa

    packed-switch p1, :pswitch_data_bc

    packed-switch p1, :pswitch_data_ca

    .line 532
    sget p1, Lcom/leaone/btcontrol/code/R$string;->err404:I

    goto/16 :goto_86

    .line 529
    :pswitch_19
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler315:I

    goto/16 :goto_86

    .line 526
    :pswitch_1d
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler313:I

    goto/16 :goto_86

    .line 523
    :pswitch_21
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler312:I

    goto/16 :goto_86

    .line 520
    :pswitch_25
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler311:I

    goto/16 :goto_86

    .line 517
    :pswitch_29
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler309:I

    goto/16 :goto_86

    .line 514
    :pswitch_2d
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler308:I

    goto/16 :goto_86

    .line 511
    :pswitch_31
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler307:I

    goto/16 :goto_86

    .line 508
    :pswitch_35
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler306:I

    goto/16 :goto_86

    .line 505
    :pswitch_39
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler303_304_305_310_314:I

    goto :goto_86

    .line 498
    :pswitch_3c
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler302:I

    goto :goto_86

    .line 495
    :pswitch_3f
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler135:I

    goto :goto_86

    .line 492
    :pswitch_42
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler134:I

    goto :goto_86

    .line 489
    :pswitch_45
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler133:I

    goto :goto_86

    .line 486
    :pswitch_48
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler132:I

    goto :goto_86

    .line 483
    :pswitch_4b
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler131:I

    goto :goto_86

    .line 480
    :pswitch_4e
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler123:I

    goto :goto_86

    .line 477
    :pswitch_51
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler122:I

    goto :goto_86

    .line 474
    :pswitch_54
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler121:I

    goto :goto_86

    .line 471
    :pswitch_57
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler120:I

    goto :goto_86

    .line 468
    :pswitch_5a
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler119:I

    goto :goto_86

    .line 465
    :pswitch_5d
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler118:I

    goto :goto_86

    .line 462
    :pswitch_60
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler117:I

    goto :goto_86

    .line 459
    :pswitch_63
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler112:I

    goto :goto_86

    .line 456
    :pswitch_66
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler111:I

    goto :goto_86

    .line 453
    :pswitch_69
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler110:I

    goto :goto_86

    .line 450
    :pswitch_6c
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler109:I

    goto :goto_86

    .line 447
    :pswitch_6f
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler108:I

    goto :goto_86

    .line 444
    :pswitch_72
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler107:I

    goto :goto_86

    .line 441
    :pswitch_75
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler106:I

    goto :goto_86

    .line 438
    :pswitch_78
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler105:I

    goto :goto_86

    .line 435
    :pswitch_7b
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler104:I

    goto :goto_86

    .line 432
    :pswitch_7e
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler103:I

    goto :goto_86

    .line 429
    :pswitch_81
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler102:I

    goto :goto_86

    .line 426
    :pswitch_84
    sget p1, Lcom/leaone/btcontrol/code/R$string;->handler101:I

    .line 535
    :goto_86
    iget-object v0, p0, Lcom/chipsea/code/business/ApiImpl;->context:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_8e
    .packed-switch 0x65
        :pswitch_84
        :pswitch_81
        :pswitch_7e
        :pswitch_7b
        :pswitch_78
        :pswitch_75
        :pswitch_72
        :pswitch_6f
        :pswitch_6c
        :pswitch_69
        :pswitch_66
        :pswitch_63
    .end packed-switch

    :pswitch_data_aa
    .packed-switch 0x75
        :pswitch_60
        :pswitch_5d
        :pswitch_5a
        :pswitch_57
        :pswitch_54
        :pswitch_51
        :pswitch_4e
    .end packed-switch

    :pswitch_data_bc
    .packed-switch 0x83
        :pswitch_4b
        :pswitch_48
        :pswitch_45
        :pswitch_42
        :pswitch_3f
    .end packed-switch

    :pswitch_data_ca
    .packed-switch 0x12e
        :pswitch_3c
        :pswitch_39
        :pswitch_39
        :pswitch_39
        :pswitch_35
        :pswitch_31
        :pswitch_2d
        :pswitch_29
        :pswitch_39
        :pswitch_25
        :pswitch_21
        :pswitch_1d
        :pswitch_39
        :pswitch_19
    .end packed-switch
.end method

.method private syncGet(Ljava/lang/String;Ljava/lang/reflect/Type;Ljava/lang/String;)V
    .registers 6

    .line 350
    iget-object v0, p0, Lcom/chipsea/code/business/ApiImpl;->httpsEngine:Lcom/chipsea/code/engine/HttpsEngine;

    iget-object v1, p0, Lcom/chipsea/code/business/ApiImpl;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/chipsea/code/engine/HttpsEngine;->iniHead(Landroid/content/Context;)Lcom/chipsea/code/engine/HttpsEngine;

    .line 351
    new-instance v0, Lcom/chipsea/code/business/ApiImpl$2;

    invoke-direct {v0, p0, p1, p3, p2}, Lcom/chipsea/code/business/ApiImpl$2;-><init>(Lcom/chipsea/code/business/ApiImpl;Ljava/lang/String;Ljava/lang/String;Ljava/lang/reflect/Type;)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Void;

    .line 374
    invoke-virtual {v0, p1}, Lcom/chipsea/code/business/ApiImpl$2;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private syncPost(Ljava/lang/String;Ljava/util/Map;Ljava/lang/reflect/Type;Ljava/lang/String;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/reflect/Type;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 385
    iget-object v0, p0, Lcom/chipsea/code/business/ApiImpl;->httpsEngine:Lcom/chipsea/code/engine/HttpsEngine;

    iget-object v1, p0, Lcom/chipsea/code/business/ApiImpl;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/chipsea/code/engine/HttpsEngine;->iniHead(Landroid/content/Context;)Lcom/chipsea/code/engine/HttpsEngine;

    .line 386
    new-instance v0, Lcom/chipsea/code/business/ApiImpl$3;

    move-object v2, v0

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p4

    move-object v7, p3

    invoke-direct/range {v2 .. v7}, Lcom/chipsea/code/business/ApiImpl$3;-><init>(Lcom/chipsea/code/business/ApiImpl;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/reflect/Type;)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Void;

    .line 409
    invoke-virtual {v0, p1}, Lcom/chipsea/code/business/ApiImpl$3;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method


# virtual methods
.method public accountBound(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 98
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "vericode"

    .line 99
    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p3, :cond_15

    .line 101
    invoke-static {p3}, Lcom/chipsea/code/util/StandardUtil;->md5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "password"

    invoke-interface {v0, p3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_15
    const-string p2, "access_token"

    .line 103
    invoke-interface {v0, p2, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "/third/"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "/"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/chipsea/mode/json/JsonLoginInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object p2

    const-string p3, "PUT"

    invoke-direct {p0, p1, v0, p2, p3}, Lcom/chipsea/code/business/ApiImpl;->syncPost(Ljava/lang/String;Ljava/util/Map;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method

.method public accountUnbound(Ljava/lang/String;)V
    .registers 4

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/third/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "DELETE"

    invoke-direct {p0, p1, v0, v1}, Lcom/chipsea/code/business/ApiImpl;->syncGet(Ljava/lang/String;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method

.method public createRole(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 7

    .line 180
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "nickname"

    .line 181
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p4, ""

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p4, "height"

    invoke-interface {v0, p4, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "birthday"

    .line 183
    invoke-interface {v0, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "sex"

    .line 184
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    invoke-static {}, Lcom/chipsea/mode/json/JsonRoleInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object p1

    const-string p2, "/role"

    const-string p3, "PUT"

    invoke-direct {p0, p2, v0, p1, p3}, Lcom/chipsea/code/business/ApiImpl;->syncPost(Ljava/lang/String;Ljava/util/Map;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method

.method public deleteRole(I)V
    .registers 4

    .line 190
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/role/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/chipsea/mode/json/JsonRoleInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    const-string v1, "DELETE"

    invoke-direct {p0, p1, v0, v1}, Lcom/chipsea/code/business/ApiImpl;->syncGet(Ljava/lang/String;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method

.method public deleteRoleData([J)V
    .registers 6

    .line 216
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/"

    .line 217
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    .line 218
    :goto_b
    array-length v2, p1

    if-ge v1, v2, :cond_20

    .line 219
    aget-wide v2, p1, v1

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 220
    array-length v2, p1

    add-int/lit8 v2, v2, -0x1

    if-eq v1, v2, :cond_1d

    const-string v2, "-"

    .line 221
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 224
    :cond_20
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/mdata/weight/"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "DELETE"

    invoke-direct {p0, p1, v0, v1}, Lcom/chipsea/code/business/ApiImpl;->syncGet(Ljava/lang/String;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method

.method public downloadRoleData(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .line 237
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "action"

    const-string v2, "download"

    .line 238
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "mids"

    .line 239
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    invoke-static {}, Lcom/chipsea/mode/json/JsonRoleDataInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object p1

    const-string v1, "/mdata"

    const-string v2, "POST"

    invoke-direct {p0, v1, v0, p1, v2}, Lcom/chipsea/code/business/ApiImpl;->syncPost(Ljava/lang/String;Ljava/util/Map;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method

.method public feedback(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 300
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "content"

    .line 301
    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p1, :cond_11

    const-string p2, "contact"

    .line 303
    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_11
    const/4 p1, 0x0

    const-string p2, "/feedback"

    const-string v1, "POST"

    .line 305
    invoke-direct {p0, p2, v0, p1, v1}, Lcom/chipsea/code/business/ApiImpl;->syncPost(Ljava/lang/String;Ljava/util/Map;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method

.method public getBdcategories()V
    .registers 4

    .line 310
    invoke-static {}, Lcom/chipsea/mode/json/JsonCategoryInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    const-string v1, "/public/bdcategories"

    const-string v2, "GET"

    invoke-direct {p0, v1, v0, v2}, Lcom/chipsea/code/business/ApiImpl;->syncGet(Ljava/lang/String;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method

.method public getBroadcastlist(JLjava/util/ArrayList;ILjava/lang/String;I)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    const-string v0, "utf-8"

    .line 315
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 316
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string p2, "end"

    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :try_start_10
    const-string p1, "sex"

    .line 318
    invoke-static {p5, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v1, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_19
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_10 .. :try_end_19} :catch_1a

    goto :goto_1e

    :catch_1a
    move-exception p1

    .line 320
    invoke-virtual {p1}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 322
    :goto_1e
    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "cnt"

    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 323
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 324
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_7f

    const/4 p2, 0x0

    .line 325
    :goto_33
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p5

    if-ge p2, p5, :cond_7f

    .line 327
    :try_start_39
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string p6, "&categories"

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    const-string p6, "[]"

    invoke-static {p6, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p6

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    const-string p6, "="

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_5b
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_39 .. :try_end_5b} :catch_5c

    goto :goto_60

    :catch_5c
    move-exception p5

    .line 329
    invoke-virtual {p5}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 331
    :goto_60
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p6

    check-cast p6, Ljava/lang/String;

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    const-string p6, ""

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p2, p2, 0x1

    goto :goto_33

    .line 334
    :cond_7f
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "/broadcastlist/"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    if-nez p4, :cond_8e

    const/16 p4, 0x17

    :cond_8e
    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "?"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-direct {p0, v1}, Lcom/chipsea/code/business/ApiImpl;->joinParams(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/chipsea/mode/json/JsonPushInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object p2

    const-string p3, "GET"

    invoke-direct {p0, p1, p2, p3}, Lcom/chipsea/code/business/ApiImpl;->syncGet(Ljava/lang/String;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method

.method public getHeightDistribution(J)V
    .registers 5

    .line 346
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/bigdata/byheight?height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/chipsea/mode/json/JsonCategoryInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object p2

    const-string v0, "GET"

    invoke-direct {p0, p1, p2, v0}, Lcom/chipsea/code/business/ApiImpl;->syncGet(Ljava/lang/String;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method

.method public getProductInfo(ILjava/lang/String;)V
    .registers 4

    .line 287
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "/product/"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/chipsea/mode/json/JsonProductInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object p2

    const-string v0, "GET"

    invoke-direct {p0, p1, p2, v0}, Lcom/chipsea/code/business/ApiImpl;->syncGet(Ljava/lang/String;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method

.method public getProfile(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 9

    .line 246
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 247
    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p6

    const-string v1, "offset"

    invoke-interface {v0, v1, p6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p6, "start"

    .line 248
    invoke-interface {v0, p6, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p4, "end"

    .line 249
    invoke-interface {v0, p4, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 250
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string p2, "role_id"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "period"

    .line 251
    invoke-interface {v0, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "day"

    .line 253
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_33

    .line 254
    invoke-static {}, Lcom/chipsea/mode/json/JsonRoleDataDayInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object p1

    goto :goto_41

    :cond_33
    const-string p1, "week"

    .line 255
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_40

    .line 256
    invoke-static {}, Lcom/chipsea/mode/json/JsonRoleDataWeekInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object p1

    goto :goto_41

    :cond_40
    const/4 p1, 0x0

    .line 258
    :goto_41
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "/mdata/stats?"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-direct {p0, v0}, Lcom/chipsea/code/business/ApiImpl;->joinParams(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "GET"

    invoke-direct {p0, p2, p1, p3}, Lcom/chipsea/code/business/ApiImpl;->syncGet(Ljava/lang/String;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method

.method public getRoleData(IIJJ)V
    .registers 9

    .line 200
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-eqz p1, :cond_10

    .line 202
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v1, "role_id"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_10
    if-eqz p2, :cond_1b

    .line 205
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "cnt"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1b
    const-wide/16 p1, 0x0

    cmp-long v1, p3, p1

    if-eqz v1, :cond_2a

    .line 208
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string p2, "start"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    :cond_2a
    invoke-static {p5, p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string p2, "end"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 211
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "/mdata?"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-direct {p0, v0}, Lcom/chipsea/code/business/ApiImpl;->joinParams(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/chipsea/mode/json/JsonAccountProfileInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object p2

    const-string p3, "GET"

    invoke-direct {p0, p1, p2, p3}, Lcom/chipsea/code/business/ApiImpl;->syncGet(Ljava/lang/String;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method

.method public getRoles()V
    .registers 4

    .line 195
    invoke-static {}, Lcom/chipsea/mode/json/JsonRolesInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    const-string v1, "/roles"

    const-string v2, "GET"

    invoke-direct {p0, v1, v0, v2}, Lcom/chipsea/code/business/ApiImpl;->syncGet(Ljava/lang/String;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method

.method public getVericode(Ljava/lang/String;I)V
    .registers 5

    .line 77
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "uid"

    .line 78
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "flag"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 p1, 0x17

    .line 80
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "company_id"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "/vericode"

    const/4 p2, 0x0

    const-string v1, "POST"

    .line 81
    invoke-direct {p0, p1, v0, p2, v1}, Lcom/chipsea/code/business/ApiImpl;->syncPost(Ljava/lang/String;Ljava/util/Map;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method

.method public login(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    .line 62
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "uid"

    .line 63
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "qq"

    .line 64
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "sina_blog"

    .line 65
    invoke-interface {v0, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "access_token"

    .line 66
    invoke-interface {v0, p1, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p5, :cond_20

    const-string p1, "password"

    .line 68
    invoke-interface {v0, p1, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_20
    const/16 p1, 0x17

    .line 70
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "company_id"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "wdata"

    .line 71
    invoke-interface {v0, p1, p6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    invoke-static {}, Lcom/chipsea/mode/json/JsonLoginInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object p1

    const-string p2, "/account/login"

    const-string p3, "POST"

    invoke-direct {p0, p2, v0, p1, p3}, Lcom/chipsea/code/business/ApiImpl;->syncPost(Ljava/lang/String;Ljava/util/Map;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method

.method protected onTokenOver()V
    .registers 1

    return-void
.end method

.method public passwordChange(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 125
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 126
    invoke-static {p1}, Lcom/chipsea/code/util/StandardUtil;->md5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "oldpwd"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    invoke-static {p2}, Lcom/chipsea/code/util/StandardUtil;->md5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "newpwd"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    invoke-static {}, Lcom/chipsea/mode/json/JsonLoginInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object p1

    const-string p2, "/account/pwd/update"

    const-string v1, "POST"

    invoke-direct {p0, p2, v0, p1, v1}, Lcom/chipsea/code/business/ApiImpl;->syncPost(Ljava/lang/String;Ljava/util/Map;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method

.method public passwordReset(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 115
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "uid"

    .line 116
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "vericode"

    .line 117
    invoke-interface {v0, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    invoke-static {p2}, Lcom/chipsea/code/util/StandardUtil;->md5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "password"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 p1, 0x17

    .line 119
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "company_id"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    invoke-static {}, Lcom/chipsea/mode/json/JsonLoginInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object p1

    const-string p2, "/pwdreset"

    const-string p3, "POST"

    invoke-direct {p0, p2, v0, p1, p3}, Lcom/chipsea/code/business/ApiImpl;->syncPost(Ljava/lang/String;Ljava/util/Map;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method

.method public regist(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 86
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "uid"

    .line 87
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p3, :cond_11

    const-string p1, "vericode"

    .line 89
    invoke-interface {v0, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    :cond_11
    invoke-static {p2}, Lcom/chipsea/code/util/StandardUtil;->md5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "password"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 p1, 0x17

    .line 92
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "company_id"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    invoke-static {}, Lcom/chipsea/mode/json/JsonLoginInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object p1

    const-string p2, "/account/regist"

    const-string p3, "POST"

    invoke-direct {p0, p2, v0, p1, p3}, Lcom/chipsea/code/business/ApiImpl;->syncPost(Ljava/lang/String;Ljava/util/Map;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method

.method public setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V
    .registers 2

    .line 56
    iput-object p1, p0, Lcom/chipsea/code/business/ApiImpl;->listener:Lcom/chipsea/code/listener/ApiImplListener;

    return-void
.end method

.method public softUpdateCheck(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 276
    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    const-string v0, "platform"

    .line 277
    invoke-interface {p3, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "version"

    .line 278
    invoke-interface {p3, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "region"

    const-string p2, "global"

    .line 279
    invoke-interface {p3, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "sdk"

    .line 280
    invoke-interface {p3, p1, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "/latestapp/23?"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-direct {p0, p3}, Lcom/chipsea/code/business/ApiImpl;->joinParams(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object p2

    const-string p3, "GET"

    invoke-direct {p0, p1, p2, p3}, Lcom/chipsea/code/business/ApiImpl;->syncGet(Ljava/lang/String;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method

.method public syncRoleData(JJJJ)V
    .registers 12

    .line 264
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "action"

    const-string v2, "sync"

    .line 265
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string p2, "role_id"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string p2, "start"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 268
    invoke-static {p5, p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string p2, "end"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    invoke-static {p7, p8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string p2, "lastsync"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    invoke-static {}, Lcom/chipsea/mode/json/JsonRoleDataIdInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object p1

    const-string p2, "/mdata"

    const-string p3, "POST"

    invoke-direct {p0, p2, v0, p1, p3}, Lcom/chipsea/code/business/ApiImpl;->syncPost(Ljava/lang/String;Ljava/util/Map;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method

.method public updateIcon(ILjava/lang/String;)V
    .registers 9

    .line 145
    invoke-static {}, Lcom/chipsea/code/engine/HttpsEngine;->getInstance()Lcom/chipsea/code/engine/HttpsEngine;

    move-result-object v2

    .line 146
    iget-object v0, p0, Lcom/chipsea/code/business/ApiImpl;->context:Landroid/content/Context;

    invoke-virtual {v2, v0}, Lcom/chipsea/code/engine/HttpsEngine;->iniHead(Landroid/content/Context;)Lcom/chipsea/code/engine/HttpsEngine;

    .line 147
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 148
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v0

    .line 149
    invoke-static {p2}, Landroid/webkit/MimeTypeMap;->getFileExtensionFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 148
    invoke-virtual {v0, p2}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 150
    new-instance p2, Lcom/chipsea/code/business/ApiImpl$1;

    move-object v0, p2

    move-object v1, p0

    move v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/chipsea/code/business/ApiImpl$1;-><init>(Lcom/chipsea/code/business/ApiImpl;Lcom/chipsea/code/engine/HttpsEngine;ILjava/io/File;Ljava/lang/String;)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Void;

    .line 174
    invoke-virtual {p2, p1}, Lcom/chipsea/code/business/ApiImpl$1;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public updateRemind(Ljava/util/ArrayList;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RemindeWeightTimeInfo;",
            ">;)V"
        }
    .end annotation

    .line 339
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "reminders"

    .line 340
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "/config/reminder"

    const/4 v1, 0x0

    const-string v2, "POST"

    .line 341
    invoke-direct {p0, p1, v0, v1, v2}, Lcom/chipsea/code/business/ApiImpl;->syncPost(Ljava/lang/String;Ljava/util/Map;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method

.method public updateRole(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    .line 133
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 134
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 135
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "/role/"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/chipsea/mode/json/JsonRoleInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object p2

    const-string p3, "POST"

    invoke-direct {p0, p1, v0, p2, p3}, Lcom/chipsea/code/business/ApiImpl;->syncPost(Ljava/lang/String;Ljava/util/Map;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method

.method public updateRoleData(Ljava/util/ArrayList;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;)V"
        }
    .end annotation

    .line 229
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "+++\u4e0a\u4f20\u670d\u52a1\u5668\u7684\u6570\u636e:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ApiImpl"

    invoke-static {v1, v0}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 230
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "mdata"

    .line 231
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 232
    invoke-static {}, Lcom/chipsea/mode/json/JsonRoleInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object p1

    const-string v1, "/mdata"

    const-string v2, "PUT"

    invoke-direct {p0, v1, v0, p1, v2}, Lcom/chipsea/code/business/ApiImpl;->syncPost(Ljava/lang/String;Ljava/util/Map;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method

.method public updateUnit(II)V
    .registers 5

    .line 292
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 293
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v1, "length"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 294
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "weight"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "/config/unit"

    const/4 p2, 0x0

    const-string v1, "POST"

    .line 295
    invoke-direct {p0, p1, v0, p2, v1}, Lcom/chipsea/code/business/ApiImpl;->syncPost(Ljava/lang/String;Ljava/util/Map;Ljava/lang/reflect/Type;Ljava/lang/String;)V

    return-void
.end method
