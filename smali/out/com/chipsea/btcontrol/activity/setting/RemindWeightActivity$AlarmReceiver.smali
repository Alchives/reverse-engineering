.class public Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$AlarmReceiver;
.super Landroid/content/BroadcastReceiver;
.source "RemindWeightActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AlarmReceiver"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 330
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private startAlarm(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 393
    invoke-virtual {p1, p2}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8

    const-string v0, "notification"

    .line 335
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 336
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/chipsea/btcontrol/activity/setting/RemindWeightDialog;

    invoke-direct {v1, p1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "alarm_okok"

    .line 337
    invoke-virtual {v1, v2, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v2, 0x14200000

    .line 339
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 343
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v3, 0x0

    const/16 v4, 0x1f

    if-lt v2, v4, :cond_27

    const/high16 v2, 0x4000000

    .line 344
    invoke-static {p1, v3, v1, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    goto :goto_2d

    :cond_27
    const/high16 v2, 0x10000000

    .line 346
    invoke-static {p1, v3, v1, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 348
    :goto_2d
    new-instance v2, Landroid/app/Notification$Builder;

    invoke-direct {v2, p1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 349
    sget v4, Lcom/leaone/btcontrol/main/R$string;->alarmTip1:I

    invoke-virtual {p1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 350
    sget v4, Lcom/leaone/btcontrol/main/R$mipmap;->icon:I

    invoke-virtual {v2, v4}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    .line 351
    sget v4, Lcom/leaone/btcontrol/main/R$string;->settingWeightTip:I

    invoke-virtual {p1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 352
    invoke-virtual {v2, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 354
    invoke-virtual {v2}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v1

    const/16 v2, 0x10

    .line 355
    iput v2, v1, Landroid/app/Notification;->flags:I

    .line 356
    iget v2, v1, Landroid/app/Notification;->flags:I

    or-int/lit8 v2, v2, 0x20

    iput v2, v1, Landroid/app/Notification;->flags:I

    .line 357
    sget v2, Lcom/leaone/btcontrol/main/R$string;->appName:I

    invoke-virtual {v0, v2, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 359
    invoke-static {p1}, Lcom/chipsea/code/db/RemindWeightDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RemindWeightDBUtil;

    move-result-object v0

    .line 361
    invoke-virtual {p2}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    .line 360
    invoke-virtual {v0, p2}, Lcom/chipsea/code/db/RemindWeightDBUtil;->findWeightRemindById(I)Lcom/chipsea/mode/RemindeWeightTimeInfo;

    move-result-object p2

    .line 362
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 363
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/chipsea/btcontrol/service/MusicService;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 364
    invoke-virtual {p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getMon_open()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_8c

    .line 365
    invoke-direct {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$AlarmReceiver;->startAlarm(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_eb

    .line 366
    :cond_8c
    invoke-virtual {p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getTue_open()I

    move-result v1

    if-ne v1, v2, :cond_96

    .line 367
    invoke-direct {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$AlarmReceiver;->startAlarm(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_eb

    .line 368
    :cond_96
    invoke-virtual {p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getWed_open()I

    move-result v1

    if-ne v1, v2, :cond_a0

    .line 369
    invoke-direct {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$AlarmReceiver;->startAlarm(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_eb

    .line 370
    :cond_a0
    invoke-virtual {p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getThu_open()I

    move-result v1

    if-ne v1, v2, :cond_aa

    .line 371
    invoke-direct {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$AlarmReceiver;->startAlarm(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_eb

    .line 372
    :cond_aa
    invoke-virtual {p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getFri_open()I

    move-result v1

    if-ne v1, v2, :cond_c4

    .line 373
    invoke-direct {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$AlarmReceiver;->startAlarm(Landroid/content/Context;Landroid/content/Intent;)V

    .line 374
    invoke-virtual {p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getSat_open()I

    move-result v0

    if-nez v0, :cond_eb

    .line 375
    invoke-virtual {p2, v3}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setIs_open(I)V

    .line 376
    invoke-static {p1}, Lcom/chipsea/code/db/RemindWeightDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RemindWeightDBUtil;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/chipsea/code/db/RemindWeightDBUtil;->modifyWeightRemind(Lcom/chipsea/mode/RemindeWeightTimeInfo;)I

    goto :goto_eb

    .line 379
    :cond_c4
    invoke-virtual {p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getSat_open()I

    move-result v1

    if-ne v1, v2, :cond_ce

    .line 380
    invoke-direct {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$AlarmReceiver;->startAlarm(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_eb

    .line 381
    :cond_ce
    invoke-virtual {p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getSun_open()I

    move-result v1

    if-ne v1, v2, :cond_d8

    .line 382
    invoke-direct {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$AlarmReceiver;->startAlarm(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_eb

    .line 383
    :cond_d8
    invoke-virtual {p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getOnce_open()I

    move-result v1

    if-ne v1, v2, :cond_eb

    .line 384
    invoke-direct {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$AlarmReceiver;->startAlarm(Landroid/content/Context;Landroid/content/Intent;)V

    .line 385
    invoke-virtual {p2, v3}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setIs_open(I)V

    .line 386
    invoke-static {p1}, Lcom/chipsea/code/db/RemindWeightDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RemindWeightDBUtil;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/chipsea/code/db/RemindWeightDBUtil;->modifyWeightRemind(Lcom/chipsea/mode/RemindeWeightTimeInfo;)I

    :cond_eb
    :goto_eb
    return-void
.end method
