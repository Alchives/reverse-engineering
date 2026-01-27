.class Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$DetailOnPageChangeListener;
.super Ljava/lang/Object;
.source "ReportDetailActivity.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DetailOnPageChangeListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;)V
    .registers 2

    .line 389
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$DetailOnPageChangeListener;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .registers 2

    return-void
.end method

.method public onPageScrolled(IFI)V
    .registers 4

    return-void
.end method

.method public onPageSelected(I)V
    .registers 3

    .line 403
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$DetailOnPageChangeListener;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;

    invoke-static {v0, p1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->access$202(Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;I)I

    .line 404
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$DetailOnPageChangeListener;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->access$300(Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;)V

    return-void
.end method
