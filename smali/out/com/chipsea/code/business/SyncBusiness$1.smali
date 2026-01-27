.class Lcom/chipsea/code/business/SyncBusiness$1;
.super Ljava/lang/Object;
.source "SyncBusiness.java"

# interfaces
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/code/business/SyncBusiness;->syncRoleData()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/code/business/SyncBusiness;


# direct methods
.method constructor <init>(Lcom/chipsea/code/business/SyncBusiness;)V
    .registers 2

    .line 58
    iput-object p1, p0, Lcom/chipsea/code/business/SyncBusiness$1;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    .line 63
    :cond_3
    invoke-static {p1}, Lcom/chipsea/mode/json/JsonRolesInfo;->gson(Ljava/lang/Object;)Lcom/chipsea/mode/json/JsonRolesInfo;

    move-result-object p1

    .line 64
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRolesInfo;->getRoles()Ljava/util/List;

    move-result-object p1

    .line 66
    iget-object p2, p0, Lcom/chipsea/code/business/SyncBusiness$1;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-static {p2}, Lcom/chipsea/code/business/SyncBusiness;->access$000(Lcom/chipsea/code/business/SyncBusiness;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/chipsea/code/engine/DataEngine;->updateRoles(Ljava/util/List;)V

    .line 68
    iget-object p2, p0, Lcom/chipsea/code/business/SyncBusiness$1;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-static {p2, p1}, Lcom/chipsea/code/business/SyncBusiness;->access$100(Lcom/chipsea/code/business/SyncBusiness;Ljava/util/List;)V

    .line 70
    iget-object p2, p0, Lcom/chipsea/code/business/SyncBusiness$1;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-static {p2, p1}, Lcom/chipsea/code/business/SyncBusiness;->access$200(Lcom/chipsea/code/business/SyncBusiness;Ljava/util/List;)V

    .line 72
    iget-object p2, p0, Lcom/chipsea/code/business/SyncBusiness$1;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-static {p2, p1}, Lcom/chipsea/code/business/SyncBusiness;->access$300(Lcom/chipsea/code/business/SyncBusiness;Ljava/util/List;)V

    return-void
.end method
