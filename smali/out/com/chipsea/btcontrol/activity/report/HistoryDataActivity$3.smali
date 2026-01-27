.class Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$3;
.super Ljava/lang/Object;
.source "HistoryDataActivity.java"

# interfaces
.implements Lcom/chipsea/view/complexlistview/LRecyclerView$OnLReclerLoad;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;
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

    .line 171
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$3;->this$0:Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadMore()V
    .registers 2

    .line 174
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$3;->this$0:Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->access$400(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)V

    return-void
.end method
