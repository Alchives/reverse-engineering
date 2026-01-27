.class Lzrc/widget/ZrcAbsListView$CheckForLongPress;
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
    name = "CheckForLongPress"
.end annotation


# instance fields
.field final synthetic this$0:Lzrc/widget/ZrcAbsListView;


# direct methods
.method private constructor <init>(Lzrc/widget/ZrcAbsListView;)V
    .registers 3

    .line 2067
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView$CheckForLongPress;->this$0:Lzrc/widget/ZrcAbsListView;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lzrc/widget/ZrcAbsListView$WindowRunnnable;-><init>(Lzrc/widget/ZrcAbsListView;Lzrc/widget/ZrcAbsListView$1;)V

    return-void
.end method

.method synthetic constructor <init>(Lzrc/widget/ZrcAbsListView;Lzrc/widget/ZrcAbsListView$1;)V
    .registers 3

    .line 2067
    invoke-direct {p0, p1}, Lzrc/widget/ZrcAbsListView$CheckForLongPress;-><init>(Lzrc/widget/ZrcAbsListView;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 2070
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$CheckForLongPress;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v0, v0, Lzrc/widget/ZrcAbsListView;->mMotionPosition:I

    .line 2071
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$CheckForLongPress;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v2, v1, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    sub-int/2addr v0, v2

    invoke-virtual {v1, v0}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_49

    .line 2073
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$CheckForLongPress;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v1, v1, Lzrc/widget/ZrcAbsListView;->mMotionPosition:I

    .line 2074
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView$CheckForLongPress;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-object v2, v2, Lzrc/widget/ZrcAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    iget-object v3, p0, Lzrc/widget/ZrcAbsListView$CheckForLongPress;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v3, v3, Lzrc/widget/ZrcAbsListView;->mMotionPosition:I

    invoke-interface {v2, v3}, Landroid/widget/ListAdapter;->getItemId(I)J

    move-result-wide v2

    .line 2077
    invoke-virtual {p0}, Lzrc/widget/ZrcAbsListView$CheckForLongPress;->sameWindow()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_33

    iget-object v4, p0, Lzrc/widget/ZrcAbsListView$CheckForLongPress;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-boolean v4, v4, Lzrc/widget/ZrcAbsListView;->mDataChanged:Z

    if-nez v4, :cond_33

    .line 2078
    iget-object v4, p0, Lzrc/widget/ZrcAbsListView$CheckForLongPress;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-virtual {v4, v0, v1, v2, v3}, Lzrc/widget/ZrcAbsListView;->performLongPress(Landroid/view/View;IJ)Z

    move-result v1

    goto :goto_34

    :cond_33
    const/4 v1, 0x0

    :goto_34
    if-eqz v1, :cond_44

    .line 2082
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$CheckForLongPress;->this$0:Lzrc/widget/ZrcAbsListView;

    const/4 v2, -0x1

    iput v2, v1, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    .line 2083
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$CheckForLongPress;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-virtual {v1, v5}, Lzrc/widget/ZrcAbsListView;->setPressed(Z)V

    .line 2084
    invoke-virtual {v0, v5}, Landroid/view/View;->setPressed(Z)V

    goto :goto_49

    .line 2086
    :cond_44
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$CheckForLongPress;->this$0:Lzrc/widget/ZrcAbsListView;

    const/4 v1, 0x2

    iput v1, v0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    :cond_49
    :goto_49
    return-void
.end method
