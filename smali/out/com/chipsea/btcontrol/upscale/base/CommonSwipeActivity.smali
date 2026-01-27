.class public Lcom/chipsea/btcontrol/upscale/base/CommonSwipeActivity;
.super Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;
.source "CommonSwipeActivity.java"


# instance fields
.field contentLayout:Landroid/widget/LinearLayout;

.field swipe:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;-><init>()V

    return-void
.end method

.method private initView()V
    .registers 2

    .line 28
    sget v0, Lcom/leaone/btcontrol/main/R$id;->swipe:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/base/CommonSwipeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/base/CommonSwipeActivity;->swipe:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    .line 29
    sget v0, Lcom/leaone/btcontrol/main/R$id;->contentLayout:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/base/CommonSwipeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/base/CommonSwipeActivity;->contentLayout:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public dissmisSwipe()V
    .registers 3

    .line 35
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/base/CommonSwipeActivity;->swipe:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 36
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/base/CommonSwipeActivity;->swipe:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setEnabled(Z)V

    return-void
.end method

.method public judgeNetWork()Z
    .registers 2

    .line 43
    invoke-static {p0}, Lcom/chipsea/code/util/NetWorkUtil;->judgeNetWork(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 23
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;->onCreate(Landroid/os/Bundle;)V

    .line 24
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_common_swipe:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/upscale/base/CommonSwipeActivity;->setContentView(I)V

    .line 25
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/base/CommonSwipeActivity;->initView()V

    return-void
.end method

.method protected setContentSubView(I)V
    .registers 5

    .line 39
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/base/CommonSwipeActivity;->contentLayout:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 40
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/base/CommonSwipeActivity;->contentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method public showSwipe()V
    .registers 3

    .line 32
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/base/CommonSwipeActivity;->swipe:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    return-void
.end method
