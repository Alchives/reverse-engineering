.class public Lcom/chipsea/btcontrol/service/MusicService;
.super Lcom/chipsea/btcontrol/service/CommonService;
.source "MusicService.java"


# instance fields
.field private player:Landroid/media/MediaPlayer;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Lcom/chipsea/btcontrol/service/CommonService;-><init>()V

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .registers 3

    .line 18
    invoke-super {p0}, Lcom/chipsea/btcontrol/service/CommonService;->onCreate()V

    const/4 v0, 0x1

    .line 20
    invoke-static {p0, v0}, Landroid/media/RingtoneManager;->getActualDefaultRingtoneUri(Landroid/content/Context;I)Landroid/net/Uri;

    move-result-object v1

    .line 19
    invoke-static {p0, v1}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;Landroid/net/Uri;)Landroid/media/MediaPlayer;

    move-result-object v1

    iput-object v1, p0, Lcom/chipsea/btcontrol/service/MusicService;->player:Landroid/media/MediaPlayer;

    .line 22
    invoke-virtual {v1, v0}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 23
    iget-object v0, p0, Lcom/chipsea/btcontrol/service/MusicService;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    return-void
.end method

.method public onDestroy()V
    .registers 2

    .line 35
    invoke-super {p0}, Lcom/chipsea/btcontrol/service/CommonService;->onDestroy()V

    .line 36
    iget-object v0, p0, Lcom/chipsea/btcontrol/service/MusicService;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_d

    .line 37
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    const/4 v0, 0x0

    .line 38
    iput-object v0, p0, Lcom/chipsea/btcontrol/service/MusicService;->player:Landroid/media/MediaPlayer;

    :cond_d
    return-void
.end method
