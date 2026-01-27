.class Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$2;
.super Ljava/lang/Object;
.source "WeightMatchingActivity.java"

# interfaces
.implements Landroid/os/Handler$Callback;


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

    .line 96
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$2;->this$0:Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .registers 3

    .line 99
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$2;->this$0:Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->access$000(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;)Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;

    move-result-object p1

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$2;->this$0:Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->access$100(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->setData(Ljava/util/ArrayList;)V

    const/4 p1, 0x1

    return p1
.end method
