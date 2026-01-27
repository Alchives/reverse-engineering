.class Lzrc/widget/ZrcAbsListView$3;
.super Ljava/lang/Object;
.source "ZrcAbsListView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lzrc/widget/ZrcAbsListView;->clearScrollingCache()V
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

    .line 1392
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView$3;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1395
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$3;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-boolean v0, v0, Lzrc/widget/ZrcAbsListView;->mCachingStarted:Z

    if-eqz v0, :cond_2e

    .line 1396
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$3;->this$0:Lzrc/widget/ZrcAbsListView;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lzrc/widget/ZrcAbsListView;->mCachingActive:Z

    iput-boolean v1, v0, Lzrc/widget/ZrcAbsListView;->mCachingStarted:Z

    .line 1397
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$3;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v0, v1}, Lzrc/widget/ZrcAbsListView;->access$400(Lzrc/widget/ZrcAbsListView;Z)V

    .line 1398
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$3;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-virtual {v0}, Lzrc/widget/ZrcAbsListView;->getPersistentDrawingCache()I

    move-result v0

    and-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_21

    .line 1399
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$3;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v0, v1}, Lzrc/widget/ZrcAbsListView;->access$500(Lzrc/widget/ZrcAbsListView;Z)V

    .line 1401
    :cond_21
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$3;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-virtual {v0}, Lzrc/widget/ZrcAbsListView;->isAlwaysDrawnWithCacheEnabled()Z

    move-result v0

    if-nez v0, :cond_2e

    .line 1402
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$3;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-virtual {v0}, Lzrc/widget/ZrcAbsListView;->invalidate()V

    :cond_2e
    return-void
.end method
