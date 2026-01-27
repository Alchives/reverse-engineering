.class public Lcom/chipsea/code/db/DBUtil;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "DBUtil.java"


# static fields
.field public static final DB_NAME:Ljava/lang/String; = "chipsea.db"

.field public static final DB_VERSION:I = 0x7

.field public static final TAG:Ljava/lang/String; = "DBUtil"

.field private static instance:Lcom/chipsea/code/db/DBUtil;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .registers 5

    const-string v0, "chipsea.db"

    const/4 v1, 0x0

    const/4 v2, 0x7

    .line 32
    invoke-direct {p0, p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/DBUtil;
    .registers 2

    .line 93
    sget-object v0, Lcom/chipsea/code/db/DBUtil;->instance:Lcom/chipsea/code/db/DBUtil;

    if-nez v0, :cond_f

    .line 94
    new-instance v0, Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/chipsea/code/db/DBUtil;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/chipsea/code/db/DBUtil;->instance:Lcom/chipsea/code/db/DBUtil;

    .line 96
    :cond_f
    sget-object p0, Lcom/chipsea/code/db/DBUtil;->instance:Lcom/chipsea/code/db/DBUtil;

    return-object p0
.end method


# virtual methods
.method public clearTables(I)V
    .registers 3

    .line 254
    monitor-enter p0

    :try_start_1
    const-string v0, "cs_role"

    .line 259
    invoke-virtual {p0, v0, p1}, Lcom/chipsea/code/db/DBUtil;->deleteWithAccoutId(Ljava/lang/String;I)I

    const-string v0, "cs_weight_remind"

    .line 260
    invoke-virtual {p0, v0, p1}, Lcom/chipsea/code/db/DBUtil;->deleteWithAccoutId(Ljava/lang/String;I)I

    .line 261
    monitor-exit p0

    return-void

    :catchall_d
    move-exception p1

    monitor-exit p0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_d

    throw p1
.end method

.method public close()V
    .registers 3

    .line 79
    monitor-enter p0

    .line 81
    :try_start_1
    invoke-virtual {p0}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_8} :catch_b
    .catchall {:try_start_1 .. :try_end_8} :catchall_9

    goto :goto_15

    :catchall_9
    move-exception v0

    goto :goto_17

    :catch_b
    move-exception v0

    :try_start_c
    const-string v1, "DBUtil"

    .line 83
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/chipsea/code/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    :goto_15
    monitor-exit p0

    return-void

    :goto_17
    monitor-exit p0
    :try_end_18
    .catchall {:try_start_c .. :try_end_18} :catchall_9

    throw v0
.end method

.method public delete(Ljava/lang/String;I)I
    .registers 6

    .line 212
    monitor-enter p0

    :try_start_1
    const-string v0, "id=?"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    .line 213
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v1, v2

    invoke-virtual {p0, p1, v0, v1}, Lcom/chipsea/code/db/DBUtil;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    monitor-exit p0

    return p1

    :catchall_13
    move-exception p1

    .line 214
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_13

    throw p1
.end method

.method public delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 5

    .line 221
    monitor-enter p0

    .line 222
    :try_start_1
    invoke-virtual {p0}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_1b

    .line 224
    :try_start_5
    invoke-virtual {v0, p1, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    .line 225
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_c} :catch_e
    .catchall {:try_start_5 .. :try_end_c} :catchall_1b

    .line 226
    :try_start_c
    monitor-exit p0

    return p1

    :catch_e
    move-exception p1

    const-string p2, "DBUtil"

    .line 228
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/chipsea/code/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    .line 229
    monitor-exit p0

    return p1

    :catchall_1b
    move-exception p1

    .line 231
    monitor-exit p0
    :try_end_1d
    .catchall {:try_start_c .. :try_end_1d} :catchall_1b

    throw p1
.end method

.method public deleteWithAccoutId(Ljava/lang/String;I)I
    .registers 6

    .line 242
    monitor-enter p0

    :try_start_1
    const-string v0, "account_id=?"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    .line 244
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v1, v2

    .line 243
    invoke-virtual {p0, p1, v0, v1}, Lcom/chipsea/code/db/DBUtil;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    monitor-exit p0

    return p1

    :catchall_13
    move-exception p1

    .line 245
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_13

    throw p1
.end method

.method public insert(Ljava/lang/String;Landroid/content/ContentValues;)J
    .registers 5

    .line 107
    monitor-enter p0

    .line 108
    :try_start_1
    invoke-virtual {p0}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    const/4 v1, 0x0

    .line 109
    invoke-virtual {v0, p1, v1, p2}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p1

    .line 110
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 111
    monitor-exit p0

    return-wide p1

    :catchall_f
    move-exception p1

    .line 112
    monitor-exit p0
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 3

    const-string v0, "create table if not exists cs_role (id integer not null, account_id integer not null, nickname varchar(20) not null, height integer not null,sex varchar(2) not null,birthday date not null,create_time varchar(32),modify_time varhcar(32),current_state tinyint,period_time varhcar(32),icon_image_path varhcar(32),icon_image_create_time varhcar(32),sync_time varhcar(32),weight_goal float null)"

    .line 38
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v0, "create table if not exists cs_role_data (id bigint not null, weight float null,weight_time date null,bmi float null,axunge float null,bone integer null,muscle float null,water float null,metabolism float null,body_age float null,viscera float null,account_id integer not null, role_id integer not null,sync_time date null,isdelete integer not null,scaleweight varchar(20) null,scaleproperty integer null,productid integer not null,height integer null,sex integer null,age integer null,r1 float null,score integer null,bw float null,primary key(role_id,weight_time) on conflict replace)"

    .line 39
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v0, "create table if not exists cs_role_data_day(id bigint not null, weight float null,weight_time date null,bmi float null,axunge float null,bone float null,muscle float null,water float null,metabolism float null,body_age float null,viscera float null,account_id integer not null, role_id integer not null,sync_time date null)"

    .line 40
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v0, "create table if not exists cs_role_data_week (id bigint not null, weight float null,weight_time date null,bmi float null,axunge float null,bone float null,muscle float null,water float null,metabolism float null,body_age float null,viscera float null,account_id integer not null, role_id integer not null,sync_time date null)"

    .line 41
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v0, "create table if not exists cs_role_data_month (id bigint not null, weight float null,weight_time date null,bmi float null,axunge float null,bone float null,muscle float null,water float null,metabolism float null,body_age float null,viscera float null,account_id integer not null, role_id integer not null,sync_time date null)"

    .line 42
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v0, "create table if not exists cs_weight_remind(id integer not null, account_id integer not null, remind_time varchar(20) null, is_open integer not null, mon_open integer, tue_open integer, wed_open integer, thu_open integer, fri_open integer, sat_open integer, sun_open integer, once_open integer)"

    .line 43
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v0, "create table if not exists cs_push_data (id integer not null, categories integer not null, uri varchar(32), cover varchar(32),title varhcar(32),ts bigint,localUrl varchar(32))"

    .line 44
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v0, "create table if not exists cs_sync_log (role_id integer not null, account_id integer not null, start bigint,end bigint,lastsync bigint,primary key(role_id) on conflict replace)"

    .line 45
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v0, "create table if not exists cs_tmp_weight_data(id integer primary key, weight float null,weight_time date not null,impedance float null,scaleweight varchar(20) null,scaleproperty integer null,account_id bigint not null, unique(weight_time) on conflict replace)"

    .line 46
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .registers 6

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onUpgrade from "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "DBUtil"

    invoke-static {v0, p3}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p3, 0x3

    if-gt p2, p3, :cond_2a

    const-string p3, "create table if not exists cs_push_data (id integer not null, categories integer not null, uri varchar(32), cover varchar(32),title varhcar(32),ts bigint,localUrl varchar(32))"

    .line 54
    invoke-virtual {p1, p3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    :cond_2a
    const/4 p3, 0x4

    if-gt p2, p3, :cond_37

    const-string p3, "ALTER TABLE cs_role_data ADD isdelete DEFAULT \'0\'"

    .line 57
    invoke-virtual {p1, p3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string p3, "create table if not exists cs_sync_log (role_id integer not null, account_id integer not null, start bigint,end bigint,lastsync bigint,primary key(role_id) on conflict replace)"

    .line 58
    invoke-virtual {p1, p3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    :cond_37
    const/4 p3, 0x6

    if-ge p2, p3, :cond_49

    const-string p3, "ALTER TABLE cs_role_data ADD scaleweight VARCHAR(20) DEFAULT \'\'"

    .line 62
    invoke-virtual {p1, p3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string p3, "ALTER TABLE cs_role_data ADD scaleproperty INT DEFAULT 1"

    .line 63
    invoke-virtual {p1, p3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string p3, "ALTER TABLE cs_role_data ADD productid INT DEFAULT 0"

    .line 64
    invoke-virtual {p1, p3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    :cond_49
    const/4 p3, 0x7

    if-ge p2, p3, :cond_6f

    const-string p2, "create table if not exists cs_tmp_weight_data(id integer primary key, weight float null,weight_time date not null,impedance float null,scaleweight varchar(20) null,scaleproperty integer null,account_id bigint not null, unique(weight_time) on conflict replace)"

    .line 67
    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string p2, "ALTER TABLE cs_role_data ADD COLUMN  height integer DEFAULT 0"

    .line 68
    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string p2, "ALTER TABLE cs_role_data ADD COLUMN  sex integer DEFAULT 0"

    .line 69
    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string p2, "ALTER TABLE cs_role_data ADD COLUMN  age integer DEFAULT 0"

    .line 70
    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string p2, "ALTER TABLE cs_role_data ADD COLUMN r1 float DEFAULT 0"

    .line 71
    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string p2, "ALTER TABLE cs_role_data ADD COLUMN  score integer DEFAULT 0"

    .line 72
    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string p2, "ALTER TABLE cs_role_data ADD COLUMN  bw float DEFAULT 0"

    .line 73
    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    :cond_6f
    return-void
.end method

.method public query(Ljava/lang/String;)Landroid/database/Cursor;
    .registers 3

    .line 186
    monitor-enter p0

    const/4 v0, 0x0

    .line 187
    :try_start_2
    invoke-virtual {p0, p1, v0}, Lcom/chipsea/code/db/DBUtil;->query(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    monitor-exit p0

    return-object p1

    :catchall_8
    move-exception p1

    .line 188
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_2 .. :try_end_a} :catchall_8

    throw p1
.end method

.method public query(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    .registers 4

    .line 198
    monitor-enter p0

    .line 199
    :try_start_1
    invoke-virtual {p0}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 200
    invoke-virtual {v0, p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    monitor-exit p0

    return-object p1

    :catchall_b
    move-exception p1

    .line 201
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_b

    throw p1
.end method

.method public update(Ljava/lang/String;JLandroid/content/ContentValues;)I
    .registers 11

    .line 138
    monitor-enter p0

    :try_start_1
    const-string v3, "id=?"

    const/4 v0, 0x1

    new-array v4, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    .line 140
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v4, v0

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p4

    .line 139
    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/code/db/DBUtil;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;Z)I

    move-result p1

    monitor-exit p0

    return p1

    :catchall_17
    move-exception p1

    .line 141
    monitor-exit p0
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_17

    throw p1
.end method

.method public update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;Z)I
    .registers 6

    .line 165
    monitor-enter p0

    .line 167
    :try_start_1
    invoke-virtual {p0}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p5

    .line 168
    invoke-virtual {p5, p1, p2, p3, p4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    .line 169
    invoke-virtual {p5}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_c} :catch_10
    .catchall {:try_start_1 .. :try_end_c} :catchall_e

    .line 170
    :try_start_c
    monitor-exit p0

    return p1

    :catchall_e
    move-exception p1

    goto :goto_1d

    :catch_10
    move-exception p1

    const-string p2, "DBUtil"

    .line 173
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/chipsea/code/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    .line 174
    monitor-exit p0

    return p1

    .line 176
    :goto_1d
    monitor-exit p0
    :try_end_1e
    .catchall {:try_start_c .. :try_end_1e} :catchall_e

    throw p1
.end method

.method public update(Ljava/lang/String;Ljava/lang/String;ILandroid/content/ContentValues;)I
    .registers 11

    .line 154
    monitor-enter p0

    :try_start_1
    const-string v3, "weight_time=? and role_id=?"

    const/4 v0, 0x2

    new-array v4, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    aput-object p2, v4, v0

    const/4 p2, 0x1

    .line 156
    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    aput-object p3, v4, p2

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p4

    .line 155
    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/code/db/DBUtil;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;Z)I

    move-result p1

    monitor-exit p0

    return p1

    :catchall_1a
    move-exception p1

    .line 157
    monitor-exit p0
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_1a

    throw p1
.end method
