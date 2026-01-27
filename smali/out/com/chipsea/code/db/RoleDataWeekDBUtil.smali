.class public Lcom/chipsea/code/db/RoleDataWeekDBUtil;
.super Ljava/lang/Object;
.source "RoleDataWeekDBUtil.java"


# static fields
.field public static final CREATE_TABLE_ROLE_DATA_WEEK:Ljava/lang/String; = "create table if not exists cs_role_data_week (id bigint not null, weight float null,weight_time date null,bmi float null,axunge float null,bone float null,muscle float null,water float null,metabolism float null,body_age float null,viscera float null,account_id integer not null, role_id integer not null,sync_time date null)"

.field private static instance:Lcom/chipsea/code/db/RoleDataWeekDBUtil;


# instance fields
.field private context:Landroid/content/Context;

.field private mDBUtil:Lcom/chipsea/code/db/DBUtil;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->context:Landroid/content/Context;

    .line 41
    invoke-static {p1}, Lcom/chipsea/code/db/DBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/DBUtil;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataWeekDBUtil;
    .registers 2

    .line 48
    sget-object v0, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->instance:Lcom/chipsea/code/db/RoleDataWeekDBUtil;

    if-nez v0, :cond_b

    .line 49
    new-instance v0, Lcom/chipsea/code/db/RoleDataWeekDBUtil;

    invoke-direct {v0, p0}, Lcom/chipsea/code/db/RoleDataWeekDBUtil;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->instance:Lcom/chipsea/code/db/RoleDataWeekDBUtil;

    .line 51
    :cond_b
    sget-object p0, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->instance:Lcom/chipsea/code/db/RoleDataWeekDBUtil;

    return-object p0
.end method


# virtual methods
.method public createRoleDataWeek(Lcom/chipsea/mode/RoleDataInfo;)J
    .registers 5

    .line 61
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 62
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getId()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 63
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "weight"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 64
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "weight_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "bmi"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 66
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "axunge"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 67
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "bone"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 68
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "muscle"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 69
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "water"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 70
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "metabolism"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 71
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBody_age()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "body_age"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 72
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getViscera()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "viscera"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 73
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAccount_id()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "account_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 74
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "role_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 75
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getSync_time()Ljava/lang/String;

    move-result-object p1

    const-string v1, "sync_time"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    iget-object p1, p0, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    const-string v1, "cs_role_data_week"

    invoke-virtual {p1, v1, v0}, Lcom/chipsea/code/db/DBUtil;->insert(Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v0

    return-wide v0
.end method

.method public findLastWeekRoleDataByTimeAndRoleId(Ljava/lang/String;I)Lcom/chipsea/mode/RoleDataInfo;
    .registers 8

    .line 103
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    const/4 v1, 0x0

    .line 105
    :try_start_4
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "select * from cs_role_data_week where role_id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, " and weight_time<datetime(\'"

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

    .line 108
    :goto_2d
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-eqz p2, :cond_b1

    .line 109
    new-instance v1, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    const/4 p2, 0x0

    .line 110
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getInt(I)I

    move-result p2

    int-to-long v2, p2

    invoke-virtual {v1, v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setId(J)V

    const/4 p2, 0x1

    .line 111
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getFloat(I)F

    move-result p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    const/4 p2, 0x2

    .line 112
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    const/4 p2, 0x3

    .line 113
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getFloat(I)F

    move-result p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setBmi(F)V

    const/4 p2, 0x4

    .line 114
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getFloat(I)F

    move-result p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setAxunge(F)V

    const/4 p2, 0x5

    .line 115
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getFloat(I)F

    move-result p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setBone(F)V

    const/4 p2, 0x6

    .line 116
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getFloat(I)F

    move-result p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setMuscle(F)V

    const/4 p2, 0x7

    .line 117
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getFloat(I)F

    move-result p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setWater(F)V

    const/16 p2, 0x8

    .line 118
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getFloat(I)F

    move-result p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    const/16 p2, 0x9

    .line 119
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getFloat(I)F

    move-result p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setBody_age(F)V

    const/16 p2, 0xa

    .line 120
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getFloat(I)F

    move-result p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setViscera(F)V

    const/16 p2, 0xb

    .line 121
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getInt(I)I

    move-result p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    const/16 p2, 0xc

    .line 122
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getInt(I)I

    move-result p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    const/16 p2, 0xd

    .line 123
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setSync_time(Ljava/lang/String;)V

    goto/16 :goto_2d

    .line 125
    :cond_b1
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 126
    monitor-exit v0

    return-object v1

    :catchall_b6
    move-exception p1

    .line 127
    monitor-exit v0
    :try_end_b8
    .catchall {:try_start_4 .. :try_end_b8} :catchall_b6

    throw p1
.end method

.method public findRoleDataWeekAllByRoleId(I)Ljava/util/ArrayList;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    .line 184
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 185
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 186
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 188
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "select * from cs_role_data_week where role_id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    invoke-virtual {v2, p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 190
    :goto_26
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_ad

    .line 191
    new-instance v3, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v3}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    const/4 v4, 0x0

    .line 192
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    int-to-long v4, v4

    invoke-virtual {v3, v4, v5}, Lcom/chipsea/mode/RoleDataInfo;->setId(J)V

    const/4 v4, 0x1

    .line 193
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    const/4 v4, 0x2

    .line 194
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    const/4 v4, 0x3

    .line 195
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setBmi(F)V

    const/4 v4, 0x4

    .line 196
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setAxunge(F)V

    const/4 v4, 0x5

    .line 197
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setBone(F)V

    const/4 v4, 0x6

    .line 198
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setMuscle(F)V

    const/4 v4, 0x7

    .line 199
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setWater(F)V

    const/16 v4, 0x8

    .line 200
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    const/16 v4, 0x9

    .line 201
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setBody_age(F)V

    const/16 v4, 0xa

    .line 202
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setViscera(F)V

    const/16 v4, 0xb

    .line 203
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    const/16 v4, 0xc

    .line 204
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    const/16 v4, 0xd

    .line 205
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setSync_time(Ljava/lang/String;)V

    .line 206
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_26

    .line 208
    :cond_ad
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 209
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 210
    monitor-exit v0

    return-object v1

    :catchall_b5
    move-exception p1

    .line 211
    monitor-exit v0
    :try_end_b7
    .catchall {:try_start_3 .. :try_end_b7} :catchall_b5

    throw p1
.end method

.method public findRoleDataWeekBetweenTime(ILjava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    .line 294
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 295
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 296
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 298
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "select * from cs_role_data_week where weight_time Between \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, "\' and  \'"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "\' and role_id="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    .line 300
    invoke-virtual {v2, p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 301
    :goto_3a
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-eqz p2, :cond_c1

    .line 302
    new-instance p2, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {p2}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    const/4 p3, 0x0

    .line 303
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getInt(I)I

    move-result p3

    int-to-long v3, p3

    invoke-virtual {p2, v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setId(J)V

    const/4 p3, 0x1

    .line 304
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getFloat(I)F

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    const/4 p3, 0x2

    .line 305
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    const/4 p3, 0x3

    .line 306
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getFloat(I)F

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setBmi(F)V

    const/4 p3, 0x4

    .line 307
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getFloat(I)F

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setAxunge(F)V

    const/4 p3, 0x5

    .line 308
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getFloat(I)F

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setBone(F)V

    const/4 p3, 0x6

    .line 309
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getFloat(I)F

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setMuscle(F)V

    const/4 p3, 0x7

    .line 310
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getFloat(I)F

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setWater(F)V

    const/16 p3, 0x8

    .line 311
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getFloat(I)F

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    const/16 p3, 0x9

    .line 312
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getFloat(I)F

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setBody_age(F)V

    const/16 p3, 0xa

    .line 313
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getFloat(I)F

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setViscera(F)V

    const/16 p3, 0xb

    .line 314
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getInt(I)I

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    const/16 p3, 0xc

    .line 315
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getInt(I)I

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    const/16 p3, 0xd

    .line 316
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setSync_time(Ljava/lang/String;)V

    .line 317
    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_3a

    .line 319
    :cond_c1
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 320
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 321
    monitor-exit v0

    return-object v1

    :catchall_c9
    move-exception p1

    .line 322
    monitor-exit v0
    :try_end_cb
    .catchall {:try_start_3 .. :try_end_cb} :catchall_c9

    throw p1
.end method

.method public findRoleDataWeekById(I)Lcom/chipsea/mode/RoleDataInfo;
    .registers 11

    .line 220
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    const/4 v1, 0x0

    .line 223
    :try_start_4
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v3, "select * from cs_role_data_week where id=?"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/String;

    .line 226
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v6, 0x0

    aput-object p1, v5, v6

    invoke-virtual {v2, v3, v5}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 228
    :goto_29
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_ab

    .line 229
    new-instance v1, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    .line 230
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    int-to-long v7, v3

    invoke-virtual {v1, v7, v8}, Lcom/chipsea/mode/RoleDataInfo;->setId(J)V

    .line 231
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    const/4 v3, 0x2

    .line 232
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    const/4 v3, 0x3

    .line 233
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setBmi(F)V

    const/4 v3, 0x4

    .line 234
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setAxunge(F)V

    const/4 v3, 0x5

    .line 235
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setBone(F)V

    const/4 v3, 0x6

    .line 236
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setMuscle(F)V

    const/4 v3, 0x7

    .line 237
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setWater(F)V

    const/16 v3, 0x8

    .line 238
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    const/16 v3, 0x9

    .line 239
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setBody_age(F)V

    const/16 v3, 0xa

    .line 240
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setViscera(F)V

    const/16 v3, 0xb

    .line 241
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    const/16 v3, 0xc

    .line 242
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    const/16 v3, 0xd

    .line 243
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setSync_time(Ljava/lang/String;)V

    goto/16 :goto_29

    .line 245
    :cond_ab
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 246
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 247
    monitor-exit v0

    return-object v1

    :catchall_b3
    move-exception p1

    .line 248
    monitor-exit v0
    :try_end_b5
    .catchall {:try_start_4 .. :try_end_b5} :catchall_b3

    throw p1
.end method

.method public findRoleDataWeekByTimeAndRoleId(Ljava/lang/String;I)Lcom/chipsea/mode/RoleDataInfo;
    .registers 12

    .line 257
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    const/4 v1, 0x0

    .line 260
    :try_start_4
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v3, "select * from cs_role_data_week where weight_time=? and role_id=?"

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/String;

    const/4 v6, 0x0

    aput-object p1, v5, v6

    .line 263
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v5, p2

    invoke-virtual {v2, v3, v5}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 264
    :goto_1d
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_9d

    .line 265
    new-instance v1, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    .line 266
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    int-to-long v7, v3

    invoke-virtual {v1, v7, v8}, Lcom/chipsea/mode/RoleDataInfo;->setId(J)V

    .line 267
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    .line 268
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    const/4 v3, 0x3

    .line 269
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setBmi(F)V

    const/4 v3, 0x4

    .line 270
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setAxunge(F)V

    const/4 v3, 0x5

    .line 271
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setBone(F)V

    const/4 v3, 0x6

    .line 272
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setMuscle(F)V

    const/4 v3, 0x7

    .line 273
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setWater(F)V

    const/16 v3, 0x8

    .line 274
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    const/16 v3, 0x9

    .line 275
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setBody_age(F)V

    const/16 v3, 0xa

    .line 276
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setViscera(F)V

    const/16 v3, 0xb

    .line 277
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    const/16 v3, 0xc

    .line 278
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    const/16 v3, 0xd

    .line 279
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setSync_time(Ljava/lang/String;)V

    goto :goto_1d

    .line 281
    :cond_9d
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 282
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 283
    monitor-exit v0

    return-object v1

    :catchall_a5
    move-exception p1

    .line 284
    monitor-exit v0
    :try_end_a7
    .catchall {:try_start_4 .. :try_end_a7} :catchall_a5

    throw p1
.end method

.method public modifyRoleDataWeek(Lcom/chipsea/mode/RoleDataInfo;)I
    .registers 6

    .line 159
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 160
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getId()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 161
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "weight"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 162
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "weight_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 163
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "bmi"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 164
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "axunge"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 165
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "bone"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 166
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "muscle"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 167
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "water"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 168
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "metabolism"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 169
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBody_age()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "body_age"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 170
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getViscera()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "viscera"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 171
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAccount_id()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "account_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 172
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "role_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 173
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getSync_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "sync_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    iget-object v1, p0, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v2

    .line 175
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result p1

    const-string v3, "cs_role_data_week"

    .line 174
    invoke-virtual {v1, v3, v2, p1, v0}, Lcom/chipsea/code/db/DBUtil;->update(Ljava/lang/String;Ljava/lang/String;ILandroid/content/ContentValues;)I

    move-result p1

    return p1
.end method

.method public removeRoleDataWeekById(I)I
    .registers 5

    .line 137
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    .line 138
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "cs_role_data_week"

    const-string v2, "id=?"

    .line 137
    invoke-virtual {v0, p1, v2, v1}, Lcom/chipsea/code/db/DBUtil;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public removeRoleDataWeekByRoleId(I)I
    .registers 5

    .line 86
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    .line 87
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "cs_role_data_week"

    const-string v2, "role_id=?"

    .line 86
    invoke-virtual {v0, p1, v2, v1}, Lcom/chipsea/code/db/DBUtil;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public removeRoleDataWeekByTime(Ljava/lang/String;)I
    .registers 5

    .line 148
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "cs_role_data_week"

    const-string v2, "weight_time=?"

    invoke-virtual {v0, p1, v2, v1}, Lcom/chipsea/code/db/DBUtil;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public removeRoleDataWeekByTimeAndRoleId(Ljava/lang/String;I)V
    .registers 6

    .line 92
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 93
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    const-string p1, "cs_role_data_week"

    const-string p2, "weight_time=? and role_id=?"

    .line 92
    invoke-virtual {v0, p1, p2, v1}, Lcom/chipsea/code/db/DBUtil;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method
