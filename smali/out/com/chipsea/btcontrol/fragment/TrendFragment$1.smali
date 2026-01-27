.class Lcom/chipsea/btcontrol/fragment/TrendFragment$1;
.super Ljava/lang/Object;
.source "TrendFragment.java"

# interfaces
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/fragment/TrendFragment;->getProfile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field roleId:I

.field final synthetic this$0:Lcom/chipsea/btcontrol/fragment/TrendFragment;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/fragment/TrendFragment;)V
    .registers 2

    .line 333
    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/TrendFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 334
    invoke-static {p1}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->access$100(Lcom/chipsea/btcontrol/fragment/TrendFragment;)Lcom/chipsea/mode/RoleInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result p1

    iput p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment$1;->roleId:I

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 10

    if-nez p1, :cond_3

    return-void

    .line 341
    :cond_3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 342
    invoke-static {}, Lcom/chipsea/mode/json/JsonRoleDataDayInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    const-string v2, "yyyy-MM-dd"

    const-string v3, "yyyyMMdd"

    if-ne p2, v1, :cond_66

    .line 343
    invoke-static {p1}, Lcom/chipsea/mode/json/JsonRoleDataDayInfo;->gson(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    .line 344
    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    if-nez v1, :cond_1d

    return-void

    .line 347
    :cond_1d
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/TrendFragment;

    invoke-virtual {v1}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/chipsea/code/db/RoleDataDayDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDayDBUtil;

    move-result-object v1

    .line 348
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 349
    :goto_2f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c0

    .line 350
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 351
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5, v3, v2}, Lcom/chipsea/code/util/TimeUtil;->dateFormatChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 352
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/mode/RoleDataInfo;

    .line 353
    iget v6, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment$1;->roleId:I

    invoke-virtual {v4, v6}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    .line 354
    invoke-virtual {v4, v5}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    .line 355
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 356
    iget v6, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment$1;->roleId:I

    invoke-virtual {v1, v5, v6}, Lcom/chipsea/code/db/RoleDataDayDBUtil;->findRoleDataDay(Ljava/lang/String;I)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v5

    if-nez v5, :cond_62

    .line 358
    invoke-virtual {v1, v4}, Lcom/chipsea/code/db/RoleDataDayDBUtil;->createRoleDataDay(Lcom/chipsea/mode/RoleDataInfo;)J

    goto :goto_2f

    .line 360
    :cond_62
    invoke-virtual {v1, v4}, Lcom/chipsea/code/db/RoleDataDayDBUtil;->modifyRoleDataDay(Lcom/chipsea/mode/RoleDataInfo;)I

    goto :goto_2f

    .line 363
    :cond_66
    invoke-static {}, Lcom/chipsea/mode/json/JsonRoleDataWeekInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    if-ne p2, v1, :cond_c0

    .line 364
    invoke-static {p1}, Lcom/chipsea/mode/json/JsonRoleDataWeekInfo;->gson(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    .line 365
    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    if-nez v1, :cond_77

    return-void

    .line 368
    :cond_77
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/TrendFragment;

    invoke-virtual {v1}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataWeekDBUtil;

    move-result-object v1

    .line 369
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 370
    :goto_89
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c0

    .line 371
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 372
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5, v3, v2}, Lcom/chipsea/code/util/TimeUtil;->dateFormatChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 373
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/mode/RoleDataInfo;

    .line 374
    iget v6, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment$1;->roleId:I

    invoke-virtual {v4, v6}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    .line 375
    invoke-virtual {v4, v5}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    .line 376
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 377
    iget v6, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment$1;->roleId:I

    invoke-virtual {v1, v5, v6}, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->findRoleDataWeekByTimeAndRoleId(Ljava/lang/String;I)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v5

    if-nez v5, :cond_bc

    .line 378
    invoke-virtual {v1, v4}, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->createRoleDataWeek(Lcom/chipsea/mode/RoleDataInfo;)J

    goto :goto_89

    .line 380
    :cond_bc
    invoke-virtual {v1, v4}, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->modifyRoleDataWeek(Lcom/chipsea/mode/RoleDataInfo;)I

    goto :goto_89

    .line 384
    :cond_c0
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/TrendFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->access$200(Lcom/chipsea/btcontrol/fragment/TrendFragment;)Ljava/util/Map;

    move-result-object p1

    if-nez p1, :cond_c9

    return-void

    .line 387
    :cond_c9
    invoke-static {}, Lcom/chipsea/mode/json/JsonRoleDataDayInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object p1

    const/4 v1, 0x2

    const-string v2, ""

    if-ne p2, p1, :cond_14d

    .line 388
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/TrendFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->access$300(Lcom/chipsea/btcontrol/fragment/TrendFragment;)I

    move-result p1

    if-nez p1, :cond_113

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 p2, 0x7

    if-gt p1, p2, :cond_113

    .line 389
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/TrendFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->access$400(Lcom/chipsea/btcontrol/fragment/TrendFragment;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p1

    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/TrendFragment;

    invoke-static {p2}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->access$200(Lcom/chipsea/btcontrol/fragment/TrendFragment;)Ljava/util/Map;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment$1;->roleId:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map;

    const-string v1, "0"

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map;

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1, v0}, Lcom/chipsea/code/engine/DataEngine;->findRoleDataWithArgs(Ljava/util/Map;ILjava/util/ArrayList;)V

    goto :goto_183

    .line 390
    :cond_113
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/TrendFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->access$300(Lcom/chipsea/btcontrol/fragment/TrendFragment;)I

    move-result p1

    if-eq p1, v1, :cond_183

    .line 391
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/TrendFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->access$400(Lcom/chipsea/btcontrol/fragment/TrendFragment;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p1

    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/TrendFragment;

    invoke-static {p2}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->access$200(Lcom/chipsea/btcontrol/fragment/TrendFragment;)Ljava/util/Map;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment$1;->roleId:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map;

    const-string v1, "1"

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map;

    const/4 v1, 0x1

    invoke-virtual {p1, p2, v1, v0}, Lcom/chipsea/code/engine/DataEngine;->findRoleDataWithArgs(Ljava/util/Map;ILjava/util/ArrayList;)V

    goto :goto_183

    .line 393
    :cond_14d
    invoke-static {}, Lcom/chipsea/mode/json/JsonRoleDataWeekInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object p1

    if-ne p2, p1, :cond_183

    .line 394
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/TrendFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->access$400(Lcom/chipsea/btcontrol/fragment/TrendFragment;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p1

    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/TrendFragment;

    invoke-static {p2}, Lcom/chipsea/btcontrol/fragment/TrendFragment;->access$200(Lcom/chipsea/btcontrol/fragment/TrendFragment;)Ljava/util/Map;

    move-result-object p2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment$1;->roleId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map;

    const-string v2, "2"

    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map;

    invoke-virtual {p1, p2, v1, v0}, Lcom/chipsea/code/engine/DataEngine;->findRoleDataWithArgs(Ljava/util/Map;ILjava/util/ArrayList;)V

    :cond_183
    :goto_183
    return-void
.end method
