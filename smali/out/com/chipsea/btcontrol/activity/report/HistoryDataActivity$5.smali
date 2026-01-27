.class Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$5;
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

    .line 375
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$5;->this$0:Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 378
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$5;->this$0:Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->access$500(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)Lcom/chipsea/view/dialog/STWeightSelectDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->getStValue()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$5;->this$0:Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->access$500(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)Lcom/chipsea/view/dialog/STWeightSelectDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->getLbValue()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 379
    invoke-static {p1}, Lcom/chipsea/btlib/util/WeightUnitUtil;->ST2KG(Ljava/lang/String;)F

    move-result v0

    .line 380
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$5;->this$0:Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;

    const/16 v2, 0x19

    invoke-static {v1, v0, p1, v2}, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->access$600(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;FLjava/lang/String;B)V

    return-void
.end method
