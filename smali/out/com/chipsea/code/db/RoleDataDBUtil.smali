.class public Lcom/chipsea/code/db/RoleDataDBUtil;
.super Ljava/lang/Object;
.source "RoleDataDBUtil.java"


# static fields
.field public static final CREATE_TABLE_ROLE_DATA:Ljava/lang/String; = "create table if not exists cs_role_data (id bigint not null, weight float null,weight_time date null,bmi float null,axunge float null,bone integer null,muscle float null,water float null,metabolism float null,body_age float null,viscera float null,account_id integer not null, role_id integer not null,sync_time date null,isdelete integer not null,scaleweight varchar(20) null,scaleproperty integer null,productid integer not null,height integer null,sex integer null,age integer null,r1 float null,score integer null,bw float null,primary key(role_id,weight_time) on conflict replace)"

.field private static final TAG:Ljava/lang/String; = "+RoleDataDBUtil++"

.field private static instance:Lcom/chipsea/code/db/RoleDataDBUtil;

.field private static mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;


# instance fields
.field private dbUtil:Lcom/chipsea/code/db/DBUtil;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    invoke-static {p1}, Lcom/chipsea/code/db/DBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/DBUtil;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    .line 66
    invoke-static {p1}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object p1

    sput-object p1, Lcom/chipsea/code/db/RoleDataDBUtil;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;
    .registers 3

    .line 70
    sget-object v0, Lcom/chipsea/code/db/RoleDataDBUtil;->instance:Lcom/chipsea/code/db/RoleDataDBUtil;

    if-nez v0, :cond_17

    .line 71
    const-class v0, Lcom/chipsea/code/db/RoleDataDBUtil;

    monitor-enter v0

    .line 72
    :try_start_7
    sget-object v1, Lcom/chipsea/code/db/RoleDataDBUtil;->instance:Lcom/chipsea/code/db/RoleDataDBUtil;

    if-nez v1, :cond_12

    .line 73
    new-instance v1, Lcom/chipsea/code/db/RoleDataDBUtil;

    invoke-direct {v1, p0}, Lcom/chipsea/code/db/RoleDataDBUtil;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/chipsea/code/db/RoleDataDBUtil;->instance:Lcom/chipsea/code/db/RoleDataDBUtil;

    .line 75
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception p0

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw p0

    .line 77
    :cond_17
    :goto_17
    sget-object p0, Lcom/chipsea/code/db/RoleDataDBUtil;->instance:Lcom/chipsea/code/db/RoleDataDBUtil;

    return-object p0
.end method


# virtual methods
.method public createListRoleData(Ljava/util/ArrayList;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;)V"
        }
    .end annotation

    .line 96
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RoleDataInfo;

    .line 97
    invoke-virtual {p0, v0}, Lcom/chipsea/code/db/RoleDataDBUtil;->createRoleData(Lcom/chipsea/mode/RoleDataInfo;)J

    goto :goto_4

    :cond_14
    return-void
.end method

.method public createRoleData(Lcom/chipsea/mode/RoleDataInfo;)J
    .registers 4

    .line 87
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {p0, p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->instansContentValues(Lcom/chipsea/mode/RoleDataInfo;)Landroid/content/ContentValues;

    move-result-object p1

    const-string v1, "cs_role_data"

    invoke-virtual {v0, v1, p1}, Lcom/chipsea/code/db/DBUtil;->insert(Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v0

    return-wide v0
.end method

.method public findAllChartDataByRoleId(Lcom/chipsea/mode/RoleInfo;I)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chipsea/mode/RoleInfo;",
            "I)",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    const-string v0, ""

    packed-switch p2, :pswitch_data_86

    goto :goto_17

    :pswitch_6
    const-string v0, " metabolism>0"

    goto :goto_17

    :pswitch_9
    const-string v0, " water>0"

    goto :goto_17

    :pswitch_c
    const-string v0, " bone>0"

    goto :goto_17

    :pswitch_f
    const-string v0, " viscera>0"

    goto :goto_17

    :pswitch_12
    const-string v0, " muscle>0"

    goto :goto_17

    :pswitch_15
    const-string v0, " axunge>0"

    .line 407
    :goto_17
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_45

    .line 408
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "select * from cs_role_data where role_id="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " and isdelete=0 and"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " order by weight_time asc "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_62

    .line 411
    :cond_45
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "select * from cs_role_data where role_id="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " and isdelete=0 order by weight_time asc "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 413
    :goto_62
    iget-object p2, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter p2

    .line 415
    :try_start_65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 416
    iget-object v1, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v1, p1}, Lcom/chipsea/code/db/DBUtil;->query(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 417
    :goto_70
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_7e

    .line 418
    invoke-virtual {p0, p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->initWeightEntity(Landroid/database/Cursor;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v1

    .line 419
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_70

    .line 421
    :cond_7e
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 422
    monitor-exit p2

    return-object v0

    :catchall_83
    move-exception p1

    .line 423
    monitor-exit p2
    :try_end_85
    .catchall {:try_start_65 .. :try_end_85} :catchall_83

    throw p1

    :pswitch_data_86
    .packed-switch 0x2
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method public findAllDataByRoleId(Lcom/chipsea/mode/RoleInfo;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chipsea/mode/RoleInfo;",
            ")",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    .line 428
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 430
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 431
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    const-string v3, "select * from cs_role_data where  role_id=? and isdelete=0 order by weight_time desc"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v4, v5

    invoke-virtual {v2, v3, v4}, Lcom/chipsea/code/db/DBUtil;->query(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 432
    :goto_1e
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_2c

    .line 433
    invoke-virtual {p0, p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->initWeightEntity(Landroid/database/Cursor;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v2

    .line 434
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1e

    .line 436
    :cond_2c
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 437
    monitor-exit v0

    return-object v1

    :catchall_31
    move-exception p1

    .line 438
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_31

    throw p1
.end method

.method public findCountDataWithTime(JLjava/lang/String;I)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    .line 255
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 256
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 257
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "select * from cs_role_data where isdelete=0 and role_id=? and weight_time<? order by weight_time desc limit "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v4

    const/4 p1, 0x1

    aput-object p3, v3, p1

    invoke-virtual {v2, p4, v3}, Lcom/chipsea/code/db/DBUtil;->query(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 258
    :goto_2e
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-eqz p2, :cond_3c

    .line 259
    invoke-virtual {p0, p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->initWeightEntity(Landroid/database/Cursor;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p2

    .line 260
    invoke-interface {v1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2e

    .line 262
    :cond_3c
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 263
    monitor-exit v0

    return-object v1

    :catchall_41
    move-exception p1

    .line 264
    monitor-exit v0
    :try_end_43
    .catchall {:try_start_3 .. :try_end_43} :catchall_41

    throw p1
.end method

.method public findCountDataWithTime1(JLjava/lang/String;I)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    .line 268
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 269
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 270
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "select * from cs_role_data where isdelete=0 and role_id=? and weight_time<=? order by weight_time desc limit "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v4

    const/4 p1, 0x1

    aput-object p3, v3, p1

    invoke-virtual {v2, p4, v3}, Lcom/chipsea/code/db/DBUtil;->query(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 271
    :goto_2e
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-eqz p2, :cond_3c

    .line 272
    invoke-virtual {p0, p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->initWeightEntity(Landroid/database/Cursor;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p2

    .line 273
    invoke-interface {v1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2e

    .line 275
    :cond_3c
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 276
    monitor-exit v0

    return-object v1

    :catchall_41
    move-exception p1

    .line 277
    monitor-exit v0
    :try_end_43
    .catchall {:try_start_3 .. :try_end_43} :catchall_41

    throw p1
.end method

.method public findDataIndexByRoleId(Lcom/chipsea/mode/RoleInfo;ILandroid/content/Context;)Ljava/util/List;
    .registers 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chipsea/mode/RoleInfo;",
            "I",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/chipsea/code/bean/DataBean;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, ""

    packed-switch p2, :pswitch_data_18c

    goto :goto_1b

    :pswitch_a
    const-string v2, " metabolism>0"

    goto :goto_1b

    :pswitch_d
    const-string v2, " water>0"

    goto :goto_1b

    :pswitch_10
    const-string v2, " bone>0"

    goto :goto_1b

    :pswitch_13
    const-string v2, " viscera>0"

    goto :goto_1b

    :pswitch_16
    const-string v2, " muscle>0"

    goto :goto_1b

    :pswitch_19
    const-string v2, " axunge>0"

    .line 311
    :goto_1b
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_49

    .line 312
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "select id ,weight,bmi,axunge,muscle,viscera,bone,metabolism,water,sex,age,height,weight_time,scaleproperty,bw, r1,scaleweight from cs_role_data where role_id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 313
    invoke-virtual/range {p1 .. p1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " and isdelete=0 and"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " order by weight_time asc "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_66

    .line 315
    :cond_49
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "select id ,weight,bmi,axunge,muscle,viscera,bone,metabolism,water,sex,age,height,weight_time,scaleproperty,bw, r1,scaleweight from cs_role_data where role_id="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 316
    invoke-virtual/range {p1 .. p1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " and isdelete=0 order by weight_time asc "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 319
    :goto_66
    iget-object v3, v1, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v3

    .line 320
    :try_start_69
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 322
    iget-object v5, v1, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v5, v2}, Lcom/chipsea/code/db/DBUtil;->query(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 323
    :goto_74
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-eqz v5, :cond_180

    const/4 v5, 0x0

    .line 324
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    const/4 v8, 0x1

    .line 325
    invoke-interface {v2, v8}, Landroid/database/Cursor;->getFloat(I)F

    move-result v9

    const/4 v10, 0x2

    .line 326
    invoke-interface {v2, v10}, Landroid/database/Cursor;->getFloat(I)F

    move-result v10

    const/4 v11, 0x3

    .line 327
    invoke-interface {v2, v11}, Landroid/database/Cursor;->getFloat(I)F

    move-result v11

    const/4 v12, 0x4

    .line 328
    invoke-interface {v2, v12}, Landroid/database/Cursor;->getFloat(I)F

    move-result v12

    const/4 v13, 0x5

    .line 329
    invoke-interface {v2, v13}, Landroid/database/Cursor;->getFloat(I)F

    move-result v13

    const/4 v14, 0x6

    .line 330
    invoke-interface {v2, v14}, Landroid/database/Cursor;->getFloat(I)F

    move-result v14

    const/4 v15, 0x7

    .line 331
    invoke-interface {v2, v15}, Landroid/database/Cursor;->getFloat(I)F

    move-result v15

    const/16 v5, 0x8

    .line 332
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getFloat(I)F

    move-result v5

    const/16 v8, 0x9

    .line 333
    invoke-interface {v2, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    const/16 v1, 0xa

    .line 334
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    move-object/from16 v16, v4

    const/16 v4, 0xb

    .line 335
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    const/16 v0, 0xc

    .line 336
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v17, v0

    const/16 v0, 0xd

    .line 337
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-byte v0, v0

    move/from16 v18, v0

    const/16 v0, 0xe

    .line 338
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getFloat(I)F

    move-result v0

    move/from16 v19, v0

    const/16 v0, 0xf

    .line 339
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getFloat(I)F

    move-result v0

    move/from16 v20, v0

    const/16 v0, 0x10

    .line 340
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v21, v2

    .line 342
    new-instance v2, Lcom/chipsea/code/bean/DataBean;

    invoke-direct {v2}, Lcom/chipsea/code/bean/DataBean;-><init>()V

    .line 343
    invoke-virtual {v2, v6, v7}, Lcom/chipsea/code/bean/DataBean;->setId(J)V

    .line 344
    invoke-virtual {v2, v9}, Lcom/chipsea/code/bean/DataBean;->setWeight(F)V

    .line 345
    invoke-virtual {v2, v10}, Lcom/chipsea/code/bean/DataBean;->setBmi(F)V

    .line 346
    invoke-virtual {v2, v11}, Lcom/chipsea/code/bean/DataBean;->setAxunge(F)V

    .line 347
    invoke-virtual {v2, v12}, Lcom/chipsea/code/bean/DataBean;->setMuscle(F)V

    .line 348
    invoke-virtual {v2, v13}, Lcom/chipsea/code/bean/DataBean;->setViscera(F)V

    .line 349
    invoke-virtual {v2, v14}, Lcom/chipsea/code/bean/DataBean;->setBone(F)V

    .line 350
    invoke-virtual {v2, v15}, Lcom/chipsea/code/bean/DataBean;->setMetabolism(F)V

    .line 351
    invoke-virtual {v2, v5}, Lcom/chipsea/code/bean/DataBean;->setWater(F)V

    .line 352
    invoke-virtual {v2, v8}, Lcom/chipsea/code/bean/DataBean;->setSex(I)V

    .line 353
    invoke-virtual {v2, v1}, Lcom/chipsea/code/bean/DataBean;->setAge(I)V

    .line 354
    invoke-virtual {v2, v4}, Lcom/chipsea/code/bean/DataBean;->setHeight(I)V

    move-object/from16 v1, v17

    .line 355
    invoke-virtual {v2, v1}, Lcom/chipsea/code/bean/DataBean;->setWeight_time(Ljava/lang/String;)V

    move/from16 v1, v18

    .line 356
    invoke-virtual {v2, v1}, Lcom/chipsea/code/bean/DataBean;->setScaleproperty(B)V

    move/from16 v1, v19

    .line 357
    invoke-virtual {v2, v1}, Lcom/chipsea/code/bean/DataBean;->setBw(F)V

    move/from16 v1, v20

    .line 358
    invoke-virtual {v2, v1}, Lcom/chipsea/code/bean/DataBean;->setR1(F)V

    .line 361
    invoke-virtual {v2}, Lcom/chipsea/code/bean/DataBean;->getHeight()I

    move-result v1

    move-object/from16 v4, p1

    invoke-static {v4, v1}, Lcom/chipsea/code/algorithm/Algorithm;->getCalHeight(Lcom/chipsea/mode/RoleInfo;I)I

    move-result v1

    .line 362
    invoke-virtual {v2}, Lcom/chipsea/code/bean/DataBean;->getSex()I

    move-result v5

    invoke-static {v4, v5}, Lcom/chipsea/code/algorithm/Algorithm;->getCalSex(Lcom/chipsea/mode/RoleInfo;I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "\u5973"

    .line 363
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_13e

    const/4 v5, 0x0

    goto :goto_13f

    :cond_13e
    const/4 v5, 0x1

    :goto_13f
    int-to-byte v5, v5

    int-to-float v1, v1

    .line 364
    invoke-virtual {v2}, Lcom/chipsea/code/bean/DataBean;->getWeight()F

    move-result v6

    invoke-static {v1, v6, v5}, Lcom/chipsea/code/algorithm/Algorithm;->calOD(FFB)F

    move-result v1

    .line 365
    invoke-virtual {v2}, Lcom/chipsea/code/bean/DataBean;->getR1()F

    move-result v6

    const/4 v7, 0x0

    cmpl-float v6, v6, v7

    if-lez v6, :cond_157

    .line 366
    invoke-static {v2, v4}, Lcom/chipsea/code/algorithm/Algorithm;->getProtein(Lcom/chipsea/code/bean/DataBean;Lcom/chipsea/mode/RoleInfo;)F

    move-result v5

    goto :goto_167

    .line 368
    :cond_157
    invoke-virtual {v2}, Lcom/chipsea/code/bean/DataBean;->getWeight()F

    move-result v6

    invoke-virtual {v2}, Lcom/chipsea/code/bean/DataBean;->getAxunge()F

    move-result v7

    invoke-virtual {v2}, Lcom/chipsea/code/bean/DataBean;->getWater()F

    move-result v8

    invoke-static {v6, v5, v7, v8}, Lcom/chipsea/code/algorithm/Algorithm;->calPM(FBFF)F

    move-result v5

    .line 370
    :goto_167
    invoke-virtual {v2, v1}, Lcom/chipsea/code/bean/DataBean;->setCorpulent(F)V

    .line 371
    invoke-virtual {v2, v5}, Lcom/chipsea/code/bean/DataBean;->setProtein(F)V

    .line 372
    invoke-virtual {v2, v0}, Lcom/chipsea/code/bean/DataBean;->setScaleweight(Ljava/lang/String;)V

    move-object/from16 v0, v16

    .line 373
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, p0

    move-object/from16 v2, v21

    move-object/from16 v22, v4

    move-object v4, v0

    move-object/from16 v0, v22

    goto/16 :goto_74

    :cond_180
    move-object/from16 v21, v2

    move-object v0, v4

    .line 375
    invoke-interface/range {v21 .. v21}, Landroid/database/Cursor;->close()V

    .line 376
    monitor-exit v3

    return-object v0

    :catchall_188
    move-exception v0

    .line 377
    monitor-exit v3
    :try_end_18a
    .catchall {:try_start_69 .. :try_end_18a} :catchall_188

    throw v0

    nop

    :pswitch_data_18c
    .packed-switch 0x2
        :pswitch_19
        :pswitch_16
        :pswitch_13
        :pswitch_10
        :pswitch_d
        :pswitch_a
    .end packed-switch
.end method

.method public findDayRoleDataAllByRoleIdAndTime(ILjava/lang/String;)Ljava/util/ArrayList;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    .line 632
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 633
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 634
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 636
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "select * from cs_role_data where isdelete=0 and role_id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " and weight_time like \'"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "%\' order by weight_time desc"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    .line 638
    invoke-virtual {v2, p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 639
    :goto_36
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-eqz p2, :cond_44

    .line 640
    invoke-virtual {p0, p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->initWeightEntity(Landroid/database/Cursor;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p2

    .line 641
    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_36

    .line 643
    :cond_44
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 644
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 645
    monitor-exit v0

    return-object v1

    :catchall_4c
    move-exception p1

    .line 646
    monitor-exit v0
    :try_end_4e
    .catchall {:try_start_3 .. :try_end_4e} :catchall_4c

    throw p1
.end method

.method public findDeleteRoleDatasByRoleId(I)Ljava/util/ArrayList;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 589
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 590
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 591
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 593
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "select * from cs_role_data where role_id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " and isdelete=1"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    invoke-virtual {v2, p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 595
    :goto_2c
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_3f

    const/4 v3, 0x0

    .line 596
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2c

    .line 598
    :cond_3f
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 599
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 600
    monitor-exit v0

    return-object v1

    :catchall_47
    move-exception p1

    .line 601
    monitor-exit v0
    :try_end_49
    .catchall {:try_start_3 .. :try_end_49} :catchall_47

    throw p1
.end method

.method public findLastRoleDataByRoleId(I)Lcom/chipsea/mode/RoleDataInfo;
    .registers 10

    .line 542
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    const/4 v1, 0x0

    .line 545
    :try_start_4
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v3, "select * from cs_role_data where role_id=? and isdelete=0 order by weight_time desc limit 0,1"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    .line 548
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v4, v5

    invoke-virtual {v2, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 550
    :goto_29
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_34

    .line 551
    invoke-virtual {p0, p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->initWeightEntity(Landroid/database/Cursor;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v1

    goto :goto_29

    .line 553
    :cond_34
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 554
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 555
    monitor-exit v0

    return-object v1

    :catchall_3c
    move-exception p1

    .line 556
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_4 .. :try_end_3e} :catchall_3c

    throw p1
.end method

.method public findLastRoleDataByRoleId(Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/mode/RoleDataInfo;
    .registers 9

    .line 566
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    const/4 v1, 0x0

    .line 569
    :try_start_4
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v3, "select * from cs_role_data where isdelete=0 and account_id=? and role_id=? order by weight_time desc limit 0,1"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    .line 571
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getAccount_id()I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x1

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v4, v5

    invoke-virtual {v2, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 572
    :goto_29
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_34

    .line 573
    invoke-virtual {p0, p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->initWeightEntity(Landroid/database/Cursor;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v1

    goto :goto_29

    .line 575
    :cond_34
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 576
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 577
    monitor-exit v0

    return-object v1

    :catchall_3c
    move-exception p1

    .line 578
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_4 .. :try_end_3e} :catchall_3c

    throw p1
.end method

.method public findLastRoleDataByTimeAndRoleId(Ljava/lang/String;I)Lcom/chipsea/mode/RoleDataInfo;
    .registers 8

    .line 235
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    const/4 v1, 0x0

    .line 237
    :try_start_4
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "select * from cs_role_data where role_id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, " and isdelete=0 and weight_time< datetime(\'"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\') order by weight_time desc limit 0,1"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/chipsea/code/db/DBUtil;->query(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 238
    :goto_2d
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-eqz p2, :cond_38

    .line 239
    invoke-virtual {p0, p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->initWeightEntity(Landroid/database/Cursor;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v1

    goto :goto_2d

    .line 241
    :cond_38
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 242
    monitor-exit v0

    return-object v1

    :catchall_3d
    move-exception p1

    .line 243
    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_4 .. :try_end_3f} :catchall_3d

    throw p1
.end method

.method public findNextRoleDataByTimeAndRoleId(Ljava/lang/String;I)Lcom/chipsea/mode/RoleDataInfo;
    .registers 8

    .line 448
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    const/4 v1, 0x0

    .line 450
    :try_start_4
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "select * from cs_role_data where role_id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, " and weight_time>datetime(\'"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\') order by weight_time asc limit 0,1"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/chipsea/code/db/DBUtil;->query(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 453
    :goto_2d
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-eqz p2, :cond_38

    .line 454
    invoke-virtual {p0, p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->initWeightEntity(Landroid/database/Cursor;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v1

    goto :goto_2d

    .line 456
    :cond_38
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 457
    monitor-exit v0

    return-object v1

    :catchall_3d
    move-exception p1

    .line 458
    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_4 .. :try_end_3f} :catchall_3d

    throw p1
.end method

.method public findRoleDataAllByAccountId(III)Ljava/util/ArrayList;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III)",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    .line 471
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 472
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 473
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 475
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "select * from cs_role_data where isdelete=0 and account_id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " order by weight_time desc limit "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ","

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    .line 477
    invoke-virtual {v2, p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 478
    :goto_3a
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-eqz p2, :cond_48

    .line 479
    invoke-virtual {p0, p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->initWeightEntity(Landroid/database/Cursor;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p2

    .line 480
    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3a

    .line 482
    :cond_48
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 483
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 484
    monitor-exit v0

    return-object v1

    :catchall_50
    move-exception p1

    .line 485
    monitor-exit v0
    :try_end_52
    .catchall {:try_start_3 .. :try_end_52} :catchall_50

    throw p1
.end method

.method public findRoleDataAllByRoleId(III)Ljava/util/ArrayList;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III)",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    .line 497
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 498
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 499
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 501
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "select * from cs_role_data where isdelete=0 and role_id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " order by weight_time desc limit "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ","

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    .line 503
    invoke-virtual {v2, p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 504
    :goto_3a
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-eqz p2, :cond_48

    .line 505
    invoke-virtual {p0, p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->initWeightEntity(Landroid/database/Cursor;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p2

    .line 506
    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3a

    .line 508
    :cond_48
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 509
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 510
    monitor-exit v0

    return-object v1

    :catchall_50
    move-exception p1

    .line 511
    monitor-exit v0
    :try_end_52
    .catchall {:try_start_3 .. :try_end_52} :catchall_50

    throw p1
.end method

.method public findRoleDataBetweenTime(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    .line 660
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 661
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 662
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 664
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "select * from "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " where "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " Between \'"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\' and  \'"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\' and role_id="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    .line 666
    invoke-virtual {v2, p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 667
    :goto_4e
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-eqz p2, :cond_5c

    .line 668
    invoke-virtual {p0, p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->initWeightEntity(Landroid/database/Cursor;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p2

    .line 669
    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4e

    .line 671
    :cond_5c
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 672
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 673
    monitor-exit v0

    return-object v1

    :catchall_64
    move-exception p1

    .line 674
    monitor-exit v0
    :try_end_66
    .catchall {:try_start_3 .. :try_end_66} :catchall_64

    throw p1
.end method

.method public findRoleDataBetweenTimeLess(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    .line 690
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 691
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 693
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "select * from "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " where datetime("

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ")>=\'"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p4, "\' and datetime("

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")<\'"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\' and role_id="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 696
    iget-object p2, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {p2, p1}, Lcom/chipsea/code/db/DBUtil;->query(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 697
    :goto_53
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-eqz p2, :cond_61

    .line 698
    invoke-virtual {p0, p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->initWeightEntity(Landroid/database/Cursor;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p2

    .line 699
    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_53

    .line 701
    :cond_61
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 702
    monitor-exit v0

    return-object v1

    :catchall_66
    move-exception p1

    .line 703
    monitor-exit v0
    :try_end_68
    .catchall {:try_start_3 .. :try_end_68} :catchall_66

    throw p1
.end method

.method public findRoleDataById(J)Lcom/chipsea/mode/RoleDataInfo;
    .registers 11

    .line 520
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    const/4 v1, 0x0

    .line 523
    :try_start_4
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v3, "select * from cs_role_data where id=?"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    .line 525
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v4, v5

    invoke-virtual {v2, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 527
    :goto_29
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-eqz p2, :cond_34

    .line 528
    invoke-virtual {p0, p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->initWeightEntity(Landroid/database/Cursor;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v1

    goto :goto_29

    .line 530
    :cond_34
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 531
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 532
    monitor-exit v0

    return-object v1

    :catchall_3c
    move-exception p1

    .line 533
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_4 .. :try_end_3e} :catchall_3c

    throw p1
.end method

.method public findRoleDataByRoleIdAndTime(ILjava/lang/String;)Lcom/chipsea/mode/RoleDataInfo;
    .registers 7

    .line 184
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 186
    :try_start_3
    iget-object v1, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v1}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 188
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "select * from cs_role_data where role_id="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " and weight_time=datetime(\'"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\')"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {v1, p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 190
    :goto_31
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_3c

    .line 191
    invoke-virtual {p0, p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->initWeightEntity(Landroid/database/Cursor;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p2

    goto :goto_31

    .line 193
    :cond_3c
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 194
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 195
    monitor-exit v0

    return-object p2

    :catchall_44
    move-exception p1

    .line 196
    monitor-exit v0
    :try_end_46
    .catchall {:try_start_3 .. :try_end_46} :catchall_44

    throw p1
.end method

.method public findUnSyncRoleDatasByRoleId(I)Ljava/util/ArrayList;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    .line 610
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 611
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 612
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 614
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "select * from cs_role_data where role_id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " and id=0"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    invoke-virtual {v2, p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 616
    :goto_2c
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_3a

    .line 617
    invoke-virtual {p0, p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->initWeightEntity(Landroid/database/Cursor;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v3

    .line 618
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2c

    .line 620
    :cond_3a
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 621
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 622
    monitor-exit v0

    return-object v1

    :catchall_42
    move-exception p1

    .line 623
    monitor-exit v0
    :try_end_44
    .catchall {:try_start_3 .. :try_end_44} :catchall_42

    throw p1
.end method

.method public initWeightEntity(Landroid/database/Cursor;)Lcom/chipsea/mode/RoleDataInfo;
    .registers 5

    .line 200
    new-instance v0, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    const/4 v1, 0x0

    .line 201
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setId(J)V

    const/4 v1, 0x1

    .line 202
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getFloat(I)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    const/4 v1, 0x2

    .line 203
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    const/4 v1, 0x3

    .line 204
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getFloat(I)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setBmi(F)V

    const/4 v1, 0x4

    .line 205
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getFloat(I)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setAxunge(F)V

    const/4 v1, 0x5

    .line 206
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getFloat(I)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setBone(F)V

    const/4 v1, 0x6

    .line 207
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getFloat(I)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setMuscle(F)V

    const/4 v1, 0x7

    .line 208
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getFloat(I)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setWater(F)V

    const/16 v1, 0x8

    .line 209
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getFloat(I)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    const/16 v1, 0x9

    .line 210
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getFloat(I)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setBody_age(F)V

    const/16 v1, 0xa

    .line 211
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getFloat(I)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setViscera(F)V

    const/16 v1, 0xb

    .line 212
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    const/16 v1, 0xc

    .line 213
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    const/16 v1, 0xd

    .line 214
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setSync_time(Ljava/lang/String;)V

    const/16 v1, 0xe

    .line 215
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setIsdelete(I)V

    const/16 v1, 0xf

    .line 216
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setScaleWeight(Ljava/lang/String;)V

    const/16 v1, 0x10

    .line 217
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setScaleProperty(B)V

    const/16 v1, 0x11

    .line 218
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setProductid(J)V

    const/16 v1, 0x12

    .line 219
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setHeight(I)V

    const/16 v1, 0x13

    .line 220
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setSex(I)V

    const/16 v1, 0x14

    .line 221
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setAge(I)V

    const/16 v1, 0x15

    .line 222
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getFloat(I)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setR1(F)V

    const/16 v1, 0x16

    .line 223
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setScore(I)V

    const/16 v1, 0x17

    .line 224
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getFloat(I)F

    move-result p1

    invoke-virtual {v0, p1}, Lcom/chipsea/mode/RoleDataInfo;->setBw(F)V

    return-object v0
.end method

.method public instansContentValues(Lcom/chipsea/mode/RoleDataInfo;)Landroid/content/ContentValues;
    .registers 5

    .line 150
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 151
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getId()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 152
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "weight"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 153
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "weight_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "bmi"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 155
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "axunge"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 156
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "bone"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 157
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "muscle"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 158
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "water"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 159
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "metabolism"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 160
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBody_age()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "body_age"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 161
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getViscera()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "viscera"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 162
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAccount_id()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "account_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 163
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "role_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 164
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getSync_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "sync_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getIsdelete()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "isdelete"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 166
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleWeight()Ljava/lang/String;

    move-result-object v1

    const-string v2, "scaleweight"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 167
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result v1

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    const-string v2, "scaleproperty"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Byte;)V

    .line 168
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getProductid()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "productid"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 169
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getHeight()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "height"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 170
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getSex()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "sex"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 171
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAge()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "age"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 172
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getR1()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "r1"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 173
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScore()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "score"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 174
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBw()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    const-string v1, "bw"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    return-object v0
.end method

.method public modifyRoleDataByTime(Lcom/chipsea/mode/RoleDataInfo;)I
    .registers 6

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return p1

    .line 145
    :cond_4
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    .line 146
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v2

    invoke-virtual {p0, p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->instansContentValues(Lcom/chipsea/mode/RoleDataInfo;)Landroid/content/ContentValues;

    move-result-object p1

    const-string v3, "cs_role_data"

    .line 145
    invoke-virtual {v0, v3, v1, v2, p1}, Lcom/chipsea/code/db/DBUtil;->update(Ljava/lang/String;Ljava/lang/String;ILandroid/content/ContentValues;)I

    move-result p1

    return p1
.end method

.method public removeRoleData(J)I
    .registers 5

    .line 108
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    .line 109
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v1, p2

    const-string p1, "cs_role_data"

    const-string p2, "id=?"

    .line 108
    invoke-virtual {v0, p1, p2, v1}, Lcom/chipsea/code/db/DBUtil;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public removeRoleData(JLjava/lang/String;)I
    .registers 6

    .line 130
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    .line 131
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v1, p2

    const/4 p1, 0x1

    aput-object p3, v1, p1

    const-string p1, "cs_role_data"

    const-string p2, "role_id=? and weight_time=?"

    .line 130
    invoke-virtual {v0, p1, p2, v1}, Lcom/chipsea/code/db/DBUtil;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public removeRoleDataById(JJ)I
    .registers 7

    .line 113
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    .line 114
    invoke-static {p3, p4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p3

    const/4 p4, 0x0

    aput-object p3, v1, p4

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    const-string p1, "cs_role_data"

    const-string p2, "role_id=? and id=?"

    .line 113
    invoke-virtual {v0, p1, p2, v1}, Lcom/chipsea/code/db/DBUtil;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public removeRoleDataByRoleId(J)I
    .registers 5

    .line 119
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDBUtil;->dbUtil:Lcom/chipsea/code/db/DBUtil;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    .line 120
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v1, p2

    const-string p1, "cs_role_data"

    const-string p2, "role_id=?"

    .line 119
    invoke-virtual {v0, p1, p2, v1}, Lcom/chipsea/code/db/DBUtil;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1
.end method
