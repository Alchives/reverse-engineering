.class Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$3;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "NewDynamicFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->adapterinit()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)V
    .registers 2

    .line 221
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$3;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
    .registers 3

    .line 224
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;->onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V

    return-void
.end method

.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    .registers 4

    .line 231
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$3;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$300(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)I

    move-result p2

    add-int/2addr p2, p3

    invoke-static {p1, p2}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$302(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;I)I

    .line 232
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$3;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$300(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)I

    move-result p1

    const/16 p2, 0x64

    if-le p1, p2, :cond_4c

    .line 233
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$3;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$000(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->getTopPosition()I

    move-result p1

    if-nez p1, :cond_36

    .line 234
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$3;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$400(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Landroid/widget/FrameLayout;

    move-result-object p1

    iget-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$3;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-virtual {p2}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/leaone/btcontrol/main/R$color;->transparent:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    goto :goto_61

    .line 236
    :cond_36
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$3;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$400(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Landroid/widget/FrameLayout;

    move-result-object p1

    iget-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$3;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-virtual {p2}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/leaone/btcontrol/main/R$color;->activityBackground:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    goto :goto_61

    .line 239
    :cond_4c
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$3;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$400(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Landroid/widget/FrameLayout;

    move-result-object p1

    iget-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$3;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-virtual {p2}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/leaone/btcontrol/main/R$color;->transparent:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    :goto_61
    return-void
.end method
