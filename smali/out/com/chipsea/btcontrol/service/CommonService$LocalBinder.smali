.class public Lcom/chipsea/btcontrol/service/CommonService$LocalBinder;
.super Landroid/os/Binder;
.source "CommonService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/service/CommonService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "LocalBinder"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/service/CommonService;


# direct methods
.method public constructor <init>(Lcom/chipsea/btcontrol/service/CommonService;)V
    .registers 2

    .line 37
    iput-object p1, p0, Lcom/chipsea/btcontrol/service/CommonService$LocalBinder;->this$0:Lcom/chipsea/btcontrol/service/CommonService;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method public getService()Lcom/chipsea/btcontrol/service/CommonService;
    .registers 2

    .line 39
    iget-object v0, p0, Lcom/chipsea/btcontrol/service/CommonService$LocalBinder;->this$0:Lcom/chipsea/btcontrol/service/CommonService;

    iget-object v0, v0, Lcom/chipsea/btcontrol/service/CommonService;->instance:Lcom/chipsea/btcontrol/service/CommonService;

    return-object v0
.end method
