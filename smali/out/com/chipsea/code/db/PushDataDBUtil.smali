.class public Lcom/chipsea/code/db/PushDataDBUtil;
.super Ljava/lang/Object;
.source "PushDataDBUtil.java"


# static fields
.field public static final CREATE_TABLE_PUSH:Ljava/lang/String; = "create table if not exists cs_push_data (id integer not null, categories integer not null, uri varchar(32), cover varchar(32),title varhcar(32),ts bigint,localUrl varchar(32))"

.field private static instance:Lcom/chipsea/code/db/PushDataDBUtil;


# instance fields
.field private mDBUtil:Lcom/chipsea/code/db/DBUtil;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    invoke-static {p1}, Lcom/chipsea/code/db/DBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/DBUtil;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/code/db/PushDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/PushDataDBUtil;
    .registers 2

    .line 41
    sget-object v0, Lcom/chipsea/code/db/PushDataDBUtil;->instance:Lcom/chipsea/code/db/PushDataDBUtil;

    if-nez v0, :cond_b

    .line 42
    new-instance v0, Lcom/chipsea/code/db/PushDataDBUtil;

    invoke-direct {v0, p0}, Lcom/chipsea/code/db/PushDataDBUtil;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/chipsea/code/db/PushDataDBUtil;->instance:Lcom/chipsea/code/db/PushDataDBUtil;

    .line 44
    :cond_b
    sget-object p0, Lcom/chipsea/code/db/PushDataDBUtil;->instance:Lcom/chipsea/code/db/PushDataDBUtil;

    return-object p0
.end method


# virtual methods
.method public clearPushInfo()I
    .registers 4

    .line 82
    iget-object v0, p0, Lcom/chipsea/code/db/PushDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    const-string v1, "cs_push_data"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Lcom/chipsea/code/db/DBUtil;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public createPushInfo(Lcom/chipsea/mode/PushInfo;)I
    .registers 5

    .line 54
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 55
    invoke-virtual {p1}, Lcom/chipsea/mode/PushInfo;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 56
    invoke-virtual {p1}, Lcom/chipsea/mode/PushInfo;->getCategories()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "categories"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 57
    invoke-virtual {p1}, Lcom/chipsea/mode/PushInfo;->getUri()Ljava/lang/String;

    move-result-object v1

    const-string v2, "uri"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    invoke-virtual {p1}, Lcom/chipsea/mode/PushInfo;->getCover()Ljava/lang/String;

    move-result-object v1

    const-string v2, "cover"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    invoke-virtual {p1}, Lcom/chipsea/mode/PushInfo;->getTitle()Ljava/lang/String;

    move-result-object v1

    const-string v2, "title"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    invoke-virtual {p1}, Lcom/chipsea/mode/PushInfo;->getTs()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "ts"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 61
    invoke-virtual {p1}, Lcom/chipsea/mode/PushInfo;->getLocalUrl()Ljava/lang/String;

    move-result-object p1

    const-string v1, "localUrl"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    iget-object p1, p0, Lcom/chipsea/code/db/PushDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    const-string v1, "cs_push_data"

    invoke-virtual {p1, v1, v0}, Lcom/chipsea/code/db/DBUtil;->insert(Ljava/lang/String;Landroid/content/ContentValues;)J

    const/4 p1, 0x0

    return p1
.end method

.method public findPushInfoAll()Ljava/util/ArrayList;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/PushInfo;",
            ">;"
        }
    .end annotation

    .line 110
    iget-object v0, p0, Lcom/chipsea/code/db/PushDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 111
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 112
    iget-object v2, p0, Lcom/chipsea/code/db/PushDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v3, "select * from cs_push_data order by ts desc"

    const/4 v4, 0x0

    .line 114
    invoke-virtual {v2, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 116
    :goto_15
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_5c

    .line 117
    new-instance v4, Lcom/chipsea/mode/PushInfo;

    invoke-direct {v4}, Lcom/chipsea/mode/PushInfo;-><init>()V

    const/4 v5, 0x0

    .line 118
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/chipsea/mode/PushInfo;->setId(I)V

    const/4 v5, 0x1

    .line 119
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/chipsea/mode/PushInfo;->setCategories(I)V

    const/4 v5, 0x2

    .line 120
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/chipsea/mode/PushInfo;->setUri(Ljava/lang/String;)V

    const/4 v5, 0x3

    .line 121
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/chipsea/mode/PushInfo;->setCover(Ljava/lang/String;)V

    const/4 v5, 0x4

    .line 122
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/chipsea/mode/PushInfo;->setTitle(Ljava/lang/String;)V

    const/4 v5, 0x5

    .line 123
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lcom/chipsea/mode/PushInfo;->setTs(J)V

    const/4 v5, 0x6

    .line 124
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/chipsea/mode/PushInfo;->setLocalUrl(Ljava/lang/String;)V

    .line 125
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_15

    .line 127
    :cond_5c
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 128
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 129
    monitor-exit v0

    return-object v1

    :catchall_64
    move-exception v1

    .line 130
    monitor-exit v0
    :try_end_66
    .catchall {:try_start_3 .. :try_end_66} :catchall_64

    throw v1
.end method

.method public findPushInfoBetweenTime(JJ)Ljava/util/ArrayList;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ)",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/PushInfo;",
            ">;"
        }
    .end annotation

    .line 210
    iget-object v0, p0, Lcom/chipsea/code/db/PushDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 211
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 212
    iget-object v2, p0, Lcom/chipsea/code/db/PushDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 214
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "select * from cs_push_data where ts<="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " and ts>"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {v2, p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 216
    :goto_30
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-eqz p2, :cond_77

    .line 217
    new-instance p2, Lcom/chipsea/mode/PushInfo;

    invoke-direct {p2}, Lcom/chipsea/mode/PushInfo;-><init>()V

    const/4 p3, 0x0

    .line 218
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getInt(I)I

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/PushInfo;->setId(I)V

    const/4 p3, 0x1

    .line 219
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getInt(I)I

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/PushInfo;->setCategories(I)V

    const/4 p3, 0x2

    .line 220
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/PushInfo;->setUri(Ljava/lang/String;)V

    const/4 p3, 0x3

    .line 221
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/PushInfo;->setCover(Ljava/lang/String;)V

    const/4 p3, 0x4

    .line 222
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/PushInfo;->setTitle(Ljava/lang/String;)V

    const/4 p3, 0x5

    .line 223
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide p3

    invoke-virtual {p2, p3, p4}, Lcom/chipsea/mode/PushInfo;->setTs(J)V

    const/4 p3, 0x6

    .line 224
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/chipsea/mode/PushInfo;->setLocalUrl(Ljava/lang/String;)V

    .line 225
    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_30

    .line 227
    :cond_77
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 228
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 229
    monitor-exit v0

    return-object v1

    :catchall_7f
    move-exception p1

    .line 230
    monitor-exit v0
    :try_end_81
    .catchall {:try_start_3 .. :try_end_81} :catchall_7f

    throw p1
.end method

.method public findPushInfoByCategorie(Ljava/util/ArrayList;II)Ljava/util/ArrayList;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;II)",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/PushInfo;",
            ">;"
        }
    .end annotation

    .line 170
    iget-object v0, p0, Lcom/chipsea/code/db/PushDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 171
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 172
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "("

    .line 173
    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 174
    :goto_14
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x1

    if-ge v4, v5, :cond_33

    .line 175
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 176
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v5

    sub-int/2addr v5, v6

    if-eq v4, v5, :cond_30

    const-string v5, ","

    .line 177
    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_30
    add-int/lit8 v4, v4, 0x1

    goto :goto_14

    :cond_33
    const-string p1, ")"

    .line 180
    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 181
    iget-object p1, p0, Lcom/chipsea/code/db/PushDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {p1}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    .line 183
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "select * from cs_push_data where categories in "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 184
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " order by ts desc limit "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, ","

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    .line 183
    invoke-virtual {p1, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p2

    .line 186
    :goto_6e
    invoke-interface {p2}, Landroid/database/Cursor;->moveToNext()Z

    move-result p3

    if-eqz p3, :cond_b3

    .line 187
    new-instance p3, Lcom/chipsea/mode/PushInfo;

    invoke-direct {p3}, Lcom/chipsea/mode/PushInfo;-><init>()V

    .line 188
    invoke-interface {p2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {p3, v2}, Lcom/chipsea/mode/PushInfo;->setId(I)V

    .line 189
    invoke-interface {p2, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {p3, v2}, Lcom/chipsea/mode/PushInfo;->setCategories(I)V

    const/4 v2, 0x2

    .line 190
    invoke-interface {p2, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Lcom/chipsea/mode/PushInfo;->setUri(Ljava/lang/String;)V

    const/4 v2, 0x3

    .line 191
    invoke-interface {p2, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Lcom/chipsea/mode/PushInfo;->setCover(Ljava/lang/String;)V

    const/4 v2, 0x4

    .line 192
    invoke-interface {p2, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Lcom/chipsea/mode/PushInfo;->setTitle(Ljava/lang/String;)V

    const/4 v2, 0x5

    .line 193
    invoke-interface {p2, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    invoke-virtual {p3, v4, v5}, Lcom/chipsea/mode/PushInfo;->setTs(J)V

    const/4 v2, 0x6

    .line 194
    invoke-interface {p2, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Lcom/chipsea/mode/PushInfo;->setLocalUrl(Ljava/lang/String;)V

    .line 195
    invoke-virtual {v1, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6e

    .line 197
    :cond_b3
    invoke-interface {p2}, Landroid/database/Cursor;->close()V

    .line 198
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 199
    monitor-exit v0

    return-object v1

    :catchall_bb
    move-exception p1

    .line 200
    monitor-exit v0
    :try_end_bd
    .catchall {:try_start_3 .. :try_end_bd} :catchall_bb

    throw p1
.end method

.method public findPushInfoByTime(J)Lcom/chipsea/mode/PushInfo;
    .registers 11

    .line 240
    iget-object v0, p0, Lcom/chipsea/code/db/PushDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    const/4 v1, 0x0

    .line 243
    :try_start_4
    iget-object v2, p0, Lcom/chipsea/code/db/PushDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v3, "select * from cs_push_data where ts=?"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/String;

    .line 245
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v5, p2

    invoke-virtual {v2, v3, v5}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 246
    :goto_29
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_72

    .line 247
    new-instance v1, Lcom/chipsea/mode/PushInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/PushInfo;-><init>()V

    .line 248
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/PushInfo;->setId(I)V

    .line 249
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/PushInfo;->setId(I)V

    .line 250
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/PushInfo;->setCategories(I)V

    const/4 v3, 0x2

    .line 251
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/PushInfo;->setUri(Ljava/lang/String;)V

    const/4 v3, 0x3

    .line 252
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/PushInfo;->setCover(Ljava/lang/String;)V

    const/4 v3, 0x4

    .line 253
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/PushInfo;->setTitle(Ljava/lang/String;)V

    const/4 v3, 0x5

    .line 254
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    invoke-virtual {v1, v5, v6}, Lcom/chipsea/mode/PushInfo;->setTs(J)V

    const/4 v3, 0x6

    .line 255
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/PushInfo;->setLocalUrl(Ljava/lang/String;)V

    goto :goto_29

    .line 257
    :cond_72
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 258
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 259
    monitor-exit v0

    return-object v1

    :catchall_7a
    move-exception p1

    .line 260
    monitor-exit v0
    :try_end_7c
    .catchall {:try_start_4 .. :try_end_7c} :catchall_7a

    throw p1
.end method

.method public findPushInfoWithCount(II)Ljava/util/ArrayList;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/PushInfo;",
            ">;"
        }
    .end annotation

    .line 139
    iget-object v0, p0, Lcom/chipsea/code/db/PushDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 140
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 141
    iget-object v2, p0, Lcom/chipsea/code/db/PushDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 143
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "select * from cs_push_data order by ts desc limit "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, ","

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {v2, p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 146
    :goto_30
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-eqz p2, :cond_77

    .line 147
    new-instance p2, Lcom/chipsea/mode/PushInfo;

    invoke-direct {p2}, Lcom/chipsea/mode/PushInfo;-><init>()V

    const/4 v3, 0x0

    .line 148
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {p2, v3}, Lcom/chipsea/mode/PushInfo;->setId(I)V

    const/4 v3, 0x1

    .line 149
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {p2, v3}, Lcom/chipsea/mode/PushInfo;->setCategories(I)V

    const/4 v3, 0x2

    .line 150
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Lcom/chipsea/mode/PushInfo;->setUri(Ljava/lang/String;)V

    const/4 v3, 0x3

    .line 151
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Lcom/chipsea/mode/PushInfo;->setCover(Ljava/lang/String;)V

    const/4 v3, 0x4

    .line 152
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Lcom/chipsea/mode/PushInfo;->setTitle(Ljava/lang/String;)V

    const/4 v3, 0x5

    .line 153
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {p2, v3, v4}, Lcom/chipsea/mode/PushInfo;->setTs(J)V

    const/4 v3, 0x6

    .line 154
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Lcom/chipsea/mode/PushInfo;->setLocalUrl(Ljava/lang/String;)V

    .line 155
    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_30

    .line 157
    :cond_77
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 158
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 159
    monitor-exit v0

    return-object v1

    :catchall_7f
    move-exception p1

    .line 160
    monitor-exit v0
    :try_end_81
    .catchall {:try_start_3 .. :try_end_81} :catchall_7f

    throw p1
.end method

.method public modifyPushInfo(Lcom/chipsea/mode/PushInfo;)I
    .registers 9

    .line 92
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 93
    invoke-virtual {p1}, Lcom/chipsea/mode/PushInfo;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {v2, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 94
    invoke-virtual {p1}, Lcom/chipsea/mode/PushInfo;->getCategories()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "categories"

    invoke-virtual {v2, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 95
    invoke-virtual {p1}, Lcom/chipsea/mode/PushInfo;->getUri()Ljava/lang/String;

    move-result-object v0

    const-string v1, "uri"

    invoke-virtual {v2, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    invoke-virtual {p1}, Lcom/chipsea/mode/PushInfo;->getCover()Ljava/lang/String;

    move-result-object v0

    const-string v1, "cover"

    invoke-virtual {v2, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/PushInfo;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "title"

    invoke-virtual {v2, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    invoke-virtual {p1}, Lcom/chipsea/mode/PushInfo;->getTs()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "ts"

    invoke-virtual {v2, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 99
    invoke-virtual {p1}, Lcom/chipsea/mode/PushInfo;->getLocalUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "localUrl"

    invoke-virtual {v2, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    iget-object v0, p0, Lcom/chipsea/code/db/PushDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    const/4 v1, 0x1

    new-array v4, v1, [Ljava/lang/String;

    .line 101
    invoke-virtual {p1}, Lcom/chipsea/mode/PushInfo;->getTs()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v4, v1

    const-string v1, "cs_push_data"

    const-string v3, "ts=?"

    const/4 v5, 0x1

    .line 100
    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/code/db/DBUtil;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;Z)I

    move-result p1

    return p1
.end method

.method public removePushInfo(Lcom/chipsea/mode/PushInfo;)I
    .registers 4

    .line 73
    iget-object v0, p0, Lcom/chipsea/code/db/PushDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {p1}, Lcom/chipsea/mode/PushInfo;->getId()I

    move-result p1

    const-string v1, "cs_push_data"

    invoke-virtual {v0, v1, p1}, Lcom/chipsea/code/db/DBUtil;->delete(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method
