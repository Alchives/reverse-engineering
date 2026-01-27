.class Lcom/chipsea/code/business/SyncBusiness$6;
.super Ljava/lang/Object;
.source "SyncBusiness.java"

# interfaces
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/code/business/SyncBusiness;->upLoadRoleData(Ljava/util/List;)V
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

    .line 306
    iput-object p1, p0, Lcom/chipsea/code/business/SyncBusiness$6;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 8

    if-nez p1, :cond_3

    return-void

    .line 311
    :cond_3
    new-instance p2, Lcom/google/gson/Gson;

    invoke-direct {p2}, Lcom/google/gson/Gson;-><init>()V

    .line 312
    invoke-virtual {p2, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 313
    const-class v0, [Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p2, p1, v0}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/chipsea/mode/RoleDataInfo;

    .line 314
    array-length p2, p1

    if-lez p2, :cond_53

    .line 315
    array-length p2, p1

    const/4 v0, 0x0

    :goto_19
    if-ge v0, p2, :cond_53

    aget-object v1, p1, v0

    .line 316
    iget-object v2, p0, Lcom/chipsea/code/business/SyncBusiness$6;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-static {v2}, Lcom/chipsea/code/business/SyncBusiness;->access$600(Lcom/chipsea/code/business/SyncBusiness;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v2

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v3

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/chipsea/code/db/RoleDataDBUtil;->findRoleDataByRoleIdAndTime(ILjava/lang/String;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v2

    if-eqz v2, :cond_50

    .line 318
    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getId()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setId(J)V

    .line 319
    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v1

    invoke-virtual {v2, v1}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    .line 320
    iget-object v1, p0, Lcom/chipsea/code/business/SyncBusiness$6;->this$0:Lcom/chipsea/code/business/SyncBusiness;

    invoke-static {v1}, Lcom/chipsea/code/business/SyncBusiness;->access$600(Lcom/chipsea/code/business/SyncBusiness;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/chipsea/code/db/RoleDataDBUtil;->modifyRoleDataByTime(Lcom/chipsea/mode/RoleDataInfo;)I

    :cond_50
    add-int/lit8 v0, v0, 0x1

    goto :goto_19

    :cond_53
    return-void
.end method
