.class Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$6;
.super Ljava/lang/Object;
.source "HistoryDataActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->showWeightAddDialog()V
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

    .line 386
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$6;->this$0:Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 389
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$6;->this$0:Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->access$700(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)Lcom/chipsea/view/dialog/WeightAddDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/WeightAddDialog;->getValue()F

    move-result v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$6;->this$0:Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;

    invoke-static {v1}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->access$700(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)Lcom/chipsea/view/dialog/WeightAddDialog;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/view/dialog/WeightAddDialog;->getScaleValue()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$6;->this$0:Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;

    invoke-static {v2}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->access$700(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)Lcom/chipsea/view/dialog/WeightAddDialog;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/view/dialog/WeightAddDialog;->getScaleProperty()B

    move-result v2

    invoke-static {p1, v0, v1, v2}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->access$600(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;FLjava/lang/String;B)V

    return-void
.end method
