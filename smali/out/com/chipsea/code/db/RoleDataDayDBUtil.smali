.class public Lcom/chipsea/code/db/RoleDataDayDBUtil;
.super Ljava/lang/Object;
.source "RoleDataDayDBUtil.java"


# static fields
.field public static final CREATE_TABLE_ROLE_DATA_DAY:Ljava/lang/String; = "create table if not exists cs_role_data_day(id bigint not null, weight float null,weight_time date null,bmi float null,axunge float null,bone float null,muscle float null,water float null,metabolism float null,body_age float null,viscera float null,account_id integer not null, role_id integer not null,sync_time date null)"

.field private static final TABLE_NAME:Ljava/lang/String; = "cs_role_data_day"

.field private static instance:Lcom/chipsea/code/db/RoleDataDayDBUtil;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mDbUtil:Lcom/chipsea/code/db/DBUtil;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    invoke-static {p1}, Lcom/chipsea/code/db/DBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/DBUtil;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/code/db/RoleDataDayDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    .line 41
    iput-object p1, p0, Lcom/chipsea/code/db/RoleDataDayDBUtil;->mContext:Landroid/content/Context;

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDayDBUtil;
    .registers 2

    .line 45
    sget-object v0, Lcom/chipsea/code/db/RoleDataDayDBUtil;->instance:Lcom/chipsea/code/db/RoleDataDayDBUtil;

    if-nez v0, :cond_b

    .line 46
    new-instance v0, Lcom/chipsea/code/db/RoleDataDayDBUtil;

    invoke-direct {v0, p0}, Lcom/chipsea/code/db/RoleDataDayDBUtil;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/chipsea/code/db/RoleDataDayDBUtil;->instance:Lcom/chipsea/code/db/RoleDataDayDBUtil;

    .line 48
    :cond_b
    sget-object p0, Lcom/chipsea/code/db/RoleDataDayDBUtil;->instance:Lcom/chipsea/code/db/RoleDataDayDBUtil;

    return-object p0
.end method


# virtual methods
.method public createRoleDataDay(Lcom/chipsea/mode/RoleDataInfo;)J
    .registers 5

    .line 58
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 59
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getId()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 60
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "weight"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 61
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "weight_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "bmi"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 63
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "axunge"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 64
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "bone"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 65
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "muscle"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 66
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "water"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 67
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "metabolism"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 68
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBody_age()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "body_age"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 69
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getViscera()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "viscera"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 70
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAccount_id()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "account_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 71
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "role_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 72
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getSync_time()Ljava/lang/String;

    move-result-object p1

    const-string v1, "sync_time"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    iget-object p1, p0, Lcom/chipsea/code/db/RoleDataDayDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    const-string v1, "cs_role_data_day"

    invoke-virtual {p1, v1, v0}, Lcom/chipsea/code/db/DBUtil;->insert(Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v0

    return-wide v0
.end method

.method public finEarliestRoleDataByRoleId(I)Lcom/chipsea/mode/RoleDataInfo;
    .registers 7

    .line 165
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDayDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 166
    :try_start_3
    new-instance v1, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    .line 167
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataDayDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "select * from cs_role_data_day where role_id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " order by weight_time asc limit 0,1"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/chipsea/code/db/DBUtil;->query(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 170
    :goto_27
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_a5

    const/4 v2, 0x0

    .line 171
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setId(J)V

    const/4 v2, 0x1

    .line 172
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    const/4 v2, 0x2

    .line 173
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    const/4 v2, 0x3

    .line 174
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setBmi(F)V

    const/4 v2, 0x4

    .line 175
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setAxunge(F)V

    const/4 v2, 0x5

    .line 176
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setBone(F)V

    const/4 v2, 0x6

    .line 177
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setMuscle(F)V

    const/4 v2, 0x7

    .line 178
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setWater(F)V

    const/16 v2, 0x8

    .line 179
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    const/16 v2, 0x9

    .line 180
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setBody_age(F)V

    const/16 v2, 0xa

    .line 181
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setViscera(F)V

    const/16 v2, 0xb

    .line 182
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    const/16 v2, 0xc

    .line 183
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    const/16 v2, 0xd

    .line 184
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setSync_time(Ljava/lang/String;)V

    goto :goto_27

    .line 186
    :cond_a5
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 187
    monitor-exit v0

    return-object v1

    :catchall_aa
    move-exception p1

    .line 188
    monitor-exit v0
    :try_end_ac
    .catchall {:try_start_3 .. :try_end_ac} :catchall_aa

    throw p1
.end method

.method public findLastRoleDataByTimeAndRoleId(Ljava/lang/String;I)Lcom/chipsea/mode/RoleDataInfo;
    .registers 8

    .line 198
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDayDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    const/4 v1, 0x0

    .line 200
    :try_start_4
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataDayDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "select * from cs_role_data_day where role_id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, " and weight_time<datetime(\'"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\') and weight>0 order by weight_time desc limit 0,1"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/chipsea/code/db/DBUtil;->query(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 204
    :goto_2d
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-eqz p2, :cond_b1

    .line 205
    new-instance v1, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    const/4 p2, 0x0

    .line 206
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getInt(I)I

    move-result p2

    int-to-long v2, p2

    invoke-virtual {v1, v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setId(J)V

    const/4 p2, 0x1

    .line 207
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getFloat(I)F

    move-result p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    const/4 p2, 0x2

    .line 208
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    const/4 p2, 0x3

    .line 209
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getFloat(I)F

    move-result p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setBmi(F)V

    const/4 p2, 0x4

    .line 210
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getFloat(I)F

    move-result p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setAxunge(F)V

    const/4 p2, 0x5

    .line 211
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getFloat(I)F

    move-result p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setBone(F)V

    const/4 p2, 0x6

    .line 212
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getFloat(I)F

    move-result p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setMuscle(F)V

    const/4 p2, 0x7

    .line 213
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getFloat(I)F

    move-result p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setWater(F)V

    const/16 p2, 0x8

    .line 214
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getFloat(I)F

    move-result p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    const/16 p2, 0x9

    .line 215
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getFloat(I)F

    move-result p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setBody_age(F)V

    const/16 p2, 0xa

    .line 216
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getFloat(I)F

    move-result p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setViscera(F)V

    const/16 p2, 0xb

    .line 217
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getInt(I)I

    move-result p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    const/16 p2, 0xc

    .line 218
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getInt(I)I

    move-result p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    const/16 p2, 0xd

    .line 219
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setSync_time(Ljava/lang/String;)V

    goto/16 :goto_2d

    .line 221
    :cond_b1
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 222
    monitor-exit v0

    return-object v1

    :catchall_b6
    move-exception p1

    .line 223
    monitor-exit v0
    :try_end_b8
    .catchall {:try_start_4 .. :try_end_b8} :catchall_b6

    throw p1
.end method

.method public findRoleDataBetweenTimeLess(ILjava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;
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

    .line 272
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDayDBUtil;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v1

    const-string v2, "cs_role_data_day"

    const-string v3, "weight_time"

    move v4, p1

    move-object v5, p2

    move-object v6, p3

    .line 273
    invoke-virtual/range {v1 .. v6}, Lcom/chipsea/code/db/RoleDataDBUtil;->findRoleDataBetweenTimeLess(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    return-object p1
.end method

.method public findRoleDataDay(Ljava/lang/String;I)Lcom/chipsea/mode/RoleDataInfo;
    .registers 10

    .line 351
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDayDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    const/4 v1, 0x0

    .line 353
    :try_start_4
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataDayDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    const-string v3, "select * from cs_role_data_day where weight_time=? and role_id=?"

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/String;

    const/4 v6, 0x0

    aput-object p1, v5, v6

    .line 355
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v5, p2

    .line 353
    invoke-virtual {v2, v3, v5}, Lcom/chipsea/code/db/DBUtil;->query(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 356
    :goto_19
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_99

    .line 357
    new-instance v1, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    .line 358
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setId(J)V

    .line 359
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    .line 360
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    const/4 v2, 0x3

    .line 361
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setBmi(F)V

    const/4 v2, 0x4

    .line 362
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setAxunge(F)V

    const/4 v2, 0x5

    .line 363
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setBone(F)V

    const/4 v2, 0x6

    .line 364
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setMuscle(F)V

    const/4 v2, 0x7

    .line 365
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setWater(F)V

    const/16 v2, 0x8

    .line 366
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    const/16 v2, 0x9

    .line 367
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setBody_age(F)V

    const/16 v2, 0xa

    .line 368
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setViscera(F)V

    const/16 v2, 0xb

    .line 369
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    const/16 v2, 0xc

    .line 370
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    const/16 v2, 0xd

    .line 371
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setSync_time(Ljava/lang/String;)V

    goto :goto_19

    .line 373
    :cond_99
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 374
    monitor-exit v0

    return-object v1

    :catchall_9e
    move-exception p1

    .line 375
    monitor-exit v0
    :try_end_a0
    .catchall {:try_start_4 .. :try_end_a0} :catchall_9e

    throw p1
.end method

.method public findRoleDataDayAllByRoleId(I)Ljava/util/ArrayList;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    .line 131
    iget-object p1, p0, Lcom/chipsea/code/db/RoleDataDayDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter p1

    .line 132
    :try_start_3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 133
    iget-object v1, p0, Lcom/chipsea/code/db/RoleDataDayDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    const-string v2, "select * from cs_role_data_day"

    invoke-virtual {v1, v2}, Lcom/chipsea/code/db/DBUtil;->query(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 136
    :goto_10
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_97

    .line 137
    new-instance v2, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v2}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    const/4 v3, 0x0

    .line 138
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    int-to-long v3, v3

    invoke-virtual {v2, v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setId(J)V

    const/4 v3, 0x1

    .line 139
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    const/4 v3, 0x2

    .line 140
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    const/4 v3, 0x3

    .line 141
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setBmi(F)V

    const/4 v3, 0x4

    .line 142
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setAxunge(F)V

    const/4 v3, 0x5

    .line 143
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setBone(F)V

    const/4 v3, 0x6

    .line 144
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setMuscle(F)V

    const/4 v3, 0x7

    .line 145
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setWater(F)V

    const/16 v3, 0x8

    .line 146
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    const/16 v3, 0x9

    .line 147
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setBody_age(F)V

    const/16 v3, 0xa

    .line 148
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setViscera(F)V

    const/16 v3, 0xb

    .line 149
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    const/16 v3, 0xc

    .line 150
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    const/16 v3, 0xd

    .line 151
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setSync_time(Ljava/lang/String;)V

    .line 152
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_10

    .line 154
    :cond_97
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 155
    monitor-exit p1

    return-object v0

    :catchall_9c
    move-exception v0

    .line 156
    monitor-exit p1
    :try_end_9e
    .catchall {:try_start_3 .. :try_end_9e} :catchall_9c

    throw v0
.end method

.method public findRoleDataDayBetweenTime(ILjava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;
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

    .line 233
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDayDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 234
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 235
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataDayDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 237
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "select * from cs_role_data_day where weight_time Between \'"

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

    .line 240
    invoke-virtual {v2, p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 241
    :goto_3a
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-eqz p2, :cond_c1

    .line 242
    new-instance p2, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {p2}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    const/4 p3, 0x0

    .line 243
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getInt(I)I

    move-result p3

    int-to-long v3, p3

    invoke-virtual {p2, v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setId(J)V

    const/4 p3, 0x1

    .line 244
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getFloat(I)F

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    const/4 p3, 0x2

    .line 245
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    const/4 p3, 0x3

    .line 246
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getFloat(I)F

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setBmi(F)V

    const/4 p3, 0x4

    .line 247
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getFloat(I)F

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setAxunge(F)V

    const/4 p3, 0x5

    .line 248
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getFloat(I)F

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setBone(F)V

    const/4 p3, 0x6

    .line 249
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getFloat(I)F

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setMuscle(F)V

    const/4 p3, 0x7

    .line 250
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getFloat(I)F

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setWater(F)V

    const/16 p3, 0x8

    .line 251
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getFloat(I)F

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    const/16 p3, 0x9

    .line 252
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getFloat(I)F

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setBody_age(F)V

    const/16 p3, 0xa

    .line 253
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getFloat(I)F

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setViscera(F)V

    const/16 p3, 0xb

    .line 254
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getInt(I)I

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    const/16 p3, 0xc

    .line 255
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getInt(I)I

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    const/16 p3, 0xd

    .line 256
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setSync_time(Ljava/lang/String;)V

    .line 257
    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_3a

    .line 259
    :cond_c1
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 260
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 261
    monitor-exit v0

    return-object v1

    :catchall_c9
    move-exception p1

    .line 262
    monitor-exit v0
    :try_end_cb
    .catchall {:try_start_3 .. :try_end_cb} :catchall_c9

    throw p1
.end method

.method public findRoleDataDayById(I)Lcom/chipsea/mode/RoleDataInfo;
    .registers 10

    .line 319
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDayDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    const/4 v1, 0x0

    .line 321
    :try_start_4
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataDayDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    const-string v3, "select * from cs_role_data_day where role_id=?"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/String;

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

    invoke-virtual {v2, v3, v5}, Lcom/chipsea/code/db/DBUtil;->query(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 323
    :goto_25
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_a7

    .line 324
    new-instance v1, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    .line 325
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setId(J)V

    .line 326
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    const/4 v2, 0x2

    .line 327
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    const/4 v2, 0x3

    .line 328
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setBmi(F)V

    const/4 v2, 0x4

    .line 329
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setAxunge(F)V

    const/4 v2, 0x5

    .line 330
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setBone(F)V

    const/4 v2, 0x6

    .line 331
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setMuscle(F)V

    const/4 v2, 0x7

    .line 332
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setWater(F)V

    const/16 v2, 0x8

    .line 333
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    const/16 v2, 0x9

    .line 334
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setBody_age(F)V

    const/16 v2, 0xa

    .line 335
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setViscera(F)V

    const/16 v2, 0xb

    .line 336
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    const/16 v2, 0xc

    .line 337
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    const/16 v2, 0xd

    .line 338
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setSync_time(Ljava/lang/String;)V

    goto/16 :goto_25

    .line 340
    :cond_a7
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 341
    monitor-exit v0

    return-object v1

    :catchall_ac
    move-exception p1

    .line 342
    monitor-exit v0
    :try_end_ae
    .catchall {:try_start_4 .. :try_end_ae} :catchall_ac

    throw p1
.end method

.method public findRoleDataDayInMonth(I)Ljava/util/ArrayList;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    .line 283
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDayDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 284
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 285
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDataDayDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "select * from cs_role_data_day where weight_time >= date(\'now\', \'localtime\', \'start of month\') and role_id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 286
    invoke-virtual {v2, p1}, Lcom/chipsea/code/db/DBUtil;->query(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 290
    :goto_21
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_a8

    .line 291
    new-instance v2, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v2}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    const/4 v3, 0x0

    .line 292
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    int-to-long v3, v3

    invoke-virtual {v2, v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setId(J)V

    const/4 v3, 0x1

    .line 293
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    const/4 v3, 0x2

    .line 294
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    const/4 v3, 0x3

    .line 295
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setBmi(F)V

    const/4 v3, 0x4

    .line 296
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setAxunge(F)V

    const/4 v3, 0x5

    .line 297
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setBone(F)V

    const/4 v3, 0x6

    .line 298
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setMuscle(F)V

    const/4 v3, 0x7

    .line 299
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setWater(F)V

    const/16 v3, 0x8

    .line 300
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    const/16 v3, 0x9

    .line 301
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setBody_age(F)V

    const/16 v3, 0xa

    .line 302
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setViscera(F)V

    const/16 v3, 0xb

    .line 303
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    const/16 v3, 0xc

    .line 304
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    const/16 v3, 0xd

    .line 305
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RoleDataInfo;->setSync_time(Ljava/lang/String;)V

    .line 306
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_21

    .line 308
    :cond_a8
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 309
    monitor-exit v0

    return-object v1

    :catchall_ad
    move-exception p1

    .line 310
    monitor-exit v0
    :try_end_af
    .catchall {:try_start_3 .. :try_end_af} :catchall_ad

    throw p1
.end method

.method public modifyRoleDataDay(Lcom/chipsea/mode/RoleDataInfo;)I
    .registers 6

    .line 106
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 107
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getId()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 108
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "weight"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 109
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "weight_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "bmi"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 111
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "axunge"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 112
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "bone"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 113
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "muscle"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 114
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "water"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 115
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "metabolism"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 116
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBody_age()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "body_age"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 117
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getViscera()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "viscera"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 118
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAccount_id()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "account_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 119
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "role_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 120
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getSync_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "sync_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    iget-object v1, p0, Lcom/chipsea/code/db/RoleDataDayDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v2

    .line 122
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result p1

    const-string v3, "cs_role_data_day"

    .line 121
    invoke-virtual {v1, v3, v2, p1, v0}, Lcom/chipsea/code/db/DBUtil;->update(Ljava/lang/String;Ljava/lang/String;ILandroid/content/ContentValues;)I

    move-result p1

    return p1
.end method

.method public removeRoleDataDay(I)I
    .registers 5

    .line 84
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDayDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    .line 85
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "cs_role_data_day"

    const-string v2, "role_id=?"

    .line 84
    invoke-virtual {v0, p1, v2, v1}, Lcom/chipsea/code/db/DBUtil;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public removeRoleDataDayByTimeAndRoleId(Ljava/lang/String;I)I
    .registers 6

    .line 95
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDataDayDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 96
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    const-string p1, "cs_role_data_day"

    const-string p2, "weight_time=? and role_id=?"

    .line 95
    invoke-virtual {v0, p1, p2, v1}, Lcom/chipsea/code/db/DBUtil;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1
.end method
