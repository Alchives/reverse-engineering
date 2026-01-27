.class Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$3;
.super Ljava/lang/Object;
.source "WeightMatchingActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->initAdapter()V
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

    .line 105
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$3;->this$0:Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 108
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$3;->this$0:Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;

    invoke-static {v0}, Lcom/chipsea/code/db/WeightTmpDB;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/WeightTmpDB;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$3;->this$0:Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;

    invoke-static {v2}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/code/util/PrefsUtil;->getAccountInfo()Lcom/chipsea/mode/AccountInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/code/db/WeightTmpDB;->findALL(I)Ljava/util/ArrayList;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->access$102(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 109
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$3;->this$0:Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->access$200(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;)Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method
