.class Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$5;
.super Ljava/lang/Object;
.source "WeightMatchingActivity.java"

# interfaces
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;)V
    .registers 2

    .line 188
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$5;->this$0:Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;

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

    .line 192
    :cond_3
    new-instance p2, Lcom/google/gson/Gson;

    invoke-direct {p2}, Lcom/google/gson/Gson;-><init>()V

    .line 193
    invoke-virtual {p2, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 194
    const-class v0, [Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p2, p1, v0}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/chipsea/mode/RoleDataInfo;

    const/4 p2, 0x0

    .line 195
    :goto_15
    array-length v0, p1

    if-ge p2, v0, :cond_74

    .line 196
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$5;->this$0:Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->access$300(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RoleDataInfo;

    aget-object v1, p1, p2

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getId()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setId(J)V

    .line 197
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$5;->this$0:Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->access$300(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RoleDataInfo;

    aget-object v1, p1, p2

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    .line 198
    aget-object v0, p1, p2

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    .line 199
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$5;->this$0:Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->access$300(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RoleDataInfo;

    aget-object v1, p1, p2

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    .line 200
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$5;->this$0:Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;

    invoke-static {v0}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$5;->this$0:Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;

    invoke-static {v1}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->access$300(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0, v1}, Lcom/chipsea/code/db/RoleDataDBUtil;->modifyRoleDataByTime(Lcom/chipsea/mode/RoleDataInfo;)I

    add-int/lit8 p2, p2, 0x1

    goto :goto_15

    :cond_74
    return-void
.end method
