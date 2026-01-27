.class Lcom/chipsea/btcontrol/helper/BGASwipeImpl$1;
.super Ljava/lang/Object;
.source "BGASwipeImpl.java"

# interfaces
.implements Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BGASwipeItemLayoutDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/helper/BGASwipeImpl;->addBGASwipeItemLayout(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/helper/BGASwipeImpl;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/helper/BGASwipeImpl;)V
    .registers 2

    .line 31
    iput-object p1, p0, Lcom/chipsea/btcontrol/helper/BGASwipeImpl$1;->this$0:Lcom/chipsea/btcontrol/helper/BGASwipeImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBGASwipeItemLayoutClosed(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V
    .registers 3

    .line 40
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BGASwipeImpl$1;->this$0:Lcom/chipsea/btcontrol/helper/BGASwipeImpl;

    invoke-static {v0}, Lcom/chipsea/btcontrol/helper/BGASwipeImpl;->access$000(Lcom/chipsea/btcontrol/helper/BGASwipeImpl;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public onBGASwipeItemLayoutOpened(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V
    .registers 3

    .line 34
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BGASwipeImpl$1;->this$0:Lcom/chipsea/btcontrol/helper/BGASwipeImpl;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/helper/BGASwipeImpl;->closeOpenedSwipeItemLayoutWithAnim()V

    .line 35
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BGASwipeImpl$1;->this$0:Lcom/chipsea/btcontrol/helper/BGASwipeImpl;

    invoke-static {v0}, Lcom/chipsea/btcontrol/helper/BGASwipeImpl;->access$000(Lcom/chipsea/btcontrol/helper/BGASwipeImpl;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onBGASwipeItemLayoutStartOpen(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V
    .registers 2

    .line 45
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/BGASwipeImpl$1;->this$0:Lcom/chipsea/btcontrol/helper/BGASwipeImpl;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/helper/BGASwipeImpl;->closeOpenedSwipeItemLayoutWithAnim()V

    return-void
.end method
