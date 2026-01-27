.class final Lzrc/widget/ZrcAbsListView$CheckForTap;
.super Ljava/lang/Object;
.source "ZrcAbsListView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lzrc/widget/ZrcAbsListView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "CheckForTap"
.end annotation


# instance fields
.field final synthetic this$0:Lzrc/widget/ZrcAbsListView;


# direct methods
.method constructor <init>(Lzrc/widget/ZrcAbsListView;)V
    .registers 2

    .line 2021
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView$CheckForTap;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 2024
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$CheckForTap;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v0, v0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    if-nez v0, :cond_9f

    .line 2025
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$CheckForTap;->this$0:Lzrc/widget/ZrcAbsListView;

    const/4 v1, 0x1

    iput v1, v0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    .line 2026
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$CheckForTap;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v2, v0, Lzrc/widget/ZrcAbsListView;->mMotionPosition:I

    iget-object v3, p0, Lzrc/widget/ZrcAbsListView$CheckForTap;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v3, v3, Lzrc/widget/ZrcAbsListView;->mFirstPosition:I

    sub-int/2addr v2, v3

    invoke-virtual {v0, v2}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_9f

    .line 2027
    invoke-virtual {v0}, Landroid/view/View;->hasFocusable()Z

    move-result v2

    if-nez v2, :cond_9f

    .line 2028
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView$CheckForTap;->this$0:Lzrc/widget/ZrcAbsListView;

    const/4 v3, 0x0

    iput v3, v2, Lzrc/widget/ZrcAbsListView;->mLayoutMode:I

    .line 2029
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView$CheckForTap;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-boolean v2, v2, Lzrc/widget/ZrcAbsListView;->mDataChanged:Z

    const/4 v3, 0x2

    if-nez v2, :cond_9b

    .line 2030
    invoke-virtual {v0, v1}, Landroid/view/View;->setPressed(Z)V

    .line 2031
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView$CheckForTap;->this$0:Lzrc/widget/ZrcAbsListView;

    iget v4, v2, Lzrc/widget/ZrcAbsListView;->mMotionPosition:I

    invoke-virtual {v2, v4, v0}, Lzrc/widget/ZrcAbsListView;->positionSelector(ILandroid/view/View;)V

    .line 2032
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$CheckForTap;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-virtual {v0, v1}, Lzrc/widget/ZrcAbsListView;->setPressed(Z)V

    .line 2033
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$CheckForTap;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-virtual {v0}, Lzrc/widget/ZrcAbsListView;->refreshDrawableState()V

    .line 2035
    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result v0

    .line 2036
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$CheckForTap;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-virtual {v1}, Lzrc/widget/ZrcAbsListView;->isLongClickable()Z

    move-result v1

    .line 2037
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView$CheckForTap;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-object v2, v2, Lzrc/widget/ZrcAbsListView;->mSelector:Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_6b

    .line 2038
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView$CheckForTap;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-object v2, v2, Lzrc/widget/ZrcAbsListView;->mSelector:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-eqz v2, :cond_6b

    .line 2039
    instance-of v4, v2, Landroid/graphics/drawable/TransitionDrawable;

    if-eqz v4, :cond_6b

    if-eqz v1, :cond_66

    .line 2041
    check-cast v2, Landroid/graphics/drawable/TransitionDrawable;

    .line 2042
    invoke-virtual {v2, v0}, Landroid/graphics/drawable/TransitionDrawable;->startTransition(I)V

    goto :goto_6b

    .line 2044
    :cond_66
    check-cast v2, Landroid/graphics/drawable/TransitionDrawable;

    invoke-virtual {v2}, Landroid/graphics/drawable/TransitionDrawable;->resetTransition()V

    :cond_6b
    :goto_6b
    if-eqz v1, :cond_96

    .line 2049
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$CheckForTap;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v1}, Lzrc/widget/ZrcAbsListView;->access$1600(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/ZrcAbsListView$CheckForLongPress;

    move-result-object v1

    if-nez v1, :cond_82

    .line 2050
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$CheckForTap;->this$0:Lzrc/widget/ZrcAbsListView;

    new-instance v2, Lzrc/widget/ZrcAbsListView$CheckForLongPress;

    iget-object v3, p0, Lzrc/widget/ZrcAbsListView$CheckForTap;->this$0:Lzrc/widget/ZrcAbsListView;

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Lzrc/widget/ZrcAbsListView$CheckForLongPress;-><init>(Lzrc/widget/ZrcAbsListView;Lzrc/widget/ZrcAbsListView$1;)V

    invoke-static {v1, v2}, Lzrc/widget/ZrcAbsListView;->access$1602(Lzrc/widget/ZrcAbsListView;Lzrc/widget/ZrcAbsListView$CheckForLongPress;)Lzrc/widget/ZrcAbsListView$CheckForLongPress;

    .line 2052
    :cond_82
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$CheckForTap;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v1}, Lzrc/widget/ZrcAbsListView;->access$1600(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/ZrcAbsListView$CheckForLongPress;

    move-result-object v1

    .line 2053
    invoke-virtual {v1}, Lzrc/widget/ZrcAbsListView$CheckForLongPress;->rememberWindowAttachCount()V

    .line 2054
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$CheckForTap;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v1}, Lzrc/widget/ZrcAbsListView;->access$1600(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/ZrcAbsListView$CheckForLongPress;

    move-result-object v2

    int-to-long v3, v0

    invoke-virtual {v1, v2, v3, v4}, Lzrc/widget/ZrcAbsListView;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_9f

    .line 2057
    :cond_96
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$CheckForTap;->this$0:Lzrc/widget/ZrcAbsListView;

    iput v3, v0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    goto :goto_9f

    .line 2060
    :cond_9b
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$CheckForTap;->this$0:Lzrc/widget/ZrcAbsListView;

    iput v3, v0, Lzrc/widget/ZrcAbsListView;->mTouchMode:I

    :cond_9f
    :goto_9f
    return-void
.end method
