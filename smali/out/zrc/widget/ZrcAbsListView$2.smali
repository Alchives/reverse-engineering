.class Lzrc/widget/ZrcAbsListView$2;
.super Ljava/lang/Object;
.source "ZrcAbsListView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lzrc/widget/ZrcAbsListView;->onTouchUp(Landroid/view/MotionEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lzrc/widget/ZrcAbsListView;

.field final synthetic val$child:Landroid/view/View;

.field final synthetic val$performClick:Lzrc/widget/ZrcAbsListView$PerformClick;


# direct methods
.method constructor <init>(Lzrc/widget/ZrcAbsListView;Landroid/view/View;Lzrc/widget/ZrcAbsListView$PerformClick;)V
    .registers 4

    .line 1077
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView$2;->this$0:Lzrc/widget/ZrcAbsListView;

    iput-object p2, p0, Lzrc/widget/ZrcAbsListView$2;->val$child:Landroid/view/View;

    iput-object p3, p0, Lzrc/widget/ZrcAbsListView$2;->val$performClick:Lzrc/widget/ZrcAbsListView$PerformClick;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1080
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$2;->this$0:Lzrc/widget/ZrcAbsListView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lzrc/widget/ZrcAbsListView;->access$302(Lzrc/widget/ZrcAbsListView;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    .line 1081
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$2;->this$0:Lzrc/widget/ZrcAbsListView;

    const/4 v1, -0x1

    iput v1, v0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    .line 1082
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$2;->val$child:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setPressed(Z)V

    .line 1083
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$2;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-virtual {v0, v1}, Lzrc/widget/ZrcAbsListView;->setPressed(Z)V

    .line 1084
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$2;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-virtual {v0}, Lzrc/widget/ZrcAbsListView;->invalidate()V

    .line 1085
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$2;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-boolean v0, v0, Lzrc/widget/ZrcAbsListView;->mDataChanged:Z

    if-nez v0, :cond_2c

    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$2;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-boolean v0, v0, Lzrc/widget/ZrcAbsListView;->mIsAttached:Z

    if-eqz v0, :cond_2c

    .line 1086
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$2;->val$performClick:Lzrc/widget/ZrcAbsListView$PerformClick;

    invoke-virtual {v0}, Lzrc/widget/ZrcAbsListView$PerformClick;->run()V

    :cond_2c
    return-void
.end method
