.class Lcom/chipsea/view/ruler/WheelHorizontalScroller$2;
.super Ljava/lang/Object;
.source "WheelHorizontalScroller.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/ruler/WheelHorizontalScroller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/view/ruler/WheelHorizontalScroller;


# direct methods
.method constructor <init>(Lcom/chipsea/view/ruler/WheelHorizontalScroller;)V
    .registers 2

    .line 202
    iput-object p1, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller$2;->this$0:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .registers 5

    .line 205
    iget-object v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller$2;->this$0:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    invoke-static {v0}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->access$100(Lcom/chipsea/view/ruler/WheelHorizontalScroller;)Landroid/widget/Scroller;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    .line 206
    iget-object v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller$2;->this$0:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    invoke-static {v0}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->access$100(Lcom/chipsea/view/ruler/WheelHorizontalScroller;)Landroid/widget/Scroller;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrX()I

    move-result v0

    .line 207
    iget-object v1, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller$2;->this$0:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    invoke-static {v1}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->access$000(Lcom/chipsea/view/ruler/WheelHorizontalScroller;)I

    move-result v1

    sub-int/2addr v1, v0

    .line 208
    iget-object v2, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller$2;->this$0:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    invoke-static {v2, v0}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->access$002(Lcom/chipsea/view/ruler/WheelHorizontalScroller;I)I

    if-eqz v1, :cond_2a

    .line 210
    iget-object v2, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller$2;->this$0:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    invoke-static {v2}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->access$300(Lcom/chipsea/view/ruler/WheelHorizontalScroller;)Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;->onScroll(I)V

    .line 215
    :cond_2a
    iget-object v1, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller$2;->this$0:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    invoke-static {v1}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->access$100(Lcom/chipsea/view/ruler/WheelHorizontalScroller;)Landroid/widget/Scroller;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Scroller;->getFinalX()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_52

    .line 216
    iget-object v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller$2;->this$0:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    invoke-static {v0}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->access$100(Lcom/chipsea/view/ruler/WheelHorizontalScroller;)Landroid/widget/Scroller;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Scroller;->getFinalX()I

    move-result v2

    invoke-static {v0, v2}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->access$002(Lcom/chipsea/view/ruler/WheelHorizontalScroller;I)I

    .line 217
    iget-object v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller$2;->this$0:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    invoke-static {v0}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->access$100(Lcom/chipsea/view/ruler/WheelHorizontalScroller;)Landroid/widget/Scroller;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 219
    :cond_52
    iget-object v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller$2;->this$0:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    invoke-static {v0}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->access$100(Lcom/chipsea/view/ruler/WheelHorizontalScroller;)Landroid/widget/Scroller;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_6a

    .line 220
    iget-object v0, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller$2;->this$0:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    invoke-static {v0}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->access$400(Lcom/chipsea/view/ruler/WheelHorizontalScroller;)Landroid/os/Handler;

    move-result-object v0

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_79

    .line 221
    :cond_6a
    iget p1, p1, Landroid/os/Message;->what:I

    if-nez p1, :cond_74

    .line 222
    iget-object p1, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller$2;->this$0:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    invoke-static {p1}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->access$500(Lcom/chipsea/view/ruler/WheelHorizontalScroller;)V

    goto :goto_79

    .line 224
    :cond_74
    iget-object p1, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller$2;->this$0:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    invoke-virtual {p1}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->finishScrolling()V

    :goto_79
    return v1
.end method
