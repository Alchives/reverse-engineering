.class Lcom/chipsea/btcontrol/activity/report/ReportActivity$1;
.super Ljava/lang/Object;
.source "ReportActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/activity/report/ReportActivity;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/activity/report/ReportActivity;)V
    .registers 2

    .line 137
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    const-wide/16 p1, 0x7d0

    .line 140
    invoke-static {p1, p2}, Lcom/chipsea/code/util/ScreenUtils;->isFastClick(J)Z

    move-result p1

    if-eqz p1, :cond_9

    return-void

    .line 143
    :cond_9
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    const-class p4, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;

    invoke-direct {p1, p2, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 144
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    .line 145
    iget-object p4, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    invoke-static {p4}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->access$100(Lcom/chipsea/btcontrol/activity/report/ReportActivity;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p4

    const-string p5, "roledata"

    invoke-virtual {p2, p5, p4}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    const-string p4, "position"

    .line 146
    invoke-virtual {p2, p4, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 147
    sget-object p3, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->TAG:Ljava/lang/String;

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    .line 148
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    invoke-virtual {p2, p1}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->startActivity(Landroid/content/Intent;)V

    .line 149
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    sget p2, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget p3, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {p1, p2, p3}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->overridePendingTransition(II)V

    return-void
.end method
