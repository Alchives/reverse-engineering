.class Lcom/chipsea/btcontrol/service/UpdataServer$1;
.super Ljava/lang/Object;
.source "UpdataServer.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/service/UpdataServer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/service/UpdataServer;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/service/UpdataServer;)V
    .registers 2

    .line 94
    iput-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .registers 10

    .line 99
    iget p1, p1, Landroid/os/Message;->what:I

    const/16 v0, 0x71a

    const/high16 v1, 0x4000000

    const/16 v2, 0x1f

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz p1, :cond_d0

    if-eq p1, v3, :cond_19

    .line 148
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {p1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$700(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/chipsea/btcontrol/service/UpdataServer;->stopService(Landroid/content/Intent;)Z

    goto/16 :goto_154

    .line 122
    :cond_19
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {p1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$600(Lcom/chipsea/btcontrol/service/UpdataServer;)Lcom/chipsea/mode/json/JsonAppUpdateInfo;

    move-result-object p1

    if-eqz p1, :cond_50

    .line 123
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {p1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$600(Lcom/chipsea/btcontrol/service/UpdataServer;)Lcom/chipsea/mode/json/JsonAppUpdateInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->getRequired()Ljava/lang/String;

    move-result-object p1

    const-string v5, "y"

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_42

    .line 124
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    new-instance v5, Landroid/content/Intent;

    iget-object v6, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    const-class v7, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;

    invoke-direct {v5, v6, v7}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {p1, v5}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$702(Lcom/chipsea/btcontrol/service/UpdataServer;Landroid/content/Intent;)Landroid/content/Intent;

    goto :goto_50

    .line 127
    :cond_42
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    new-instance v5, Landroid/content/Intent;

    iget-object v6, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    const-class v7, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;

    invoke-direct {v5, v6, v7}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {p1, v5}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$702(Lcom/chipsea/btcontrol/service/UpdataServer;Landroid/content/Intent;)Landroid/content/Intent;

    .line 131
    :cond_50
    :goto_50
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {p1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$700(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/content/Intent;

    move-result-object p1

    iget-object v5, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {v5}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$600(Lcom/chipsea/btcontrol/service/UpdataServer;)Lcom/chipsea/mode/json/JsonAppUpdateInfo;

    move-result-object v5

    const-string v6, "JsonAppUpdateInfo"

    invoke-virtual {p1, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 132
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, v2, :cond_73

    .line 133
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    .line 134
    invoke-static {p1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$700(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/content/Intent;

    move-result-object v2

    .line 133
    invoke-static {p1, v4, v2, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$102(Lcom/chipsea/btcontrol/service/UpdataServer;Landroid/app/PendingIntent;)Landroid/app/PendingIntent;

    goto :goto_80

    .line 136
    :cond_73
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    .line 137
    invoke-static {p1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$700(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/content/Intent;

    move-result-object v1

    .line 136
    invoke-static {p1, v4, v1, v4}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$102(Lcom/chipsea/btcontrol/service/UpdataServer;Landroid/app/PendingIntent;)Landroid/app/PendingIntent;

    .line 139
    :goto_80
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {p1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$300(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/app/Notification$Builder;

    move-result-object p1

    iget-object v1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {v1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$100(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 140
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {p1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$300(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/app/Notification$Builder;

    move-result-object p1

    iget-object v1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    sget v2, Lcom/leaone/btcontrol/main/R$string;->settingAppDownFailed:I

    invoke-virtual {v1, v2}, Lcom/chipsea/btcontrol/service/UpdataServer;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 141
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {p1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$300(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$402(Lcom/chipsea/btcontrol/service/UpdataServer;Landroid/app/Notification;)Landroid/app/Notification;

    .line 142
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {p1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$400(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/app/Notification;

    move-result-object p1

    const/16 v1, 0x10

    iput v1, p1, Landroid/app/Notification;->flags:I

    .line 143
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {p1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$400(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/app/Notification;

    move-result-object p1

    iput v3, p1, Landroid/app/Notification;->defaults:I

    .line 144
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {p1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$500(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/app/NotificationManager;

    move-result-object p1

    iget-object v1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    .line 145
    invoke-static {v1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$400(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/app/Notification;

    move-result-object v1

    .line 144
    invoke-virtual {p1, v0, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    goto/16 :goto_154

    .line 102
    :cond_d0
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {p1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$000(Lcom/chipsea/btcontrol/service/UpdataServer;)Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 103
    new-instance v5, Landroid/content/Intent;

    const-string v6, "android.intent.action.VIEW"

    invoke-direct {v5, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v6, "application/vnd.android.package-archive"

    .line 104
    invoke-virtual {v5, p1, v6}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 106
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, v2, :cond_f4

    .line 107
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {p1, v4, v5, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$102(Lcom/chipsea/btcontrol/service/UpdataServer;Landroid/app/PendingIntent;)Landroid/app/PendingIntent;

    goto :goto_fd

    .line 110
    :cond_f4
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {p1, v4, v5, v4}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$102(Lcom/chipsea/btcontrol/service/UpdataServer;Landroid/app/PendingIntent;)Landroid/app/PendingIntent;

    .line 113
    :goto_fd
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {p1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$300(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/app/Notification$Builder;

    move-result-object p1

    iget-object v1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {v1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$200(Lcom/chipsea/btcontrol/service/UpdataServer;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/btcontrol/service/UpdataServer;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 114
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {p1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$300(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/app/Notification$Builder;

    move-result-object p1

    iget-object v1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    sget v2, Lcom/leaone/btcontrol/main/R$string;->settingAppDownComplete:I

    invoke-virtual {v1, v2}, Lcom/chipsea/btcontrol/service/UpdataServer;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 115
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {p1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$300(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/app/Notification$Builder;

    move-result-object p1

    iget-object v1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {v1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$100(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 116
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {p1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$300(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$402(Lcom/chipsea/btcontrol/service/UpdataServer;Landroid/app/Notification;)Landroid/app/Notification;

    .line 117
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {p1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$400(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/app/Notification;

    move-result-object p1

    iput v3, p1, Landroid/app/Notification;->defaults:I

    .line 118
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-static {p1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$500(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/app/NotificationManager;

    move-result-object p1

    iget-object v1, p0, Lcom/chipsea/btcontrol/service/UpdataServer$1;->this$0:Lcom/chipsea/btcontrol/service/UpdataServer;

    .line 119
    invoke-static {v1}, Lcom/chipsea/btcontrol/service/UpdataServer;->access$400(Lcom/chipsea/btcontrol/service/UpdataServer;)Landroid/app/Notification;

    move-result-object v1

    .line 118
    invoke-virtual {p1, v0, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    :goto_154
    return v3
.end method
