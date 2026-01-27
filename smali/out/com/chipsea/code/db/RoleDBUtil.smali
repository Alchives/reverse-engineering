.class public Lcom/chipsea/code/db/RoleDBUtil;
.super Ljava/lang/Object;
.source "RoleDBUtil.java"


# static fields
.field public static final CREATE_TABLE_ROLE:Ljava/lang/String; = "create table if not exists cs_role (id integer not null, account_id integer not null, nickname varchar(20) not null, height integer not null,sex varchar(2) not null,birthday date not null,create_time varchar(32),modify_time varhcar(32),current_state tinyint,period_time varhcar(32),icon_image_path varhcar(32),icon_image_create_time varhcar(32),sync_time varhcar(32),weight_goal float null)"

.field private static instance:Lcom/chipsea/code/db/RoleDBUtil;


# instance fields
.field private mDBUtil:Lcom/chipsea/code/db/DBUtil;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    invoke-static {p1}, Lcom/chipsea/code/db/DBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/DBUtil;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/code/db/RoleDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDBUtil;
    .registers 2

    .line 50
    sget-object v0, Lcom/chipsea/code/db/RoleDBUtil;->instance:Lcom/chipsea/code/db/RoleDBUtil;

    if-nez v0, :cond_b

    .line 51
    new-instance v0, Lcom/chipsea/code/db/RoleDBUtil;

    invoke-direct {v0, p0}, Lcom/chipsea/code/db/RoleDBUtil;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/chipsea/code/db/RoleDBUtil;->instance:Lcom/chipsea/code/db/RoleDBUtil;

    .line 53
    :cond_b
    sget-object p0, Lcom/chipsea/code/db/RoleDBUtil;->instance:Lcom/chipsea/code/db/RoleDBUtil;

    return-object p0
.end method


# virtual methods
.method public clearRole()I
    .registers 4

    .line 98
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    const-string v1, "cs_role"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Lcom/chipsea/code/db/DBUtil;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public createRole(Lcom/chipsea/mode/RoleInfo;)I
    .registers 5

    .line 63
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 64
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 65
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getAccount_id()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "account_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 66
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v1

    const-string v2, "nickname"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "height"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 68
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v1

    const-string v2, "sex"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v1

    const-string v2, "birthday"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getCreate_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "create_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getModify_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "modify_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getCurrent_state()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "current_state"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 73
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getPeriod_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "period_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getIcon_image_path()Ljava/lang/String;

    move-result-object v1

    const-string v2, "icon_image_path"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getIcon_image_create_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "icon_image_create_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getSync_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "sync_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getWeight_goal()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    const-string v1, "weight_goal"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 78
    iget-object p1, p0, Lcom/chipsea/code/db/RoleDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    const-string v1, "cs_role"

    invoke-virtual {p1, v1, v0}, Lcom/chipsea/code/db/DBUtil;->insert(Ljava/lang/String;Landroid/content/ContentValues;)J

    const/4 p1, 0x0

    return p1
.end method

.method public findRoleALL(I)Ljava/util/ArrayList;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;"
        }
    .end annotation

    .line 243
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 244
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 245
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v3, "select * from cs_role where account_id=? order by create_time asc"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/String;

    .line 247
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 v6, 0x0

    aput-object p1, v5, v6

    invoke-virtual {v2, v3, v5}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 248
    :goto_1e
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_a2

    .line 249
    new-instance v3, Lcom/chipsea/mode/RoleInfo;

    invoke-direct {v3}, Lcom/chipsea/mode/RoleInfo;-><init>()V

    .line 250
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/chipsea/mode/RoleInfo;->setId(I)V

    .line 251
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/chipsea/mode/RoleInfo;->setAccount_id(I)V

    const/4 v5, 0x2

    .line 252
    invoke-interface {p1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/chipsea/mode/RoleInfo;->setNickname(Ljava/lang/String;)V

    const/4 v5, 0x3

    .line 253
    invoke-interface {p1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/chipsea/mode/RoleInfo;->setHeight(I)V

    const/4 v5, 0x4

    .line 254
    invoke-interface {p1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/chipsea/mode/RoleInfo;->setSex(Ljava/lang/String;)V

    const/4 v5, 0x5

    .line 255
    invoke-interface {p1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/chipsea/mode/RoleInfo;->setBirthday(Ljava/lang/String;)V

    const/4 v5, 0x6

    .line 256
    invoke-interface {p1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/chipsea/mode/RoleInfo;->setCreate_time(Ljava/lang/String;)V

    const/4 v5, 0x7

    .line 257
    invoke-interface {p1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/chipsea/mode/RoleInfo;->setModify_time(Ljava/lang/String;)V

    const/16 v5, 0x8

    .line 258
    invoke-interface {p1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/chipsea/mode/RoleInfo;->setCurrent_state(I)V

    const/16 v5, 0x9

    .line 259
    invoke-interface {p1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/chipsea/mode/RoleInfo;->setPeriod_time(Ljava/lang/String;)V

    const/16 v5, 0xa

    .line 260
    invoke-interface {p1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/chipsea/mode/RoleInfo;->setIcon_image_path(Ljava/lang/String;)V

    const/16 v5, 0xb

    .line 261
    invoke-interface {p1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/chipsea/mode/RoleInfo;->setIcon_image_create_time(Ljava/lang/String;)V

    const/16 v5, 0xc

    .line 262
    invoke-interface {p1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/chipsea/mode/RoleInfo;->setSync_time(Ljava/lang/String;)V

    const/16 v5, 0xd

    .line 263
    invoke-interface {p1, v5}, Landroid/database/Cursor;->getFloat(I)F

    move-result v5

    invoke-virtual {v3, v5}, Lcom/chipsea/mode/RoleInfo;->setWeight_goal(F)V

    .line 264
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1e

    .line 266
    :cond_a2
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 267
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 268
    monitor-exit v0

    return-object v1

    :catchall_aa
    move-exception p1

    .line 269
    monitor-exit v0
    :try_end_ac
    .catchall {:try_start_3 .. :try_end_ac} :catchall_aa

    throw p1
.end method

.method public findRoleAllByAccountId(I)Ljava/util/ArrayList;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;"
        }
    .end annotation

    .line 176
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 177
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 178
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 180
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "select * from cs_role where account_id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    invoke-virtual {v2, p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 182
    :goto_26
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_ac

    .line 183
    new-instance v3, Lcom/chipsea/mode/RoleInfo;

    invoke-direct {v3}, Lcom/chipsea/mode/RoleInfo;-><init>()V

    const/4 v4, 0x0

    .line 184
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleInfo;->setId(I)V

    const/4 v4, 0x1

    .line 185
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleInfo;->setAccount_id(I)V

    const/4 v4, 0x2

    .line 186
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleInfo;->setNickname(Ljava/lang/String;)V

    const/4 v4, 0x3

    .line 187
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleInfo;->setHeight(I)V

    const/4 v4, 0x4

    .line 188
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleInfo;->setSex(Ljava/lang/String;)V

    const/4 v4, 0x5

    .line 189
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleInfo;->setBirthday(Ljava/lang/String;)V

    const/4 v4, 0x6

    .line 190
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleInfo;->setCreate_time(Ljava/lang/String;)V

    const/4 v4, 0x7

    .line 191
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleInfo;->setModify_time(Ljava/lang/String;)V

    const/16 v4, 0x8

    .line 192
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleInfo;->setCurrent_state(I)V

    const/16 v4, 0x9

    .line 193
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleInfo;->setPeriod_time(Ljava/lang/String;)V

    const/16 v4, 0xa

    .line 194
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleInfo;->setIcon_image_path(Ljava/lang/String;)V

    const/16 v4, 0xb

    .line 195
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleInfo;->setIcon_image_create_time(Ljava/lang/String;)V

    const/16 v4, 0xc

    .line 196
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleInfo;->setSync_time(Ljava/lang/String;)V

    const/16 v4, 0xd

    .line 197
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/RoleInfo;->setWeight_goal(F)V

    .line 198
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_26

    .line 200
    :cond_ac
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 201
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 202
    monitor-exit v0

    return-object v1

    :catchall_b4
    move-exception p1

    .line 203
    monitor-exit v0
    :try_end_b6
    .catchall {:try_start_3 .. :try_end_b6} :catchall_b4

    throw p1
.end method

.method public findRoleById(I)Lcom/chipsea/mode/RoleInfo;
    .registers 10

    .line 280
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    const/4 v1, 0x0

    .line 283
    :try_start_4
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v3, "select * from cs_role where id=?"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/String;

    .line 285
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

    .line 287
    :goto_29
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_a9

    .line 288
    new-instance v1, Lcom/chipsea/mode/RoleInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/RoleInfo;-><init>()V

    .line 289
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleInfo;->setId(I)V

    .line 290
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleInfo;->setAccount_id(I)V

    const/4 v3, 0x2

    .line 291
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleInfo;->setNickname(Ljava/lang/String;)V

    const/4 v3, 0x3

    .line 292
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleInfo;->setHeight(I)V

    const/4 v3, 0x4

    .line 293
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleInfo;->setSex(Ljava/lang/String;)V

    const/4 v3, 0x5

    .line 294
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleInfo;->setBirthday(Ljava/lang/String;)V

    const/4 v3, 0x6

    .line 295
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleInfo;->setCreate_time(Ljava/lang/String;)V

    const/4 v3, 0x7

    .line 296
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleInfo;->setModify_time(Ljava/lang/String;)V

    const/16 v3, 0x8

    .line 297
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleInfo;->setCurrent_state(I)V

    const/16 v3, 0x9

    .line 298
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleInfo;->setPeriod_time(Ljava/lang/String;)V

    const/16 v3, 0xa

    .line 299
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleInfo;->setIcon_image_path(Ljava/lang/String;)V

    const/16 v3, 0xb

    .line 300
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleInfo;->setIcon_image_create_time(Ljava/lang/String;)V

    const/16 v3, 0xc

    .line 301
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleInfo;->setSync_time(Ljava/lang/String;)V

    const/16 v3, 0xd

    .line 302
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/RoleInfo;->setWeight_goal(F)V

    goto :goto_29

    .line 304
    :cond_a9
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 305
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 306
    monitor-exit v0

    return-object v1

    :catchall_b1
    move-exception p1

    .line 307
    monitor-exit v0
    :try_end_b3
    .catchall {:try_start_4 .. :try_end_b3} :catchall_b1

    throw p1
.end method

.method public findRoleById(JJ)Lcom/chipsea/mode/RoleInfo;
    .registers 11

    .line 319
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    const/4 v1, 0x0

    .line 323
    :try_start_4
    iget-object v2, p0, Lcom/chipsea/code/db/RoleDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v3, "select * from cs_role where account_id=? and id=?"

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/String;

    .line 325
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v5, p2

    invoke-static {p3, p4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x1

    aput-object p1, v5, p3

    invoke-virtual {v2, v3, v5}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 326
    :goto_21
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p4

    if-eqz p4, :cond_a0

    .line 327
    new-instance v1, Lcom/chipsea/mode/RoleInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/RoleInfo;-><init>()V

    .line 328
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getInt(I)I

    move-result p4

    invoke-virtual {v1, p4}, Lcom/chipsea/mode/RoleInfo;->setId(I)V

    .line 329
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getInt(I)I

    move-result p4

    invoke-virtual {v1, p4}, Lcom/chipsea/mode/RoleInfo;->setAccount_id(I)V

    .line 330
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v1, p4}, Lcom/chipsea/mode/RoleInfo;->setNickname(Ljava/lang/String;)V

    const/4 p4, 0x3

    .line 331
    invoke-interface {p1, p4}, Landroid/database/Cursor;->getInt(I)I

    move-result p4

    invoke-virtual {v1, p4}, Lcom/chipsea/mode/RoleInfo;->setHeight(I)V

    const/4 p4, 0x4

    .line 332
    invoke-interface {p1, p4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v1, p4}, Lcom/chipsea/mode/RoleInfo;->setSex(Ljava/lang/String;)V

    const/4 p4, 0x5

    .line 333
    invoke-interface {p1, p4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v1, p4}, Lcom/chipsea/mode/RoleInfo;->setBirthday(Ljava/lang/String;)V

    const/4 p4, 0x6

    .line 334
    invoke-interface {p1, p4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v1, p4}, Lcom/chipsea/mode/RoleInfo;->setCreate_time(Ljava/lang/String;)V

    const/4 p4, 0x7

    .line 335
    invoke-interface {p1, p4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v1, p4}, Lcom/chipsea/mode/RoleInfo;->setModify_time(Ljava/lang/String;)V

    const/16 p4, 0x8

    .line 336
    invoke-interface {p1, p4}, Landroid/database/Cursor;->getInt(I)I

    move-result p4

    invoke-virtual {v1, p4}, Lcom/chipsea/mode/RoleInfo;->setCurrent_state(I)V

    const/16 p4, 0x9

    .line 337
    invoke-interface {p1, p4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v1, p4}, Lcom/chipsea/mode/RoleInfo;->setPeriod_time(Ljava/lang/String;)V

    const/16 p4, 0xa

    .line 338
    invoke-interface {p1, p4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v1, p4}, Lcom/chipsea/mode/RoleInfo;->setIcon_image_path(Ljava/lang/String;)V

    const/16 p4, 0xb

    .line 339
    invoke-interface {p1, p4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v1, p4}, Lcom/chipsea/mode/RoleInfo;->setIcon_image_create_time(Ljava/lang/String;)V

    const/16 p4, 0xc

    .line 340
    invoke-interface {p1, p4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v1, p4}, Lcom/chipsea/mode/RoleInfo;->setSync_time(Ljava/lang/String;)V

    const/16 p4, 0xd

    .line 341
    invoke-interface {p1, p4}, Landroid/database/Cursor;->getFloat(I)F

    move-result p4

    invoke-virtual {v1, p4}, Lcom/chipsea/mode/RoleInfo;->setWeight_goal(F)V

    goto :goto_21

    .line 343
    :cond_a0
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 344
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 345
    monitor-exit v0

    return-object v1

    :catchall_a8
    move-exception p1

    .line 346
    monitor-exit v0
    :try_end_aa
    .catchall {:try_start_4 .. :try_end_aa} :catchall_a8

    throw p1
.end method

.method public findRoleByIdList(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;"
        }
    .end annotation

    const-string v0, ""

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 133
    :goto_4
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_43

    .line 134
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 135
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v3

    sub-int/2addr v3, v4

    if-eq v2, v3, :cond_40

    .line 136
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ","

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_40
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 140
    :cond_43
    iget-object p1, p0, Lcom/chipsea/code/db/RoleDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter p1

    .line 141
    :try_start_46
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 142
    iget-object v3, p0, Lcom/chipsea/code/db/RoleDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v3}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v3

    .line 144
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "select * from cs_role where id in ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ")"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x0

    invoke-virtual {v3, v0, v5}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 146
    :goto_6f
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-eqz v5, :cond_f3

    .line 147
    new-instance v5, Lcom/chipsea/mode/RoleInfo;

    invoke-direct {v5}, Lcom/chipsea/mode/RoleInfo;-><init>()V

    .line 148
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/chipsea/mode/RoleInfo;->setId(I)V

    .line 149
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/chipsea/mode/RoleInfo;->setAccount_id(I)V

    const/4 v6, 0x2

    .line 150
    invoke-interface {v0, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/chipsea/mode/RoleInfo;->setNickname(Ljava/lang/String;)V

    const/4 v6, 0x3

    .line 151
    invoke-interface {v0, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/chipsea/mode/RoleInfo;->setHeight(I)V

    const/4 v6, 0x4

    .line 152
    invoke-interface {v0, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/chipsea/mode/RoleInfo;->setSex(Ljava/lang/String;)V

    const/4 v6, 0x5

    .line 153
    invoke-interface {v0, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/chipsea/mode/RoleInfo;->setBirthday(Ljava/lang/String;)V

    const/4 v6, 0x6

    .line 154
    invoke-interface {v0, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/chipsea/mode/RoleInfo;->setCreate_time(Ljava/lang/String;)V

    const/4 v6, 0x7

    .line 155
    invoke-interface {v0, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/chipsea/mode/RoleInfo;->setModify_time(Ljava/lang/String;)V

    const/16 v6, 0x8

    .line 156
    invoke-interface {v0, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/chipsea/mode/RoleInfo;->setCurrent_state(I)V

    const/16 v6, 0x9

    .line 157
    invoke-interface {v0, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/chipsea/mode/RoleInfo;->setPeriod_time(Ljava/lang/String;)V

    const/16 v6, 0xa

    .line 158
    invoke-interface {v0, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/chipsea/mode/RoleInfo;->setIcon_image_path(Ljava/lang/String;)V

    const/16 v6, 0xb

    .line 159
    invoke-interface {v0, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/chipsea/mode/RoleInfo;->setIcon_image_create_time(Ljava/lang/String;)V

    const/16 v6, 0xc

    .line 160
    invoke-interface {v0, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/chipsea/mode/RoleInfo;->setSync_time(Ljava/lang/String;)V

    const/16 v6, 0xd

    .line 161
    invoke-interface {v0, v6}, Landroid/database/Cursor;->getFloat(I)F

    move-result v6

    invoke-virtual {v5, v6}, Lcom/chipsea/mode/RoleInfo;->setWeight_goal(F)V

    .line 162
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_6f

    .line 164
    :cond_f3
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 165
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 166
    monitor-exit p1

    return-object v2

    :catchall_fb
    move-exception v0

    .line 167
    monitor-exit p1
    :try_end_fd
    .catchall {:try_start_46 .. :try_end_fd} :catchall_fb

    throw v0
.end method

.method public getRoleCount(J)I
    .registers 7

    .line 351
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 353
    :try_start_3
    iget-object v1, p0, Lcom/chipsea/code/db/RoleDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v1}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 355
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "select count(*) from cs_role where account_id="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {v1, p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 357
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    const/4 p2, 0x0

    .line 358
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getInt(I)I

    move-result p2

    .line 359
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 360
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 361
    monitor-exit v0

    return p2

    :catchall_31
    move-exception p1

    .line 362
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_31

    throw p1
.end method

.method public matchRole(Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)Ljava/util/ArrayList;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chipsea/mode/RoleDataInfo;",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;"
        }
    .end annotation

    .line 215
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 217
    invoke-static {p2}, Lcom/chipsea/code/db/RoleDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDBUtil;

    move-result-object v1

    invoke-static {p2}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/code/engine/DataEngine;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/code/db/RoleDBUtil;->findRoleALL(I)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x0

    .line 219
    :goto_1a
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_4d

    .line 221
    invoke-static {p2}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v3

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v3, v4}, Lcom/chipsea/code/db/RoleDataDBUtil;->findLastRoleDataByRoleId(Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v3

    if-eqz v3, :cond_4a

    .line 223
    invoke-virtual {v3}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v3

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v4

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x40400000    # 3.0f

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_4a

    .line 229
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4a
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    :cond_4d
    return-object v0
.end method

.method public modifyRole(Lcom/chipsea/mode/RoleInfo;)I
    .registers 6

    .line 108
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 109
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 110
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getAccount_id()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "account_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 111
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v1

    const-string v2, "nickname"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "height"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 113
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "sex"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v1

    const-string v2, "birthday"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getCreate_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "create_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getModify_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "modify_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getCurrent_state()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "current_state"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 118
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getPeriod_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "period_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getIcon_image_path()Ljava/lang/String;

    move-result-object v1

    const-string v2, "icon_image_path"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getIcon_image_create_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "icon_image_create_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getSync_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "sync_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getWeight_goal()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "weight_goal"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 123
    iget-object v1, p0, Lcom/chipsea/code/db/RoleDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result p1

    int-to-long v2, p1

    const-string p1, "cs_role"

    invoke-virtual {v1, p1, v2, v3, v0}, Lcom/chipsea/code/db/DBUtil;->update(Ljava/lang/String;JLandroid/content/ContentValues;)I

    move-result p1

    return p1
.end method

.method public removeRole(Lcom/chipsea/mode/RoleInfo;)I
    .registers 4

    .line 89
    iget-object v0, p0, Lcom/chipsea/code/db/RoleDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result p1

    const-string v1, "cs_role"

    invoke-virtual {v0, v1, p1}, Lcom/chipsea/code/db/DBUtil;->delete(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method
