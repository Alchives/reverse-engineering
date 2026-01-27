.class public Lcom/chipsea/code/db/SyncDataDBUtil;
.super Ljava/lang/Object;
.source "SyncDataDBUtil.java"


# static fields
.field public static final CREATE_TABLE_SYNC:Ljava/lang/String; = "create table if not exists cs_sync_log (role_id integer not null, account_id integer not null, start bigint,end bigint,lastsync bigint,primary key(role_id) on conflict replace)"

.field private static instance:Lcom/chipsea/code/db/SyncDataDBUtil;


# instance fields
.field private mDBUtil:Lcom/chipsea/code/db/DBUtil;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    invoke-static {p1}, Lcom/chipsea/code/db/DBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/DBUtil;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/code/db/SyncDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/SyncDataDBUtil;
    .registers 2

    .line 38
    sget-object v0, Lcom/chipsea/code/db/SyncDataDBUtil;->instance:Lcom/chipsea/code/db/SyncDataDBUtil;

    if-nez v0, :cond_b

    .line 39
    new-instance v0, Lcom/chipsea/code/db/SyncDataDBUtil;

    invoke-direct {v0, p0}, Lcom/chipsea/code/db/SyncDataDBUtil;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/chipsea/code/db/SyncDataDBUtil;->instance:Lcom/chipsea/code/db/SyncDataDBUtil;

    .line 41
    :cond_b
    sget-object p0, Lcom/chipsea/code/db/SyncDataDBUtil;->instance:Lcom/chipsea/code/db/SyncDataDBUtil;

    return-object p0
.end method


# virtual methods
.method public clearSyncDataInfo()I
    .registers 4

    .line 77
    iget-object v0, p0, Lcom/chipsea/code/db/SyncDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    const-string v1, "cs_sync_log"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Lcom/chipsea/code/db/DBUtil;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public createSyncDataInfo(Lcom/chipsea/mode/SyncDataInfo;)I
    .registers 5

    .line 51
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 52
    invoke-virtual {p1}, Lcom/chipsea/mode/SyncDataInfo;->getAccount_id()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "account_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 53
    invoke-virtual {p1}, Lcom/chipsea/mode/SyncDataInfo;->getRole_id()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "role_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 54
    invoke-virtual {p1}, Lcom/chipsea/mode/SyncDataInfo;->getStart()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "start"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 55
    invoke-virtual {p1}, Lcom/chipsea/mode/SyncDataInfo;->getEnd()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "end"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 56
    invoke-virtual {p1}, Lcom/chipsea/mode/SyncDataInfo;->getLastsync()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string v1, "lastsync"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 57
    iget-object p1, p0, Lcom/chipsea/code/db/SyncDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    const-string v1, "cs_sync_log"

    invoke-virtual {p1, v1, v0}, Lcom/chipsea/code/db/DBUtil;->insert(Ljava/lang/String;Landroid/content/ContentValues;)J

    const/4 p1, 0x0

    return p1
.end method

.method public findSyncDataInfoById(IJ)Lcom/chipsea/mode/SyncDataInfo;
    .registers 13

    .line 87
    iget-object v0, p0, Lcom/chipsea/code/db/SyncDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    const/4 v1, 0x0

    .line 90
    :try_start_4
    iget-object v2, p0, Lcom/chipsea/code/db/SyncDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v3, "select * from cs_sync_log where account_id=? and role_id=?"

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/String;

    .line 92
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

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, ""

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v5, p2

    invoke-virtual {v2, v3, v5}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 93
    :goto_3f
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p3

    if-eqz p3, :cond_71

    .line 94
    new-instance v1, Lcom/chipsea/mode/SyncDataInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/SyncDataInfo;-><init>()V

    .line 95
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result p3

    int-to-long v7, p3

    invoke-virtual {v1, v7, v8}, Lcom/chipsea/mode/SyncDataInfo;->setRole_id(J)V

    .line 96
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getInt(I)I

    move-result p3

    invoke-virtual {v1, p3}, Lcom/chipsea/mode/SyncDataInfo;->setAccount_id(I)V

    .line 97
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    invoke-virtual {v1, v7, v8}, Lcom/chipsea/mode/SyncDataInfo;->setStart(J)V

    const/4 p3, 0x3

    .line 98
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    invoke-virtual {v1, v7, v8}, Lcom/chipsea/mode/SyncDataInfo;->setEnd(J)V

    const/4 p3, 0x4

    .line 99
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    invoke-virtual {v1, v7, v8}, Lcom/chipsea/mode/SyncDataInfo;->setLastsync(J)V

    goto :goto_3f

    .line 101
    :cond_71
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 102
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 103
    monitor-exit v0

    return-object v1

    :catchall_79
    move-exception p1

    .line 104
    monitor-exit v0
    :try_end_7b
    .catchall {:try_start_4 .. :try_end_7b} :catchall_79

    throw p1
.end method

.method public findSyncLastSyncMinByAccountId(I)J
    .registers 11

    .line 140
    iget-object v0, p0, Lcom/chipsea/code/db/SyncDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    const/4 v1, 0x0

    .line 143
    :try_start_4
    iget-object v2, p0, Lcom/chipsea/code/db/SyncDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v3, "select * from cs_sync_log where account_id=? order by lastsync asc limit 1"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/String;

    .line 145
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

    .line 146
    :goto_29
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_5c

    .line 147
    new-instance v1, Lcom/chipsea/mode/SyncDataInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/SyncDataInfo;-><init>()V

    .line 148
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    int-to-long v7, v3

    invoke-virtual {v1, v7, v8}, Lcom/chipsea/mode/SyncDataInfo;->setRole_id(J)V

    .line 149
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/SyncDataInfo;->setAccount_id(I)V

    const/4 v3, 0x2

    .line 150
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    invoke-virtual {v1, v7, v8}, Lcom/chipsea/mode/SyncDataInfo;->setStart(J)V

    const/4 v3, 0x3

    .line 151
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    invoke-virtual {v1, v7, v8}, Lcom/chipsea/mode/SyncDataInfo;->setEnd(J)V

    const/4 v3, 0x4

    .line 152
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    invoke-virtual {v1, v7, v8}, Lcom/chipsea/mode/SyncDataInfo;->setLastsync(J)V

    goto :goto_29

    .line 154
    :cond_5c
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 155
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    if-eqz v1, :cond_69

    .line 156
    invoke-virtual {v1}, Lcom/chipsea/mode/SyncDataInfo;->getLastsync()J

    move-result-wide v1

    goto :goto_6b

    :cond_69
    const-wide/16 v1, 0x0

    :goto_6b
    monitor-exit v0

    return-wide v1

    :catchall_6d
    move-exception p1

    .line 157
    monitor-exit v0
    :try_end_6f
    .catchall {:try_start_4 .. :try_end_6f} :catchall_6d

    throw p1
.end method

.method public findSyncStartMinByAccountId(I)J
    .registers 11

    .line 119
    iget-object v0, p0, Lcom/chipsea/code/db/SyncDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    const/4 v1, 0x0

    .line 122
    :try_start_4
    iget-object v2, p0, Lcom/chipsea/code/db/SyncDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/db/DBUtil;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v3, "select * from cs_sync_log where account_id=? order by start asc limit 1"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/String;

    .line 124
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

    .line 125
    :goto_29
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_5c

    .line 126
    new-instance v1, Lcom/chipsea/mode/SyncDataInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/SyncDataInfo;-><init>()V

    .line 127
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    int-to-long v7, v3

    invoke-virtual {v1, v7, v8}, Lcom/chipsea/mode/SyncDataInfo;->setRole_id(J)V

    .line 128
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/chipsea/mode/SyncDataInfo;->setAccount_id(I)V

    const/4 v3, 0x2

    .line 129
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    invoke-virtual {v1, v7, v8}, Lcom/chipsea/mode/SyncDataInfo;->setStart(J)V

    const/4 v3, 0x3

    .line 130
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    invoke-virtual {v1, v7, v8}, Lcom/chipsea/mode/SyncDataInfo;->setEnd(J)V

    const/4 v3, 0x4

    .line 131
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    invoke-virtual {v1, v7, v8}, Lcom/chipsea/mode/SyncDataInfo;->setLastsync(J)V

    goto :goto_29

    .line 133
    :cond_5c
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 134
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    if-eqz v1, :cond_69

    .line 135
    invoke-virtual {v1}, Lcom/chipsea/mode/SyncDataInfo;->getStart()J

    move-result-wide v1

    goto :goto_6b

    :cond_69
    const-wide/16 v1, 0x0

    :goto_6b
    monitor-exit v0

    return-wide v1

    :catchall_6d
    move-exception p1

    .line 136
    monitor-exit v0
    :try_end_6f
    .catchall {:try_start_4 .. :try_end_6f} :catchall_6d

    throw p1
.end method

.method public modifySyncDataInfoById(Lcom/chipsea/mode/SyncDataInfo;)V
    .registers 9

    .line 108
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 109
    invoke-virtual {p1}, Lcom/chipsea/mode/SyncDataInfo;->getAccount_id()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "account_id"

    invoke-virtual {v2, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 110
    invoke-virtual {p1}, Lcom/chipsea/mode/SyncDataInfo;->getRole_id()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "role_id"

    invoke-virtual {v2, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 111
    invoke-virtual {p1}, Lcom/chipsea/mode/SyncDataInfo;->getStart()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "start"

    invoke-virtual {v2, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 112
    invoke-virtual {p1}, Lcom/chipsea/mode/SyncDataInfo;->getEnd()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "end"

    invoke-virtual {v2, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 113
    invoke-virtual {p1}, Lcom/chipsea/mode/SyncDataInfo;->getLastsync()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "lastsync"

    invoke-virtual {v2, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 114
    iget-object v0, p0, Lcom/chipsea/code/db/SyncDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    const/4 v1, 0x2

    new-array v4, v1, [Ljava/lang/String;

    .line 115
    invoke-virtual {p1}, Lcom/chipsea/mode/SyncDataInfo;->getAccount_id()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    aput-object v1, v4, v3

    invoke-virtual {p1}, Lcom/chipsea/mode/SyncDataInfo;->getRole_id()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    aput-object p1, v4, v1

    const-string v1, "cs_sync_log"

    const-string v3, "account_id=? and role_id=?"

    const/4 v5, 0x1

    .line 114
    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/code/db/DBUtil;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;Z)I

    return-void
.end method

.method public removeSyncDataInfo(Lcom/chipsea/mode/SyncDataInfo;)I
    .registers 6

    .line 68
    iget-object v0, p0, Lcom/chipsea/code/db/SyncDataDBUtil;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {p1}, Lcom/chipsea/mode/SyncDataInfo;->getLastsync()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "cs_sync_log"

    const-string v2, "lastsync=?"

    invoke-virtual {v0, p1, v2, v1}, Lcom/chipsea/code/db/DBUtil;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1
.end method
