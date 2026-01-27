.class Lcom/chipsea/btcontrol/activity/report/ReportActivity$2;
.super Ljava/lang/Object;
.source "ReportActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/activity/report/ReportActivity;->onClick(Landroid/view/View;)V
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

    .line 247
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$2;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 250
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 251
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$2;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->access$100(Lcom/chipsea/btcontrol/activity/report/ReportActivity;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v0

    const-string v1, "DynamicFragment"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 252
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$2;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    const/4 v1, -0x1

    invoke-virtual {v0, v1, p1}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->setResult(ILandroid/content/Intent;)V

    .line 253
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$2;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->finish()V

    return-void
.end method
