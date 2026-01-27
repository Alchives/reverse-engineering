.class Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$1;
.super Ljava/lang/Object;
.source "ReportDetailActivity.java"

# interfaces
.implements Lcom/chipsea/view/SildingFinishLayout$OnSildingFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;)V
    .registers 2

    .line 120
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSildingFinish()V
    .registers 2

    .line 123
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->finish()V

    return-void
.end method
