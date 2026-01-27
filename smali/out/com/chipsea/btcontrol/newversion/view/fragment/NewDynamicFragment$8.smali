.class Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$8;
.super Ljava/lang/Object;
.source "NewDynamicFragment.java"

# interfaces
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)V
    .registers 2

    .line 386
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$8;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    .line 390
    :cond_3
    new-instance p2, Lcom/google/gson/Gson;

    invoke-direct {p2}, Lcom/google/gson/Gson;-><init>()V

    .line 391
    invoke-virtual {p2, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 392
    const-class v0, [Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p2, p1, v0}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/chipsea/mode/RoleDataInfo;

    .line 393
    array-length p2, p1

    if-lez p2, :cond_4f

    .line 394
    iget-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$8;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    iget-object p2, p2, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->instance:Landroid/app/Activity;

    invoke-static {p2}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object p2

    const/4 v0, 0x0

    aget-object v1, p1, v0

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v1

    aget-object v2, p1, v0

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v1, v2}, Lcom/chipsea/code/db/RoleDataDBUtil;->findRoleDataByRoleIdAndTime(ILjava/lang/String;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p2

    if-eqz p2, :cond_4f

    .line 396
    aget-object v1, p1, v0

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getId()J

    move-result-wide v1

    invoke-virtual {p2, v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setId(J)V

    .line 397
    aget-object p1, p1, v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result p1

    invoke-virtual {p2, p1}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    .line 398
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$8;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    iget-object p1, p1, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->instance:Landroid/app/Activity;

    invoke-static {p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/chipsea/code/db/RoleDataDBUtil;->modifyRoleDataByTime(Lcom/chipsea/mode/RoleDataInfo;)I

    :cond_4f
    return-void
.end method
