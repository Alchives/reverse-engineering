.class Lzrc/widget/ZrcAbsListView$PerformClick;
.super Lzrc/widget/ZrcAbsListView$WindowRunnnable;
.source "ZrcAbsListView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lzrc/widget/ZrcAbsListView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PerformClick"
.end annotation


# instance fields
.field mClickMotionPosition:I

.field final synthetic this$0:Lzrc/widget/ZrcAbsListView;


# direct methods
.method private constructor <init>(Lzrc/widget/ZrcAbsListView;)V
    .registers 3

    .line 1999
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView$PerformClick;->this$0:Lzrc/widget/ZrcAbsListView;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lzrc/widget/ZrcAbsListView$WindowRunnnable;-><init>(Lzrc/widget/ZrcAbsListView;Lzrc/widget/ZrcAbsListView$1;)V

    return-void
.end method

.method synthetic constructor <init>(Lzrc/widget/ZrcAbsListView;Lzrc/widget/ZrcAbsListView$1;)V
    .registers 3

    .line 1999
    invoke-direct {p0, p1}, Lzrc/widget/ZrcAbsListView$PerformClick;-><init>(Lzrc/widget/ZrcAbsListView;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 2004
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$PerformClick;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-boolean v0, v0, Lzrc/widget/ZrcAbsListView;->mDataChanged:Z

    if-eqz v0, :cond_7

    return-void

    .line 2007
    :cond_7
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$PerformClick;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-object v0, v0, Lzrc/widget/ZrcAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    .line 2008
    iget v1, p0, Lzrc/widget/ZrcAbsListView$PerformClick;->mClickMotionPosition:I

    if-eqz v0, :cond_39

    .line 2009
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView$PerformClick;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v2, v2, Lzrc/widget/ZrcAbsListView;->mItemCount:I

    if-lez v2, :cond_39

    const/4 v2, -0x1

    if-eq v1, v2, :cond_39

    .line 2011
    invoke-interface {v0}, Landroid/widget/ListAdapter;->getCount()I

    move-result v2

    if-ge v1, v2, :cond_39

    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView$PerformClick;->sameWindow()Z

    move-result v2

    if-eqz v2, :cond_39

    .line 2012
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView$PerformClick;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v3, v2, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    sub-int v3, v1, v3

    invoke-virtual {v2, v3}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_39

    .line 2014
    iget-object v3, p0, Lzrc/widget/ZrcAbsListView$PerformClick;->this$0:Lzrc/widget/ZrcAbsListView;

    .line 2015
    invoke-interface {v0, v1}, Landroid/widget/ListAdapter;->getItemId(I)J

    move-result-wide v4

    .line 2014
    invoke-virtual {v3, v2, v1, v4, v5}, Lzrc/widget/ZrcAbsListView;->performItemClick(Landroid/view/View;IJ)Z

    :cond_39
    return-void
.end method
