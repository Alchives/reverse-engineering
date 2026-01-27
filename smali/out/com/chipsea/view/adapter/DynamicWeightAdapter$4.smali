.class Lcom/chipsea/view/adapter/DynamicWeightAdapter$4;
.super Ljava/lang/Object;
.source "DynamicWeightAdapter.java"

# interfaces
.implements Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BGASwipeItemLayoutDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/view/adapter/DynamicWeightAdapter;->onRoleData(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/view/adapter/DynamicWeightAdapter;


# direct methods
.method constructor <init>(Lcom/chipsea/view/adapter/DynamicWeightAdapter;)V
    .registers 2

    .line 536
    iput-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$4;->this$0:Lcom/chipsea/view/adapter/DynamicWeightAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBGASwipeItemLayoutClosed(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V
    .registers 3

    .line 545
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$4;->this$0:Lcom/chipsea/view/adapter/DynamicWeightAdapter;

    invoke-static {v0}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->access$600(Lcom/chipsea/view/adapter/DynamicWeightAdapter;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public onBGASwipeItemLayoutOpened(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V
    .registers 3

    .line 539
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$4;->this$0:Lcom/chipsea/view/adapter/DynamicWeightAdapter;

    invoke-virtual {v0}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->closeOpenedSwipeItemLayoutWithAnim()V

    .line 540
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$4;->this$0:Lcom/chipsea/view/adapter/DynamicWeightAdapter;

    invoke-static {v0}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->access$600(Lcom/chipsea/view/adapter/DynamicWeightAdapter;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onBGASwipeItemLayoutStartOpen(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V
    .registers 2

    .line 550
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$4;->this$0:Lcom/chipsea/view/adapter/DynamicWeightAdapter;

    invoke-virtual {p1}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->closeOpenedSwipeItemLayoutWithAnim()V

    return-void
.end method
