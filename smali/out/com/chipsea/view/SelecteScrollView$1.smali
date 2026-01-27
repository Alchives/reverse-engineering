.class Lcom/chipsea/view/SelecteScrollView$1;
.super Ljava/lang/Object;
.source "SelecteScrollView.java"

# interfaces
.implements Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/SelecteScrollView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/view/SelecteScrollView;


# direct methods
.method constructor <init>(Lcom/chipsea/view/SelecteScrollView;)V
    .registers 2

    .line 154
    iput-object p1, p0, Lcom/chipsea/view/SelecteScrollView$1;->this$0:Lcom/chipsea/view/SelecteScrollView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFinished()V
    .registers 4

    .line 168
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView$1;->this$0:Lcom/chipsea/view/SelecteScrollView;

    invoke-static {v0}, Lcom/chipsea/view/SelecteScrollView;->access$300(Lcom/chipsea/view/SelecteScrollView;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 171
    :cond_9
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView$1;->this$0:Lcom/chipsea/view/SelecteScrollView;

    invoke-static {v0}, Lcom/chipsea/view/SelecteScrollView;->access$000(Lcom/chipsea/view/SelecteScrollView;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_20

    .line 172
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView$1;->this$0:Lcom/chipsea/view/SelecteScrollView;

    invoke-static {v0}, Lcom/chipsea/view/SelecteScrollView;->access$400(Lcom/chipsea/view/SelecteScrollView;)I

    move-result v2

    invoke-static {v0, v2}, Lcom/chipsea/view/SelecteScrollView;->access$500(Lcom/chipsea/view/SelecteScrollView;I)V

    .line 173
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView$1;->this$0:Lcom/chipsea/view/SelecteScrollView;

    invoke-static {v0, v1}, Lcom/chipsea/view/SelecteScrollView;->access$002(Lcom/chipsea/view/SelecteScrollView;Z)Z

    .line 175
    :cond_20
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView$1;->this$0:Lcom/chipsea/view/SelecteScrollView;

    invoke-static {v0, v1}, Lcom/chipsea/view/SelecteScrollView;->access$602(Lcom/chipsea/view/SelecteScrollView;I)I

    .line 176
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView$1;->this$0:Lcom/chipsea/view/SelecteScrollView;

    invoke-virtual {v0}, Lcom/chipsea/view/SelecteScrollView;->invalidate()V

    return-void
.end method

.method public onJustify()V
    .registers 5

    .line 181
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView$1;->this$0:Lcom/chipsea/view/SelecteScrollView;

    invoke-static {v0}, Lcom/chipsea/view/SelecteScrollView;->access$300(Lcom/chipsea/view/SelecteScrollView;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 184
    :cond_9
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView$1;->this$0:Lcom/chipsea/view/SelecteScrollView;

    invoke-static {v0}, Lcom/chipsea/view/SelecteScrollView;->access$600(Lcom/chipsea/view/SelecteScrollView;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_75

    .line 185
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView$1;->this$0:Lcom/chipsea/view/SelecteScrollView;

    invoke-static {v0}, Lcom/chipsea/view/SelecteScrollView;->access$600(Lcom/chipsea/view/SelecteScrollView;)I

    move-result v0

    iget-object v1, p0, Lcom/chipsea/view/SelecteScrollView$1;->this$0:Lcom/chipsea/view/SelecteScrollView;

    invoke-static {v1}, Lcom/chipsea/view/SelecteScrollView;->access$700(Lcom/chipsea/view/SelecteScrollView;)I

    move-result v1

    neg-int v1, v1

    div-int/lit8 v1, v1, 0x2

    const/4 v2, 0x0

    if-ge v0, v1, :cond_3f

    .line 186
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView$1;->this$0:Lcom/chipsea/view/SelecteScrollView;

    invoke-static {v0}, Lcom/chipsea/view/SelecteScrollView;->access$800(Lcom/chipsea/view/SelecteScrollView;)Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/view/SelecteScrollView$1;->this$0:Lcom/chipsea/view/SelecteScrollView;

    invoke-static {v1}, Lcom/chipsea/view/SelecteScrollView;->access$700(Lcom/chipsea/view/SelecteScrollView;)I

    move-result v1

    iget-object v3, p0, Lcom/chipsea/view/SelecteScrollView$1;->this$0:Lcom/chipsea/view/SelecteScrollView;

    invoke-static {v3}, Lcom/chipsea/view/SelecteScrollView;->access$600(Lcom/chipsea/view/SelecteScrollView;)I

    move-result v3

    add-int/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->scroll(II)V

    goto :goto_75

    .line 187
    :cond_3f
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView$1;->this$0:Lcom/chipsea/view/SelecteScrollView;

    invoke-static {v0}, Lcom/chipsea/view/SelecteScrollView;->access$600(Lcom/chipsea/view/SelecteScrollView;)I

    move-result v0

    iget-object v1, p0, Lcom/chipsea/view/SelecteScrollView$1;->this$0:Lcom/chipsea/view/SelecteScrollView;

    invoke-static {v1}, Lcom/chipsea/view/SelecteScrollView;->access$700(Lcom/chipsea/view/SelecteScrollView;)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    if-le v0, v1, :cond_66

    .line 188
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView$1;->this$0:Lcom/chipsea/view/SelecteScrollView;

    invoke-static {v0}, Lcom/chipsea/view/SelecteScrollView;->access$800(Lcom/chipsea/view/SelecteScrollView;)Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/view/SelecteScrollView$1;->this$0:Lcom/chipsea/view/SelecteScrollView;

    invoke-static {v1}, Lcom/chipsea/view/SelecteScrollView;->access$600(Lcom/chipsea/view/SelecteScrollView;)I

    move-result v1

    iget-object v3, p0, Lcom/chipsea/view/SelecteScrollView$1;->this$0:Lcom/chipsea/view/SelecteScrollView;

    invoke-static {v3}, Lcom/chipsea/view/SelecteScrollView;->access$700(Lcom/chipsea/view/SelecteScrollView;)I

    move-result v3

    sub-int/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->scroll(II)V

    goto :goto_75

    .line 190
    :cond_66
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView$1;->this$0:Lcom/chipsea/view/SelecteScrollView;

    invoke-static {v0}, Lcom/chipsea/view/SelecteScrollView;->access$800(Lcom/chipsea/view/SelecteScrollView;)Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/view/SelecteScrollView$1;->this$0:Lcom/chipsea/view/SelecteScrollView;

    invoke-static {v1}, Lcom/chipsea/view/SelecteScrollView;->access$600(Lcom/chipsea/view/SelecteScrollView;)I

    move-result v1

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->scroll(II)V

    :cond_75
    :goto_75
    return-void
.end method

.method public onScroll(I)V
    .registers 3

    .line 163
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView$1;->this$0:Lcom/chipsea/view/SelecteScrollView;

    invoke-static {v0, p1}, Lcom/chipsea/view/SelecteScrollView;->access$200(Lcom/chipsea/view/SelecteScrollView;I)V

    return-void
.end method

.method public onStarted()V
    .registers 3

    .line 157
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView$1;->this$0:Lcom/chipsea/view/SelecteScrollView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/chipsea/view/SelecteScrollView;->access$002(Lcom/chipsea/view/SelecteScrollView;Z)Z

    .line 158
    iget-object v0, p0, Lcom/chipsea/view/SelecteScrollView$1;->this$0:Lcom/chipsea/view/SelecteScrollView;

    invoke-static {v0}, Lcom/chipsea/view/SelecteScrollView;->access$100(Lcom/chipsea/view/SelecteScrollView;)V

    return-void
.end method
