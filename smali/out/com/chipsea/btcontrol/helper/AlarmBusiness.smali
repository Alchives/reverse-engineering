.class public Lcom/chipsea/btcontrol/helper/AlarmBusiness;
.super Ljava/lang/Object;
.source "AlarmBusiness.java"


# static fields
.field public static final ACTION_ALARM:Ljava/lang/String; = "com.chipsea.btcontrol.alarm"

.field private static day:I = 0x5265c00


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cancelAllAlarm(Landroid/content/Context;)V
    .registers 3

    .line 27
    invoke-static {p0}, Lcom/chipsea/code/db/RemindWeightDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RemindWeightDBUtil;

    move-result-object v0

    invoke-static {p0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v1

    .line 28
    invoke-virtual {v1}, Lcom/chipsea/code/util/PrefsUtil;->getAccountInfo()Lcom/chipsea/mode/AccountInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v1

    .line 27
    invoke-virtual {v0, v1}, Lcom/chipsea/code/db/RemindWeightDBUtil;->findWeightRemindAllByAccountId(I)Ljava/util/ArrayList;

    move-result-object v0

    .line 29
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_1b

    return-void

    :cond_1b
    const/4 v1, 0x0

    .line 32
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/RemindeWeightTimeInfo;

    .line 33
    invoke-virtual {v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/chipsea/btcontrol/helper/AlarmBusiness;->cancleAlarmBroadcast(Landroid/content/Context;I)V

    const/4 v1, 0x1

    .line 34
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/RemindeWeightTimeInfo;

    .line 35
    invoke-virtual {v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/chipsea/btcontrol/helper/AlarmBusiness;->cancleAlarmBroadcast(Landroid/content/Context;I)V

    const/4 v1, 0x2

    .line 36
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RemindeWeightTimeInfo;

    .line 37
    invoke-virtual {v0}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result v0

    invoke-static {p0, v0}, Lcom/chipsea/btcontrol/helper/AlarmBusiness;->cancleAlarmBroadcast(Landroid/content/Context;I)V

    return-void
.end method

.method public static cancleAlarmBroadcast(Landroid/content/Context;I)V
    .registers 5

    .line 74
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "----------cancleAlarmBroadcast---------------:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Alarm"

    invoke-static {v1, v0}, Lcom/chipsea/code/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$AlarmReceiver;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.chipsea.btcontrol.alarm"

    .line 76
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 77
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 79
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_47

    const/high16 v1, 0x4000000

    .line 80
    invoke-static {p0, p1, v0, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    goto :goto_4c

    :cond_47
    const/4 v1, 0x0

    .line 82
    invoke-static {p0, p1, v0, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    :goto_4c
    const-string v0, "alarm"

    .line 84
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/AlarmManager;

    .line 85
    invoke-virtual {p0, p1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    return-void
.end method

.method public static sendAlarmBroadcast(Landroid/content/Context;IILjava/lang/String;)V
    .registers 14

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "----------sendAlarmBroadcast---------------:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Alarm"

    invoke-static {v1, v0}, Lcom/chipsea/code/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$AlarmReceiver;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.chipsea.btcontrol.alarm"

    .line 92
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 93
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 95
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v2, 0x0

    const/16 v3, 0x1f

    if-lt v1, v3, :cond_48

    const/high16 v1, 0x4000000

    .line 96
    invoke-static {p0, p1, v0, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    goto :goto_4c

    .line 98
    :cond_48
    invoke-static {p0, p1, v0, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    :goto_4c
    move-object v9, p1

    .line 102
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-string p1, ":"

    .line 104
    invoke-virtual {p3, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 105
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p3

    .line 106
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {p3, v3, v4}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const-string v3, "GMT+8"

    .line 108
    invoke-static {v3}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v3

    invoke-virtual {p3, v3}, Ljava/util/Calendar;->setTimeZone(Ljava/util/TimeZone;)V

    const/16 v3, 0xc

    const/4 v4, 0x1

    .line 109
    aget-object v5, p1, v4

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {p3, v3, v5}, Ljava/util/Calendar;->set(II)V

    const/16 v3, 0xb

    .line 110
    aget-object p1, p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p3, v3, p1}, Ljava/util/Calendar;->set(II)V

    const/16 p1, 0xd

    .line 111
    invoke-virtual {p3, p1, v2}, Ljava/util/Calendar;->set(II)V

    const/16 p1, 0xe

    .line 112
    invoke-virtual {p3, p1, v2}, Ljava/util/Calendar;->set(II)V

    .line 114
    invoke-virtual {p3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v5

    cmp-long p1, v0, v5

    if-lez p1, :cond_9d

    const/4 p1, 0x5

    .line 116
    invoke-virtual {p3, p1, v4}, Ljava/util/Calendar;->add(II)V

    .line 117
    invoke-virtual {p3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    move-wide v5, v0

    :cond_9d
    const-string p1, "alarm"

    .line 122
    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    move-object v3, p0

    check-cast v3, Landroid/app/AlarmManager;

    if-ne p2, v4, :cond_ac

    .line 124
    invoke-virtual {v3, v2, v5, v6, v9}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    goto :goto_b3

    :cond_ac
    const/4 v4, 0x0

    .line 126
    sget p0, Lcom/chipsea/btcontrol/helper/AlarmBusiness;->day:I

    int-to-long v7, p0

    invoke-virtual/range {v3 .. v9}, Landroid/app/AlarmManager;->setRepeating(IJJLandroid/app/PendingIntent;)V

    :goto_b3
    return-void
.end method

.method public static setAllAlarm(Landroid/content/Context;)V
    .registers 7

    .line 41
    invoke-static {p0}, Lcom/chipsea/code/db/RemindWeightDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RemindWeightDBUtil;

    move-result-object v0

    invoke-static {p0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v1

    .line 42
    invoke-virtual {v1}, Lcom/chipsea/code/util/PrefsUtil;->getAccountInfo()Lcom/chipsea/mode/AccountInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v1

    .line 41
    invoke-virtual {v0, v1}, Lcom/chipsea/code/db/RemindWeightDBUtil;->findWeightRemindAllByAccountId(I)Ljava/util/ArrayList;

    move-result-object v0

    .line 43
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_1b

    return-void

    :cond_1b
    const/4 v1, 0x0

    .line 46
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/RemindeWeightTimeInfo;

    const/4 v2, 0x1

    .line 47
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chipsea/mode/RemindeWeightTimeInfo;

    const/4 v4, 0x2

    .line 48
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RemindeWeightTimeInfo;

    .line 49
    invoke-virtual {v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getIs_open()I

    move-result v4

    if-ne v4, v2, :cond_4d

    .line 50
    invoke-virtual {v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result v4

    invoke-static {p0, v4}, Lcom/chipsea/btcontrol/helper/AlarmBusiness;->cancleAlarmBroadcast(Landroid/content/Context;I)V

    .line 51
    invoke-virtual {v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result v4

    invoke-virtual {v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getOnce_open()I

    move-result v5

    .line 52
    invoke-virtual {v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getRemind_time()Ljava/lang/String;

    move-result-object v1

    .line 51
    invoke-static {p0, v4, v5, v1}, Lcom/chipsea/btcontrol/helper/AlarmBusiness;->sendAlarmBroadcast(Landroid/content/Context;IILjava/lang/String;)V

    goto :goto_54

    .line 54
    :cond_4d
    invoke-virtual {v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/chipsea/btcontrol/helper/AlarmBusiness;->cancleAlarmBroadcast(Landroid/content/Context;I)V

    .line 56
    :goto_54
    invoke-virtual {v3}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getIs_open()I

    move-result v1

    if-ne v1, v2, :cond_71

    .line 57
    invoke-virtual {v3}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/chipsea/btcontrol/helper/AlarmBusiness;->cancleAlarmBroadcast(Landroid/content/Context;I)V

    .line 58
    invoke-virtual {v3}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result v1

    invoke-virtual {v3}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getOnce_open()I

    move-result v4

    .line 59
    invoke-virtual {v3}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getRemind_time()Ljava/lang/String;

    move-result-object v3

    .line 58
    invoke-static {p0, v1, v4, v3}, Lcom/chipsea/btcontrol/helper/AlarmBusiness;->sendAlarmBroadcast(Landroid/content/Context;IILjava/lang/String;)V

    goto :goto_78

    .line 61
    :cond_71
    invoke-virtual {v3}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/chipsea/btcontrol/helper/AlarmBusiness;->cancleAlarmBroadcast(Landroid/content/Context;I)V

    .line 63
    :goto_78
    invoke-virtual {v0}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getIs_open()I

    move-result v1

    if-ne v1, v2, :cond_95

    .line 64
    invoke-virtual {v0}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/chipsea/btcontrol/helper/AlarmBusiness;->cancleAlarmBroadcast(Landroid/content/Context;I)V

    .line 65
    invoke-virtual {v0}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result v1

    invoke-virtual {v0}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getOnce_open()I

    move-result v2

    .line 66
    invoke-virtual {v0}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getRemind_time()Ljava/lang/String;

    move-result-object v0

    .line 65
    invoke-static {p0, v1, v2, v0}, Lcom/chipsea/btcontrol/helper/AlarmBusiness;->sendAlarmBroadcast(Landroid/content/Context;IILjava/lang/String;)V

    goto :goto_9c

    .line 68
    :cond_95
    invoke-virtual {v0}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result v0

    invoke-static {p0, v0}, Lcom/chipsea/btcontrol/helper/AlarmBusiness;->cancleAlarmBroadcast(Landroid/content/Context;I)V

    :goto_9c
    return-void
.end method
