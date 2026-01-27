.class Lcom/chipsea/btcontrol/activity/report/ReportActivity$3;
.super Ljava/lang/Object;
.source "ReportActivity.java"

# interfaces
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/activity/report/ReportActivity;->onDataLast()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

.field private tmpstart:J


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/activity/report/ReportActivity;)V
    .registers 4

    .line 266
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$3;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 267
    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->access$200(Lcom/chipsea/btcontrol/activity/report/ReportActivity;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$3;->tmpstart:J

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    .line 293
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$3;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->access$302(Lcom/chipsea/btcontrol/activity/report/ReportActivity;Z)Z

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 11

    .line 271
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$3;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->access$302(Lcom/chipsea/btcontrol/activity/report/ReportActivity;Z)Z

    .line 272
    invoke-static {}, Lcom/chipsea/mode/json/JsonAccountProfileInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    if-eq p2, v0, :cond_d

    return-void

    :cond_d
    if-eqz p1, :cond_8a

    .line 275
    new-instance p2, Lcom/google/gson/Gson;

    invoke-direct {p2}, Lcom/google/gson/Gson;-><init>()V

    .line 276
    invoke-virtual {p2, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-class v0, Lcom/chipsea/mode/json/JsonAccountProfileInfo;

    invoke-virtual {p2, p1, v0}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/json/JsonAccountProfileInfo;

    .line 277
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonAccountProfileInfo;->getMdata()Ljava/util/ArrayList;

    move-result-object p1

    if-eqz p1, :cond_82

    .line 278
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_82

    .line 279
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$3;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RoleDataInfo;

    invoke-static {p2, v0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->access$102(Lcom/chipsea/btcontrol/activity/report/ReportActivity;Lcom/chipsea/mode/RoleDataInfo;)Lcom/chipsea/mode/RoleDataInfo;

    .line 280
    new-instance v2, Lcom/chipsea/code/business/JsonBusiness;

    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$3;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    invoke-direct {v2, p2}, Lcom/chipsea/code/business/JsonBusiness;-><init>(Landroid/content/Context;)V

    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$3;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    invoke-static {p2}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->access$100(Lcom/chipsea/btcontrol/activity/report/ReportActivity;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result p2

    int-to-long v3, p2

    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$3;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    invoke-static {p2}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->access$200(Lcom/chipsea/btcontrol/activity/report/ReportActivity;)J

    move-result-wide v6

    move-object v5, p1

    invoke-virtual/range {v2 .. v7}, Lcom/chipsea/code/business/JsonBusiness;->onSyncRoleDataInfo(JLjava/util/ArrayList;J)V

    .line 281
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$3;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    invoke-static {p2}, Lcom/chipsea/code/business/SyncBusiness;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/business/SyncBusiness;

    move-result-object p2

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$3;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->getRoles()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->getTimestamp(Ljava/lang/String;)J

    move-result-wide v1

    iget-wide v3, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$3;->tmpstart:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p2, v0, v1, v2, p1}, Lcom/chipsea/code/business/SyncBusiness;->syncRoleData(Ljava/util/List;JLjava/lang/Long;)V

    .line 282
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$3;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->access$400(Lcom/chipsea/btcontrol/activity/report/ReportActivity;)V

    goto :goto_91

    .line 284
    :cond_82
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$3;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    sget p2, Lcom/leaone/btcontrol/main/R$string;->reportLastData:I

    invoke-virtual {p1, p2}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->showToast(I)V

    goto :goto_91

    .line 287
    :cond_8a
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$3;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    sget p2, Lcom/leaone/btcontrol/main/R$string;->reportLastData:I

    invoke-virtual {p1, p2}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->showToast(I)V

    :goto_91
    return-void
.end method
