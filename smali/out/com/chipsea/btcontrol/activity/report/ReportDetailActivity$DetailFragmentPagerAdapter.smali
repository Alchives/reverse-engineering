.class Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$DetailFragmentPagerAdapter;
.super Landroidx/fragment/app/FragmentPagerAdapter;
.source "ReportDetailActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DetailFragmentPagerAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;


# direct methods
.method public constructor <init>(Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;Landroidx/fragment/app/FragmentManager;)V
    .registers 3

    .line 374
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$DetailFragmentPagerAdapter;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;

    .line 375
    invoke-direct {p0, p2}, Landroidx/fragment/app/FragmentPagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 2

    .line 380
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$DetailFragmentPagerAdapter;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->access$100(Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Landroidx/fragment/app/Fragment;
    .registers 3

    .line 385
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$DetailFragmentPagerAdapter;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->access$100(Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/fragment/app/Fragment;

    return-object p1
.end method
