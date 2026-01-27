.class public Lcom/chipsea/code/db/RoleDataMonthDBUtil;
.super Ljava/lang/Object;
.source "RoleDataMonthDBUtil.java"


# static fields
.field public static final CREATE_TABLE_ROLE_DATA_MONTH:Ljava/lang/String; = "create table if not exists cs_role_data_month (id bigint not null, weight float null,weight_time date null,bmi float null,axunge float null,bone float null,muscle float null,water float null,metabolism float null,body_age float null,viscera float null,account_id integer not null, role_id integer not null,sync_time date null)"

.field private static instance:Lcom/chipsea/code/db/RoleDataMonthDBUtil;


# instance fields
.field private context:Landroid/content/Context;

.field private mDBUtil:Lcom/chipsea/code/db/DBUtil;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/chipsea/code/db/RoleDataMonthDBUtil;->context:Landroid/content/Context;

    .line 41
    invoke-static {p1}, Lcom/chipsea/code/db/DBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/DBUtil;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/code/db/RoleDataMonthDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataMonthDBUtil;
    .registers 2

    .line 48
    sget-object v0, Lcom/chipsea/code/db/RoleDataMonthDBUtil;->instance:Lcom/chipsea/code/db/RoleDataMonthDBUtil;

    if-nez v0, :cond_b

    .line 49
    new-instance v0, Lcom/chipsea/code/db/RoleDataMonthDBUtil;

    invoke-direct {v0, p0}, Lcom/chipsea/code/db/RoleDataMonthDBUtil;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/chipsea/code/db/RoleDataMonthDBUtil;->instance:Lcom/chipsea/code/db/RoleDataMonthDBUtil;

    .line 51
    :cond_b
    sget-object p0, Lcom/chipsea/code/db/RoleDataMonthDBUtil;->instance:Lcom/chipsea/code/db/RoleDataMonthDBUtil;

    return-object p0
.end method


# virtual methods
.method public createRoleDataMonth(Lcom/chipsea/mode/RoleDataInfo;)J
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
    iget-object p1, p0, Lcom/chipsea/code/db/RoleDataMonthDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    const-string v1, "cs_role_data_month"

    invoke-virtual {p1, v1, v0}, Lcom/chipsea/code/db/DBUtil;->insert(Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v0

    return-wide v0
.end method

.method public findRoleDataMonthAllByRoleId(I)Ljava/util/ArrayList;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    .line 158
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataMonthDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 159
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 160
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataMonthDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 162
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "select * from cs_role_data_month where role_id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    invoke-virtual {v2, p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 164
    :goto_26
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_ad

    .line 165
    new-instance v3, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v3}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    const/4 v4, 0x0

    .line 166
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    int-to-long v4, v4

    invoke-virtual {v3, v4, v5}, Lcom/chipsea/mode/RoleDataInfo;->setId(J)V

    const/4 v4, 0x1

    .line 167
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    const/4 v4, 0x2

    .line 168
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    const/4 v4, 0x3

    .line 169
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setBmi(F)V

    const/4 v4, 0x4

    .line 170
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setAxunge(F)V

    const/4 v4, 0x5

    .line 171
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setBone(F)V

    const/4 v4, 0x6

    .line 172
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setMuscle(F)V

    const/4 v4, 0x7

    .line 173
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setWater(F)V

    const/16 v4, 0x8

    .line 174
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    const/16 v4, 0x9

    .line 175
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setBody_age(F)V

    const/16 v4, 0xa

    .line 176
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setViscera(F)V

    const/16 v4, 0xb

    .line 177
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    const/16 v4, 0xc

    .line 178
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    const/16 v4, 0xd

    .line 179
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setSync_time(Ljava/lang/String;)V

    .line 180
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_26

    .line 182
    :cond_ad
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 183
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 184
    monitor-exit v0

    return-object v1

    :catchall_b5
    move-exception p1

    .line 185
    monitor-exit v0
    :try_end_b7
    .catchall {:try_start_3 .. :try_end_b7} :catchall_b5

    throw p1
.end method

.method public findRoleDataMonthBetweenTime(ILjava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 11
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

    .line 267
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataMonthDBUtil;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v1

    const-string v2, "cs_role_data_month"

    const-string v3, "weight_time"

    move v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-virtual/range {v1 .. v6}, Lcom/chipsea/code/db/RoleDataDBUtil;->findRoleDataBetweenTime(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    return-object p1
.end method

.method public findRoleDataMonthById(I)Lcom/chipsea/mode/RoleDataInfo;
    .registers 11

    .line 194
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataMonthDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    const/4 v1, 0x0

    .line 197
    :try_start_4
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataMonthDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v3, "select * from cs_role_data_month where id=?"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/String;

    .line 200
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

    .line 201
    :goto_29
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_ab

    .line 202
    new-instance v1, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    .line 203
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    int-to-long v7, v3

    invoke-virtual {v1, v7, v8}, Lcom/chipsea/mode/RoleDataInfo;->setId(J)V

    .line 204
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    const/4 v3, 0x2

    .line 205
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    const/4 v3, 0x3

    .line 206
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setBmi(F)V

    const/4 v3, 0x4

    .line 207
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setAxunge(F)V

    const/4 v3, 0x5

    .line 208
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setBone(F)V

    const/4 v3, 0x6

    .line 209
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setMuscle(F)V

    const/4 v3, 0x7

    .line 210
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setWater(F)V

    const/16 v3, 0x8

    .line 211
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    const/16 v3, 0x9

    .line 212
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setBody_age(F)V

    const/16 v3, 0xa

    .line 213
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setViscera(F)V

    const/16 v3, 0xb

    .line 214
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    const/16 v3, 0xc

    .line 215
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    const/16 v3, 0xd

    .line 216
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setSync_time(Ljava/lang/String;)V

    goto/16 :goto_29

    .line 218
    :cond_ab
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 219
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 220
    monitor-exit v0

    return-object v1

    :catchall_b3
    move-exception p1

    .line 221
    monitor-exit v0
    :try_end_b5
    .catchall {:try_start_4 .. :try_end_b5} :catchall_b3

    throw p1
.end method

.method public findRoleDataMonthByTime(Ljava/lang/String;I)Lcom/chipsea/mode/RoleDataInfo;
    .registers 12

    .line 230
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataMonthDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    const/4 v1, 0x0

    .line 233
    :try_start_4
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataMonthDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v3, "select * from cs_role_data_month where weight_time=? and role_id=?"

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/String;

    const/4 v6, 0x0

    aput-object p1, v5, v6

    .line 236
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v5, p2

    invoke-virtual {v2, v3, v5}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 237
    :goto_1d
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_9d

    .line 238
    new-instance v1, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    .line 239
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    int-to-long v7, v3

    invoke-virtual {v1, v7, v8}, Lcom/chipsea/mode/RoleDataInfo;->setId(J)V

    .line 240
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    .line 241
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    const/4 v3, 0x3

    .line 242
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setBmi(F)V

    const/4 v3, 0x4

    .line 243
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setAxunge(F)V

    const/4 v3, 0x5

    .line 244
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setBone(F)V

    const/4 v3, 0x6

    .line 245
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setMuscle(F)V

    const/4 v3, 0x7

    .line 246
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setWater(F)V

    const/16 v3, 0x8

    .line 247
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    const/16 v3, 0x9

    .line 248
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setBody_age(F)V

    const/16 v3, 0xa

    .line 249
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setViscera(F)V

    const/16 v3, 0xb

    .line 250
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    const/16 v3, 0xc

    .line 251
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    const/16 v3, 0xd

    .line 252
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleDataInfo;->setSync_time(Ljava/lang/String;)V

    goto :goto_1d

    .line 254
    :cond_9d
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 255
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 256
    monitor-exit v0

    return-object v1

    :catchall_a5
    move-exception p1

    .line 257
    monitor-exit v0
    :try_end_a7
    .catchall {:try_start_4 .. :try_end_a7} :catchall_a5

    throw p1
.end method

.method public modifyRoleDataMonth(Lcom/chipsea/mode/RoleDataInfo;)I
    .registers 6

    .line 108
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 109
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getId()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 110
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "weight"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 111
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "weight_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "bmi"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 113
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "axunge"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 114
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "bone"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 115
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "muscle"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 116
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "water"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 117
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "metabolism"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 118
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBody_age()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "body_age"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 119
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getViscera()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "viscera"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 120
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAccount_id()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "account_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 121
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "role_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 122
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getSync_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "sync_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    iget-object v1, p0, Lcom/chipsea/code/db/RoleDataMonthDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getId()J

    move-result-wide v2

    const-string p1, "cs_role_data_month"

    invoke-virtual {v1, p1, v2, v3, v0}, Lcom/chipsea/code/db/DBUtil;->update(Ljava/lang/String;JLandroid/content/ContentValues;)I

    move-result p1

    return p1
.end method

.method public modifyRoleDataMonthByTime(Lcom/chipsea/mode/RoleDataInfo;)I
    .registers 6

    .line 133
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 134
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getId()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 135
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "weight"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 136
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "weight_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "bmi"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 138
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "axunge"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 139
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "bone"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 140
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "muscle"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 141
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "water"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 142
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "metabolism"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 143
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBody_age()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "body_age"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 144
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getViscera()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "viscera"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 145
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAccount_id()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "account_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 146
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "role_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 147
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getSync_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "sync_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    iget-object v1, p0, Lcom/chipsea/code/db/RoleDataMonthDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v2

    .line 149
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result p1

    const-string v3, "cs_role_data_month"

    .line 148
    invoke-virtual {v1, v3, v2, p1, v0}, Lcom/chipsea/code/db/DBUtil;->update(Ljava/lang/String;Ljava/lang/String;ILandroid/content/ContentValues;)I

    move-result p1

    return p1
.end method

.method public removeRoleDataMonth(I)I
    .registers 5

    .line 86
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataMonthDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    .line 87
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "cs_role_data_month"

    const-string v2, "role_id=?"

    .line 86
    invoke-virtual {v0, p1, v2, v1}, Lcom/chipsea/code/db/DBUtil;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public removeRoleDataMonthByTime(Ljava/lang/String;)I
    .registers 5

    .line 97
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataMonthDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "cs_role_data_month"

    const-string v2, "weight_time=?"

    invoke-virtual {v0, p1, v2, v1}, Lcom/chipsea/code/db/DBUtil;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1
.end method
