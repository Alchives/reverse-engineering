.class public Lcom/chipsea/code/db/WeightTmpDB;
.super Ljava/lang/Object;
.source "WeightTmpDB.java"


# static fields
.field public static final CREATE_TABLE:Ljava/lang/String; = "create table if not exists cs_tmp_weight_data(id integer primary key, weight float null,weight_time date not null,impedance float null,scaleweight varchar(20) null,scaleproperty integer null,account_id bigint not null, unique(weight_time) on conflict replace)"

.field private static final TABLE_NAME:Ljava/lang/String; = "cs_tmp_weight_data"


# instance fields
.field private mDBUtil:Lcom/chipsea/code/db/DBUtil;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/chipsea/code/db/DBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/DBUtil;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/code/db/WeightTmpDB;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    return-void
.end method

.method private creatContentValue(Lcom/chipsea/mode/json/WeightTmpEntity;)Landroid/content/ContentValues;
    .registers 5

    .line 95
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 96
    invoke-virtual {p1}, Lcom/chipsea/mode/json/WeightTmpEntity;->getWeight()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "weight"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 97
    invoke-virtual {p1}, Lcom/chipsea/mode/json/WeightTmpEntity;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "weight_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    invoke-virtual {p1}, Lcom/chipsea/mode/json/WeightTmpEntity;->getAccount_id()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "account_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 99
    invoke-virtual {p1}, Lcom/chipsea/mode/json/WeightTmpEntity;->getImpedance()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "impedance"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 100
    invoke-virtual {p1}, Lcom/chipsea/mode/json/WeightTmpEntity;->getScaleproperty()B

    move-result v1

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    const-string v2, "scaleproperty"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Byte;)V

    .line 101
    invoke-virtual {p1}, Lcom/chipsea/mode/json/WeightTmpEntity;->getScaleweight()Ljava/lang/String;

    move-result-object p1

    const-string v1, "scaleweight"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private getContentValue(Landroid/database/Cursor;)Lcom/chipsea/mode/json/WeightTmpEntity;
    .registers 5

    .line 106
    new-instance v0, Lcom/chipsea/mode/json/WeightTmpEntity;

    invoke-direct {v0}, Lcom/chipsea/mode/json/WeightTmpEntity;-><init>()V

    const-string v1, "id"

    .line 107
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/json/WeightTmpEntity;->setId(I)V

    const-string v1, "weight"

    .line 108
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getFloat(I)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/json/WeightTmpEntity;->setWeight(F)V

    const-string v1, "weight_time"

    .line 109
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/json/WeightTmpEntity;->setWeight_time(Ljava/lang/String;)V

    const-string v1, "account_id"

    .line 110
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/mode/json/WeightTmpEntity;->setAccount_id(J)V

    const-string v1, "impedance"

    .line 111
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getFloat(I)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/json/WeightTmpEntity;->setImpedance(F)V

    const-string v1, "scaleproperty"

    .line 112
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/json/WeightTmpEntity;->setScaleproperty(B)V

    const-string v1, "scaleweight"

    .line 113
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/chipsea/mode/json/WeightTmpEntity;->setScaleweight(Ljava/lang/String;)V

    return-object v0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/WeightTmpDB;
    .registers 2

    .line 40
    new-instance v0, Lcom/chipsea/code/db/WeightTmpDB;

    invoke-direct {v0, p0}, Lcom/chipsea/code/db/WeightTmpDB;-><init>(Landroid/content/Context;)V

    return-object v0
.end method


# virtual methods
.method public create(Lcom/chipsea/mode/json/WeightTmpEntity;)V
    .registers 4

    .line 45
    iget-object v0, p0, Lcom/chipsea/code/db/WeightTmpDB;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-direct {p0, p1}, Lcom/chipsea/code/db/WeightTmpDB;->creatContentValue(Lcom/chipsea/mode/json/WeightTmpEntity;)Landroid/content/ContentValues;

    move-result-object p1

    const-string v1, "cs_tmp_weight_data"

    invoke-virtual {v0, v1, p1}, Lcom/chipsea/code/db/DBUtil;->insert(Ljava/lang/String;Landroid/content/ContentValues;)J

    return-void
.end method

.method public create(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/json/WeightTmpEntity;",
            ">;)V"
        }
    .end annotation

    .line 49
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/json/WeightTmpEntity;

    .line 50
    iget-object v1, p0, Lcom/chipsea/code/db/WeightTmpDB;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-direct {p0, v0}, Lcom/chipsea/code/db/WeightTmpDB;->creatContentValue(Lcom/chipsea/mode/json/WeightTmpEntity;)Landroid/content/ContentValues;

    move-result-object v0

    const-string v2, "cs_tmp_weight_data"

    invoke-virtual {v1, v2, v0}, Lcom/chipsea/code/db/DBUtil;->insert(Ljava/lang/String;Landroid/content/ContentValues;)J

    goto :goto_4

    :cond_1c
    return-void
.end method

.method public findALL(I)Ljava/util/ArrayList;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/json/WeightTmpEntity;",
            ">;"
        }
    .end annotation

    .line 76
    iget-object v0, p0, Lcom/chipsea/code/db/WeightTmpDB;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 77
    :try_start_3
    iget-object v1, p0, Lcom/chipsea/code/db/WeightTmpDB;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v1}, Lcom/chipsea/code/db/DBUtil;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    const-string v2, "select * from cs_tmp_weight_data where account_id=? order by weight_time desc"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    .line 78
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v4

    invoke-virtual {v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 79
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 80
    :goto_1e
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_2c

    .line 81
    invoke-direct {p0, p1}, Lcom/chipsea/code/db/WeightTmpDB;->getContentValue(Landroid/database/Cursor;)Lcom/chipsea/mode/json/WeightTmpEntity;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1e

    .line 83
    :cond_2c
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 84
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 85
    monitor-exit v0

    return-object v2

    :catchall_34
    move-exception p1

    .line 86
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_3 .. :try_end_36} :catchall_34

    throw p1
.end method

.method public getCount(I)I
    .registers 7

    .line 62
    iget-object v0, p0, Lcom/chipsea/code/db/WeightTmpDB;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 63
    :try_start_3
    iget-object v1, p0, Lcom/chipsea/code/db/WeightTmpDB;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v1}, Lcom/chipsea/code/db/DBUtil;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    const-string v2, "select count(*) from cs_tmp_weight_data where account_id=?"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    .line 64
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-virtual {v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    const/4 v2, 0x0

    .line 66
    :goto_1a
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_25

    .line 67
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    goto :goto_1a

    .line 69
    :cond_25
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 70
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 71
    monitor-exit v0

    return v2

    :catchall_2d
    move-exception p1

    .line 72
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_3 .. :try_end_2f} :catchall_2d

    throw p1
.end method

.method public remove(Ljava/util/ArrayList;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/json/WeightTmpEntity;",
            ">;)V"
        }
    .end annotation

    .line 55
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/json/WeightTmpEntity;

    .line 56
    iget-object v1, p0, Lcom/chipsea/code/db/WeightTmpDB;->mDBUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {v0}, Lcom/chipsea/mode/json/WeightTmpEntity;->getId()I

    move-result v0

    const-string v2, "cs_tmp_weight_data"

    invoke-virtual {v1, v2, v0}, Lcom/chipsea/code/db/DBUtil;->delete(Ljava/lang/String;I)I

    goto :goto_4

    :cond_1c
    return-void
.end method
