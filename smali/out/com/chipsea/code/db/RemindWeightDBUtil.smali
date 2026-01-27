.class public Lcom/chipsea/code/db/RemindWeightDBUtil;
.super Ljava/lang/Object;
.source "RemindWeightDBUtil.java"


# static fields
.field public static final ALARM_INTENT:Ljava/lang/String; = "alarm_okok"

.field public static final CREATE_TABLE_WEIGHT_REMIND:Ljava/lang/String; = "create table if not exists cs_weight_remind(id integer not null, account_id integer not null, remind_time varchar(20) null, is_open integer not null, mon_open integer, tue_open integer, wed_open integer, thu_open integer, fri_open integer, sat_open integer, sun_open integer, once_open integer)"

.field private static final TABLE_NAME:Ljava/lang/String; = "cs_weight_remind"

.field private static instance:Lcom/chipsea/code/db/RemindWeightDBUtil;


# instance fields
.field private mDbUtil:Lcom/chipsea/code/db/DBUtil;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    invoke-static {p1}, Lcom/chipsea/code/db/DBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/DBUtil;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/code/db/RemindWeightDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RemindWeightDBUtil;
    .registers 2

    .line 41
    sget-object v0, Lcom/chipsea/code/db/RemindWeightDBUtil;->instance:Lcom/chipsea/code/db/RemindWeightDBUtil;

    if-nez v0, :cond_b

    .line 42
    new-instance v0, Lcom/chipsea/code/db/RemindWeightDBUtil;

    invoke-direct {v0, p0}, Lcom/chipsea/code/db/RemindWeightDBUtil;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/chipsea/code/db/RemindWeightDBUtil;->instance:Lcom/chipsea/code/db/RemindWeightDBUtil;

    .line 44
    :cond_b
    sget-object p0, Lcom/chipsea/code/db/RemindWeightDBUtil;->instance:Lcom/chipsea/code/db/RemindWeightDBUtil;

    return-object p0
.end method


# virtual methods
.method public createWeightRemind(Lcom/chipsea/mode/RemindeWeightTimeInfo;)I
    .registers 5

    .line 54
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 55
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 56
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getAccount_id()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "account_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 57
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getRemind_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "remind_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getIs_open()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "is_open"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 59
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getMon_open()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "mon_open"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 60
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getTue_open()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "tue_open"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 61
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getWed_open()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "wed_open"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 62
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getThu_open()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "thu_open"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 63
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getFri_open()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "fri_open"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 64
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getSat_open()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "sat_open"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 65
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getSun_open()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "sun_open"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 66
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getOnce_open()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v1, "once_open"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 67
    iget-object p1, p0, Lcom/chipsea/code/db/RemindWeightDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    const-string v1, "cs_weight_remind"

    invoke-virtual {p1, v1, v0}, Lcom/chipsea/code/db/DBUtil;->insert(Ljava/lang/String;Landroid/content/ContentValues;)J

    const/4 p1, 0x0

    return p1
.end method

.method public findWeightRemindAllByAccountId(I)Ljava/util/ArrayList;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RemindeWeightTimeInfo;",
            ">;"
        }
    .end annotation

    .line 101
    iget-object v0, p0, Lcom/chipsea/code/db/RemindWeightDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 102
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 103
    iget-object v2, p0, Lcom/chipsea/code/db/RemindWeightDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "select * from cs_weight_remind where account_id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/chipsea/code/db/DBUtil;->query(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 105
    :goto_21
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_94

    .line 106
    new-instance v2, Lcom/chipsea/mode/RemindeWeightTimeInfo;

    invoke-direct {v2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;-><init>()V

    const/4 v3, 0x0

    .line 107
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setId(I)V

    const/4 v3, 0x1

    .line 108
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setAccount_id(I)V

    const/4 v3, 0x2

    .line 109
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setRemind_time(Ljava/lang/String;)V

    const/4 v3, 0x3

    .line 110
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setIs_open(I)V

    const/4 v3, 0x4

    .line 111
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setMon_open(I)V

    const/4 v3, 0x5

    .line 112
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setTue_open(I)V

    const/4 v3, 0x6

    .line 113
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setWed_open(I)V

    const/4 v3, 0x7

    .line 114
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setThu_open(I)V

    const/16 v3, 0x8

    .line 115
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setFri_open(I)V

    const/16 v3, 0x9

    .line 116
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setSat_open(I)V

    const/16 v3, 0xa

    .line 117
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setSun_open(I)V

    const/16 v3, 0xb

    .line 118
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setOnce_open(I)V

    .line 119
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_21

    .line 121
    :cond_94
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 122
    monitor-exit v0

    return-object v1

    :catchall_99
    move-exception p1

    .line 123
    monitor-exit v0
    :try_end_9b
    .catchall {:try_start_3 .. :try_end_9b} :catchall_99

    throw p1
.end method

.method public findWeightRemindById(I)Lcom/chipsea/mode/RemindeWeightTimeInfo;
    .registers 10

    .line 132
    iget-object v0, p0, Lcom/chipsea/code/db/RemindWeightDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    monitor-enter v0

    .line 133
    :try_start_3
    new-instance v1, Lcom/chipsea/mode/RemindeWeightTimeInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;-><init>()V

    .line 134
    iget-object v2, p0, Lcom/chipsea/code/db/RemindWeightDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    const-string v3, "select * from cs_weight_remind where id=?"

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

    .line 136
    :goto_29
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_92

    .line 137
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setId(I)V

    .line 138
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setAccount_id(I)V

    const/4 v2, 0x2

    .line 139
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setRemind_time(Ljava/lang/String;)V

    const/4 v2, 0x3

    .line 140
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setIs_open(I)V

    const/4 v2, 0x4

    .line 141
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setMon_open(I)V

    const/4 v2, 0x5

    .line 142
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setTue_open(I)V

    const/4 v2, 0x6

    .line 143
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setWed_open(I)V

    const/4 v2, 0x7

    .line 144
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setThu_open(I)V

    const/16 v2, 0x8

    .line 145
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setFri_open(I)V

    const/16 v2, 0x9

    .line 146
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setSat_open(I)V

    const/16 v2, 0xa

    .line 147
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setSun_open(I)V

    const/16 v2, 0xb

    .line 148
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setOnce_open(I)V

    goto :goto_29

    .line 150
    :cond_92
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 151
    monitor-exit v0

    return-object v1

    :catchall_97
    move-exception p1

    .line 152
    monitor-exit v0
    :try_end_99
    .catchall {:try_start_3 .. :try_end_99} :catchall_97

    throw p1
.end method

.method public modifyWeightRemind(Lcom/chipsea/mode/RemindeWeightTimeInfo;)I
    .registers 6

    .line 78
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 79
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 80
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getAccount_id()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "account_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 81
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getRemind_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "remind_time"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getIs_open()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "is_open"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 83
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getMon_open()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "mon_open"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 84
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getTue_open()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "tue_open"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 85
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getWed_open()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "wed_open"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 86
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getThu_open()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "thu_open"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 87
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getFri_open()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "fri_open"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 88
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getSat_open()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "sat_open"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 89
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getSun_open()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "sun_open"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 90
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getOnce_open()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "once_open"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 91
    iget-object v1, p0, Lcom/chipsea/code/db/RemindWeightDBUtil;->mDbUtil:Lcom/chipsea/code/db/DBUtil;

    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result p1

    int-to-long v2, p1

    const-string p1, "cs_weight_remind"

    invoke-virtual {v1, p1, v2, v3, v0}, Lcom/chipsea/code/db/DBUtil;->update(Ljava/lang/String;JLandroid/content/ContentValues;)I

    move-result p1

    return p1
.end method
