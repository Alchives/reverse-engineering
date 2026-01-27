.class public Lcom/chipsea/btcontrol/service/CommonService;
.super Landroid/app/Service;
.source "CommonService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/service/CommonService$LocalBinder;
    }
.end annotation


# instance fields
.field protected instance:Lcom/chipsea/btcontrol/service/CommonService;

.field private final mBinder:Landroid/os/IBinder;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 11
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 14
    new-instance v0, Lcom/chipsea/btcontrol/service/CommonService$LocalBinder;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/service/CommonService$LocalBinder;-><init>(Lcom/chipsea/btcontrol/service/CommonService;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/service/CommonService;->mBinder:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    .line 24
    iget-object p1, p0, Lcom/chipsea/btcontrol/service/CommonService;->mBinder:Landroid/os/IBinder;

    return-object p1
.end method

.method public onCreate()V
    .registers 1

    .line 29
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 30
    iput-object p0, p0, Lcom/chipsea/btcontrol/service/CommonService;->instance:Lcom/chipsea/btcontrol/service/CommonService;

    return-void
.end method
