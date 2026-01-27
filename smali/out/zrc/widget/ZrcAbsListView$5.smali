.class Lzrc/widget/ZrcAbsListView$5;
.super Ljava/lang/Object;
.source "ZrcAbsListView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lzrc/widget/ZrcAbsListView;->setRefreshDone(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lzrc/widget/ZrcAbsListView;

.field final synthetic val$zrcHeader:Lzrc/widget/Headable;


# direct methods
.method constructor <init>(Lzrc/widget/ZrcAbsListView;Lzrc/widget/Headable;)V
    .registers 3

    .line 1850
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView$5;->this$0:Lzrc/widget/ZrcAbsListView;

    iput-object p2, p0, Lzrc/widget/ZrcAbsListView$5;->val$zrcHeader:Lzrc/widget/Headable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1853
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$5;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v0}, Lzrc/widget/ZrcAbsListView;->access$800(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/ZrcAbsListView$FlingRunnable;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    if-eqz v0, :cond_2c

    .line 1857
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$5;->this$0:Lzrc/widget/ZrcAbsListView;

    const/4 v3, 0x0

    iput-boolean v3, v0, Lzrc/widget/ZrcAbsListView;->showHeader:Z

    .line 1858
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$5;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v0}, Lzrc/widget/ZrcAbsListView;->access$800(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/ZrcAbsListView$FlingRunnable;

    move-result-object v0

    invoke-virtual {v0}, Lzrc/widget/ZrcAbsListView$FlingRunnable;->scrollToAdjustViewsUpOrDown()Z

    move-result v0

    if-nez v0, :cond_22

    .line 1860
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$5;->val$zrcHeader:Lzrc/widget/Headable;

    const/4 v1, 0x0

    invoke-interface {v0, v3, v1}, Lzrc/widget/Headable;->stateChange(ILjava/lang/String;)V

    goto :goto_35

    .line 1862
    :cond_22
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$5;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v0}, Lzrc/widget/ZrcAbsListView;->access$1000(Lzrc/widget/ZrcAbsListView;)Ljava/lang/Runnable;

    move-result-object v3

    invoke-virtual {v0, v3, v1, v2}, Lzrc/widget/ZrcAbsListView;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_35

    .line 1865
    :cond_2c
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$5;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v0}, Lzrc/widget/ZrcAbsListView;->access$1000(Lzrc/widget/ZrcAbsListView;)Ljava/lang/Runnable;

    move-result-object v3

    invoke-virtual {v0, v3, v1, v2}, Lzrc/widget/ZrcAbsListView;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_35
    return-void
.end method
