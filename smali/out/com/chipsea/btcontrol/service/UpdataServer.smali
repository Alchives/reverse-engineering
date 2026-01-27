.class public Lcom/chipsea/btcontrol/service/UpdataServer;
.super Landroid/app/Service;
.source "UpdataServer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/service/UpdataServer$updateRunnable;
    }
.end annotation


# static fields
.field private static final DOWNLOAD_COMPLETE:I = 0x0

.field private static final DOWNLOAD_FAIL:I = 0x1

.field private static final NOTIFICATION_FLAG:I = 0x71a


# instance fields
.field private appInfo:Lcom/chipsea/mode/json/JsonAppUpdateInfo;

.field private builder:Landroid/app/Notification$Builder;

.field private titleId:I

.field private updateDir:Ljava/io/File;

.field private updateFile:Ljava/io/File;

.field private updateHandler:Landroid/os/Handler;

.field private updateIntent:Landroid/content/Intent;

.field private updateNotification:Landroid/app/Notification;

.field private updateNotificationManager:Landroid/app/NotificationManager;

.field private updatePendingIntent:Landroid/app/PendingIntent;

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 34
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->titleId:I

    const/4 v0, 0x0

    .line 41
    iput-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateDir:Ljava/io/File;

    .line 42
    iput-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateFile:Ljava/io/File;

    .line 44
    iput-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateNotificationManager:Landroid/app/NotificationManager;

    .line 45
    iput-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateNotification:Landroid/app/Notification;

    .line 47
    iput-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateIntent:Landroid/content/Intent;

    .line 48
    iput-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updatePendingIntent:Landroid/app/PendingIntent;

    .line 94
    new-instance v0, Landroid/os/Handler;

    new-instance v1, Lcom/chipsea/btcontrol/service/UpdataServer$1;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/service/UpdataServer$1;-><init>(Lcom/chipsea/btcontrol/service/UpdataServer;)V

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btcontrol/service/UpdataServer;)Ljava/io/File;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateFile:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/app/PendingIntent;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updatePendingIntent:Landroid/app/PendingIntent;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/chipsea/btcontrol/service/UpdataServer;)Ljava/lang/String;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->url:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$102(Lcom/chipsea/btcontrol/service/UpdataServer;Landroid/app/PendingIntent;)Landroid/app/PendingIntent;
    .registers 2

    .line 34
    iput-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updatePendingIntent:Landroid/app/PendingIntent;

    return-object p1
.end method

.method static synthetic access$200(Lcom/chipsea/btcontrol/service/UpdataServer;)I
    .registers 1

    .line 34
    iget p0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->titleId:I

    return p0
.end method

.method static synthetic access$300(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/app/Notification$Builder;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->builder:Landroid/app/Notification$Builder;

    return-object p0
.end method

.method static synthetic access$400(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/app/Notification;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateNotification:Landroid/app/Notification;

    return-object p0
.end method

.method static synthetic access$402(Lcom/chipsea/btcontrol/service/UpdataServer;Landroid/app/Notification;)Landroid/app/Notification;
    .registers 2

    .line 34
    iput-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateNotification:Landroid/app/Notification;

    return-object p1
.end method

.method static synthetic access$500(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/app/NotificationManager;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateNotificationManager:Landroid/app/NotificationManager;

    return-object p0
.end method

.method static synthetic access$600(Lcom/chipsea/btcontrol/service/UpdataServer;)Lcom/chipsea/mode/json/JsonAppUpdateInfo;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->appInfo:Lcom/chipsea/mode/json/JsonAppUpdateInfo;

    return-object p0
.end method

.method static synthetic access$700(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/content/Intent;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateIntent:Landroid/content/Intent;

    return-object p0
.end method

.method static synthetic access$702(Lcom/chipsea/btcontrol/service/UpdataServer;Landroid/content/Intent;)Landroid/content/Intent;
    .registers 2

    .line 34
    iput-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateIntent:Landroid/content/Intent;

    return-object p1
.end method

.method static synthetic access$800(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/os/Handler;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$900(Lcom/chipsea/btcontrol/service/UpdataServer;)Ljava/io/File;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateDir:Ljava/io/File;

    return-object p0
.end method

.method private showDownLoadProgress(IJI)V
    .registers 9

    .line 244
    new-instance v0, Landroid/widget/RemoteViews;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/service/UpdataServer;->getPackageName()Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/leaone/btcontrol/main/R$layout;->item_download_notice:I

    invoke-direct {v0, v1, v2}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 246
    sget v1, Lcom/leaone/btcontrol/main/R$id;->download_image:I

    sget v2, Lcom/leaone/btcontrol/main/R$mipmap;->icon:I

    invoke-virtual {v0, v1, v2}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 247
    sget v1, Lcom/leaone/btcontrol/main/R$id;->download_text:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget v3, Lcom/leaone/btcontrol/main/R$string;->settingAppDown:I

    .line 248
    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/service/UpdataServer;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "%"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 247
    invoke-virtual {v0, v1, p1}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 249
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateNotification:Landroid/app/Notification;

    iput-object v0, p1, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    .line 251
    sget p1, Lcom/leaone/btcontrol/main/R$id;->download_progress_horizontal:I

    long-to-int p3, p2

    const/4 p2, 0x0

    invoke-virtual {v0, p1, p4, p3, p2}, Landroid/widget/RemoteViews;->setProgressBar(IIIZ)V

    .line 254
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateNotificationManager:Landroid/app/NotificationManager;

    iget-object p2, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateNotification:Landroid/app/Notification;

    const/16 p3, 0x71a

    invoke-virtual {p1, p3, p2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method


# virtual methods
.method public downloadUpdateFile(Ljava/lang/String;Ljava/io/File;)J
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "http"

    const/4 v1, 0x0

    .line 193
    :try_start_3
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 194
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "WEB_IP: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljavax/net/ssl/HttpsURLConnection;
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_d5

    :try_start_24
    const-string v2, "Accept-Encoding"

    const-string v3, "identity"

    .line 196
    invoke-virtual {p1, v2, v3}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x2710

    .line 197
    invoke-virtual {p1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V

    const/16 v2, 0x4e20

    .line 198
    invoke-virtual {p1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setReadTimeout(I)V

    .line 199
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->getContentLength()I

    move-result v2

    .line 200
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "updateTotalSize: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result v3

    const/16 v4, 0x194

    if-eq v3, v4, :cond_c8

    .line 204
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3
    :try_end_70
    .catchall {:try_start_24 .. :try_end_70} :catchall_d0

    .line 205
    :try_start_70
    new-instance v4, Ljava/io/FileOutputStream;

    const/4 v5, 0x0

    invoke-direct {v4, p2, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_76
    .catchall {:try_start_70 .. :try_end_76} :catchall_c5

    const/16 p2, 0x1000

    :try_start_78
    new-array p2, p2, [B

    const-wide/16 v6, 0x0

    const/4 v1, 0x0

    .line 208
    :cond_7d
    :goto_7d
    invoke-virtual {v3, p2}, Ljava/io/InputStream;->read([B)I

    move-result v8

    if-lez v8, :cond_b5

    .line 209
    invoke-virtual {v4, p2, v5, v8}, Ljava/io/FileOutputStream;->write([BII)V

    int-to-long v8, v8

    add-long/2addr v6, v8

    if-eqz v1, :cond_95

    const-wide/16 v8, 0x64

    mul-long v8, v8, v6

    int-to-long v10, v2

    .line 212
    div-long/2addr v8, v10

    long-to-int v9, v8

    add-int/lit8 v9, v9, -0xa

    if-le v9, v1, :cond_7d

    :cond_95
    add-int/lit8 v1, v1, 0x3

    long-to-int v8, v6

    mul-int/lit8 v8, v8, 0x64

    .line 215
    div-int/2addr v8, v2

    .line 216
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "totalSize: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    invoke-direct {p0, v8, v6, v7, v2}, Lcom/chipsea/btcontrol/service/UpdataServer;->showDownLoadProgress(IJI)V
    :try_end_b4
    .catchall {:try_start_78 .. :try_end_b4} :catchall_c3

    goto :goto_7d

    :cond_b5
    if-eqz p1, :cond_ba

    .line 222
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    :cond_ba
    if-eqz v3, :cond_bf

    .line 225
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 228
    :cond_bf
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    return-wide v6

    :catchall_c3
    move-exception p2

    goto :goto_d3

    :catchall_c5
    move-exception p2

    move-object v4, v1

    goto :goto_d3

    .line 202
    :cond_c8
    :try_start_c8
    new-instance p2, Ljava/lang/Exception;

    const-string v0, "fail!"

    invoke-direct {p2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_d0
    .catchall {:try_start_c8 .. :try_end_d0} :catchall_d0

    :catchall_d0
    move-exception p2

    move-object v3, v1

    move-object v4, v3

    :goto_d3
    move-object v1, p1

    goto :goto_d8

    :catchall_d5
    move-exception p2

    move-object v3, v1

    move-object v4, v3

    :goto_d8
    if-eqz v1, :cond_dd

    .line 222
    invoke-virtual {v1}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    :cond_dd
    if-eqz v3, :cond_e2

    .line 225
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    :cond_e2
    if-eqz v4, :cond_e7

    .line 228
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    :cond_e7
    throw p2
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 10

    if-eqz p1, :cond_ec

    const-string v0, "titleId"

    const/4 v1, 0x0

    .line 61
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->titleId:I

    const-string v0, "JsonAppUpdateInfo"

    .line 62
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;

    iput-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->appInfo:Lcom/chipsea/mode/json/JsonAppUpdateInfo;

    if-eqz v0, :cond_32

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://api.chips-cloud.com/v3/btweigh/apk/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->appInfo:Lcom/chipsea/mode/json/JsonAppUpdateInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->url:Ljava/lang/String;

    .line 69
    :cond_32
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    const-string v2, "mounted"

    .line 68
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_75

    .line 70
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    const-string v3, "/leaone/download/"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateDir:Ljava/io/File;

    .line 71
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateDir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/service/UpdataServer;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    iget v5, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->titleId:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".apk"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateFile:Ljava/io/File;

    :cond_75
    const-string v0, "notification"

    .line 73
    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/service/UpdataServer;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    iput-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateNotificationManager:Landroid/app/NotificationManager;

    .line 74
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateIntent:Landroid/content/Intent;

    .line 75
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v0, v2, :cond_99

    .line 76
    iget-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateIntent:Landroid/content/Intent;

    const/high16 v2, 0x4000000

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updatePendingIntent:Landroid/app/PendingIntent;

    goto :goto_a1

    .line 78
    :cond_99
    iget-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateIntent:Landroid/content/Intent;

    invoke-static {p0, v1, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updatePendingIntent:Landroid/app/PendingIntent;

    .line 81
    :goto_a1
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->builder:Landroid/app/Notification$Builder;

    .line 82
    iget v1, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->titleId:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/service/UpdataServer;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 83
    iget-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->builder:Landroid/app/Notification$Builder;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->icon:I

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    .line 84
    iget-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->builder:Landroid/app/Notification$Builder;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->settingAppDownStart:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/service/UpdataServer;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 85
    iget-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->builder:Landroid/app/Notification$Builder;

    iget-object v1, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updatePendingIntent:Landroid/app/PendingIntent;

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 86
    iget-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->builder:Landroid/app/Notification$Builder;

    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateNotification:Landroid/app/Notification;

    const/16 v1, 0x10

    .line 87
    iput v1, v0, Landroid/app/Notification;->flags:I

    .line 88
    iget-object v0, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateNotificationManager:Landroid/app/NotificationManager;

    const/16 v1, 0x71a

    iget-object v2, p0, Lcom/chipsea/btcontrol/service/UpdataServer;->updateNotification:Landroid/app/Notification;

    invoke-virtual {v0, v1, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 89
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/chipsea/btcontrol/service/UpdataServer$updateRunnable;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/service/UpdataServer$updateRunnable;-><init>(Lcom/chipsea/btcontrol/service/UpdataServer;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 91
    :cond_ec
    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result p1

    return p1
.end method
