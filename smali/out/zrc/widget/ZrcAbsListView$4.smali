.class Lzrc/widget/ZrcAbsListView$4;
.super Ljava/lang/Object;
.source "ZrcAbsListView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lzrc/widget/ZrcAbsListView;->refresh()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lzrc/widget/ZrcAbsListView;


# direct methods
.method constructor <init>(Lzrc/widget/ZrcAbsListView;)V
    .registers 2

    .line 1772
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView$4;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 1775
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$4;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v0}, Lzrc/widget/ZrcAbsListView;->access$000(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/Headable;

    move-result-object v0

    if-eqz v0, :cond_8f

    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$4;->this$0:Lzrc/widget/ZrcAbsListView;

    .line 1776
    invoke-static {v0}, Lzrc/widget/ZrcAbsListView;->access$000(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/Headable;

    move-result-object v0

    invoke-interface {v0}, Lzrc/widget/Headable;->getState()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_8f

    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$4;->this$0:Lzrc/widget/ZrcAbsListView;

    .line 1777
    invoke-static {v0}, Lzrc/widget/ZrcAbsListView;->access$700(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/ZrcListView$OnStartListener;

    move-result-object v0

    if-eqz v0, :cond_8f

    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$4;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v0, v0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    const/4 v2, -0x1

    if-eq v0, v2, :cond_25

    goto :goto_8f

    .line 1781
    :cond_25
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$4;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v0, v0, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    if-nez v0, :cond_8f

    .line 1782
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$4;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v0}, Lzrc/widget/ZrcAbsListView;->access$000(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/Headable;

    move-result-object v0

    invoke-interface {v0}, Lzrc/widget/Headable;->getHeight()I

    move-result v0

    iget-object v2, p0, Lzrc/widget/ZrcAbsListView$4;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v2, v2, Lzrc/widget/ZrcAbsListView;->mFirstTopOffset:I

    add-int/2addr v0, v2

    .line 1783
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView$4;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v2}, Lzrc/widget/ZrcAbsListView;->access$800(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/ZrcAbsListView$FlingRunnable;

    move-result-object v2

    if-nez v2, :cond_4e

    .line 1784
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView$4;->this$0:Lzrc/widget/ZrcAbsListView;

    new-instance v3, Lzrc/widget/ZrcAbsListView$FlingRunnable;

    iget-object v4, p0, Lzrc/widget/ZrcAbsListView$4;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-direct {v3, v4}, Lzrc/widget/ZrcAbsListView$FlingRunnable;-><init>(Lzrc/widget/ZrcAbsListView;)V

    invoke-static {v2, v3}, Lzrc/widget/ZrcAbsListView;->access$802(Lzrc/widget/ZrcAbsListView;Lzrc/widget/ZrcAbsListView$FlingRunnable;)Lzrc/widget/ZrcAbsListView$FlingRunnable;

    .line 1786
    :cond_4e
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView$4;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v2, v1}, Lzrc/widget/ZrcAbsListView;->access$902(Lzrc/widget/ZrcAbsListView;Z)Z

    .line 1787
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView$4;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v2}, Lzrc/widget/ZrcAbsListView;->access$700(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/ZrcListView$OnStartListener;

    move-result-object v2

    invoke-interface {v2}, Lzrc/widget/ZrcListView$OnStartListener;->onStart()V

    .line 1788
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView$4;->this$0:Lzrc/widget/ZrcAbsListView;

    iput-boolean v1, v2, Lzrc/widget/ZrcAbsListView;->showHeader:Z

    .line 1789
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView$4;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v2}, Lzrc/widget/ZrcAbsListView;->access$000(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/Headable;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v2, v1, v3}, Lzrc/widget/Headable;->stateChange(ILjava/lang/String;)V

    .line 1790
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView$4;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v2}, Lzrc/widget/ZrcAbsListView;->access$800(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/ZrcAbsListView$FlingRunnable;

    move-result-object v2

    iget-object v3, p0, Lzrc/widget/ZrcAbsListView$4;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v3, v3, Lzrc/widget/ZrcAbsListView;->mFirstTop:I

    sub-int/2addr v3, v0

    iget-object v4, p0, Lzrc/widget/ZrcAbsListView$4;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v4, v4, Lzrc/widget/ZrcAbsListView;->mFirstTop:I

    sub-int/2addr v0, v4

    .line 1793
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    int-to-float v0, v0

    iget-object v4, p0, Lzrc/widget/ZrcAbsListView$4;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v4, v4, Lzrc/widget/ZrcAbsListView;->mDensity:F

    div-float/2addr v0, v4

    float-to-int v0, v0

    add-int/lit8 v0, v0, 0x32

    .line 1791
    invoke-virtual {v2, v3, v0, v1}, Lzrc/widget/ZrcAbsListView$FlingRunnable;->startScroll(IIZ)V

    .line 1795
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$4;->this$0:Lzrc/widget/ZrcAbsListView;

    const/4 v1, 0x5

    iput v1, v0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    :cond_8f
    :goto_8f
    return-void
.end method
