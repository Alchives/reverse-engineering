.class Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$2;
.super Ljava/lang/Object;
.source "HistoryDataActivity.java"

# interfaces
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->requestHttps(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)V
    .registers 2

    .line 140
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$2;->this$0:Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    .line 165
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$2;->this$0:Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->access$002(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;Z)Z

    .line 166
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$2;->this$0:Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->access$100(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)Lcom/chipsea/view/complexlistview/LRecyclerView;

    move-result-object p1

    const/16 p2, 0x3ec

    invoke-virtual {p1, p2}, Lcom/chipsea/view/complexlistview/LRecyclerView;->setLoadState(I)V

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 11

    .line 143
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$2;->this$0:Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->access$002(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;Z)Z

    const/16 v0, 0x3eb

    if-nez p1, :cond_14

    .line 145
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$2;->this$0:Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->access$100(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)Lcom/chipsea/view/complexlistview/LRecyclerView;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/chipsea/view/complexlistview/LRecyclerView;->setLoadState(I)V

    return-void

    .line 148
    :cond_14
    invoke-static {}, Lcom/chipsea/mode/json/JsonAccountProfileInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object v2

    if-ne p2, v2, :cond_79

    .line 149
    invoke-static {p1}, Lcom/chipsea/mode/json/JsonAccountProfileInfo;->gson(Ljava/lang/Object;)Lcom/chipsea/mode/json/JsonAccountProfileInfo;

    move-result-object p1

    .line 150
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonAccountProfileInfo;->getMdata()Ljava/util/ArrayList;

    move-result-object p1

    .line 151
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-gtz p2, :cond_32

    .line 152
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$2;->this$0:Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->access$100(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)Lcom/chipsea/view/complexlistview/LRecyclerView;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/chipsea/view/complexlistview/LRecyclerView;->setLoadState(I)V

    return-void

    .line 155
    :cond_32
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$2;->this$0:Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;

    invoke-static {p2}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->access$100(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)Lcom/chipsea/view/complexlistview/LRecyclerView;

    move-result-object p2

    const/16 v0, 0x3ea

    invoke-virtual {p2, v0}, Lcom/chipsea/view/complexlistview/LRecyclerView;->setLoadState(I)V

    .line 156
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$2;->this$0:Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;

    invoke-static {p2}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->access$200(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    move-result-object p2

    invoke-virtual {p2, p1, v1}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->setData(Ljava/util/List;Z)V

    .line 157
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p2}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object p2

    .line 158
    new-instance v2, Lcom/chipsea/code/business/JsonBusiness;

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$2;->this$0:Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;

    invoke-direct {v2, v0}, Lcom/chipsea/code/business/JsonBusiness;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$2;->this$0:Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->access$300(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v0

    int-to-long v3, v0

    invoke-static {p2}, Lcom/chipsea/code/util/TimeUtil;->getTimestamp(Ljava/lang/String;)J

    move-result-wide v6

    move-object v5, p1

    invoke-virtual/range {v2 .. v7}, Lcom/chipsea/code/business/JsonBusiness;->onSyncRoleDataInfo(JLjava/util/ArrayList;J)V

    .line 159
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$2;->this$0:Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;

    invoke-static {p2}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/chipsea/code/engine/DataEngine;->parseRoleData(Ljava/util/List;)V

    :cond_79
    return-void
.end method
