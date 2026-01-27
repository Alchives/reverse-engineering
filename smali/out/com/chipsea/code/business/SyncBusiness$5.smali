.class Lcom/chipsea/code/business/SyncBusiness$5;
.super Ljava/lang/Object;
.source "SyncBusiness.java"

# interfaces
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/code/business/SyncBusiness;->upLoadDeleteRoleData(Ljava/util/List;)V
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

    .line 273
    iput-object p1, p0, Lcom/chipsea/code/business/SyncBusiness$5;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 5

    .line 276
    iget-object p1, p0, Lcom/chipsea/code/business/SyncBusiness$5;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-static {p1}, Lcom/chipsea/code/business/SyncBusiness;->access$700(Lcom/chipsea/code/business/SyncBusiness;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_41

    iget-object p1, p0, Lcom/chipsea/code/business/SyncBusiness$5;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-static {p1}, Lcom/chipsea/code/business/SyncBusiness;->access$700(Lcom/chipsea/code/business/SyncBusiness;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_41

    const/4 p1, 0x0

    .line 277
    :goto_15
    iget-object p2, p0, Lcom/chipsea/code/business/SyncBusiness$5;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-static {p2}, Lcom/chipsea/code/business/SyncBusiness;->access$700(Lcom/chipsea/code/business/SyncBusiness;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-ge p1, p2, :cond_41

    .line 278
    iget-object p2, p0, Lcom/chipsea/code/business/SyncBusiness$5;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-static {p2}, Lcom/chipsea/code/business/SyncBusiness;->access$600(Lcom/chipsea/code/business/SyncBusiness;)Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object p2

    iget-object v0, p0, Lcom/chipsea/code/business/SyncBusiness$5;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-static {v0}, Lcom/chipsea/code/business/SyncBusiness;->access$700(Lcom/chipsea/code/business/SyncBusiness;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lcom/chipsea/code/db/RoleDataDBUtil;->removeRoleData(J)I

    add-int/lit8 p1, p1, 0x1

    goto :goto_15

    :cond_41
    return-void
.end method
