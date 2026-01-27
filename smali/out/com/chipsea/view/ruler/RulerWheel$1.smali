.class Lcom/chipsea/view/ruler/RulerWheel$1;
.super Ljava/lang/Object;
.source "RulerWheel.java"

# interfaces
.implements Lcom/chipsea/view/ruler/WheelHorizontalScroller$ScrollingListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/ruler/RulerWheel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/view/ruler/RulerWheel;


# direct methods
.method constructor <init>(Lcom/chipsea/view/ruler/RulerWheel;)V
    .registers 2

    .line 204
    iput-object p1, p0, Lcom/chipsea/view/ruler/RulerWheel$1;->this$0:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFinished()V
    .registers 3

    .line 218
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel$1;->this$0:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-static {v0}, Lcom/chipsea/view/ruler/RulerWheel;->access$300(Lcom/chipsea/view/ruler/RulerWheel;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 221
    :cond_9
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel$1;->this$0:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-static {v0}, Lcom/chipsea/view/ruler/RulerWheel;->access$000(Lcom/chipsea/view/ruler/RulerWheel;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    .line 222
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel$1;->this$0:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-static {v0}, Lcom/chipsea/view/ruler/RulerWheel;->access$400(Lcom/chipsea/view/ruler/RulerWheel;)V

    .line 223
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel$1;->this$0:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-static {v0, v1}, Lcom/chipsea/view/ruler/RulerWheel;->access$002(Lcom/chipsea/view/ruler/RulerWheel;Z)Z

    .line 225
    :cond_1c
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel$1;->this$0:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-static {v0, v1}, Lcom/chipsea/view/ruler/RulerWheel;->access$502(Lcom/chipsea/view/ruler/RulerWheel;I)I

    .line 226
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel$1;->this$0:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-virtual {v0}, Lcom/chipsea/view/ruler/RulerWheel;->invalidate()V

    return-void
.end method

.method public onJustify()V
    .registers 5

    .line 231
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel$1;->this$0:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-static {v0}, Lcom/chipsea/view/ruler/RulerWheel;->access$300(Lcom/chipsea/view/ruler/RulerWheel;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 234
    :cond_9
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel$1;->this$0:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-static {v0}, Lcom/chipsea/view/ruler/RulerWheel;->access$500(Lcom/chipsea/view/ruler/RulerWheel;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_75

    .line 235
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel$1;->this$0:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-static {v0}, Lcom/chipsea/view/ruler/RulerWheel;->access$500(Lcom/chipsea/view/ruler/RulerWheel;)I

    move-result v0

    iget-object v1, p0, Lcom/chipsea/view/ruler/RulerWheel$1;->this$0:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-static {v1}, Lcom/chipsea/view/ruler/RulerWheel;->access$600(Lcom/chipsea/view/ruler/RulerWheel;)I

    move-result v1

    neg-int v1, v1

    div-int/lit8 v1, v1, 0x2

    const/4 v2, 0x0

    if-ge v0, v1, :cond_3f

    .line 236
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel$1;->this$0:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-static {v0}, Lcom/chipsea/view/ruler/RulerWheel;->access$700(Lcom/chipsea/view/ruler/RulerWheel;)Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/view/ruler/RulerWheel$1;->this$0:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-static {v1}, Lcom/chipsea/view/ruler/RulerWheel;->access$600(Lcom/chipsea/view/ruler/RulerWheel;)I

    move-result v1

    iget-object v3, p0, Lcom/chipsea/view/ruler/RulerWheel$1;->this$0:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-static {v3}, Lcom/chipsea/view/ruler/RulerWheel;->access$500(Lcom/chipsea/view/ruler/RulerWheel;)I

    move-result v3

    add-int/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->scroll(II)V

    goto :goto_75

    .line 237
    :cond_3f
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel$1;->this$0:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-static {v0}, Lcom/chipsea/view/ruler/RulerWheel;->access$500(Lcom/chipsea/view/ruler/RulerWheel;)I

    move-result v0

    iget-object v1, p0, Lcom/chipsea/view/ruler/RulerWheel$1;->this$0:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-static {v1}, Lcom/chipsea/view/ruler/RulerWheel;->access$600(Lcom/chipsea/view/ruler/RulerWheel;)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    if-le v0, v1, :cond_66

    .line 238
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel$1;->this$0:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-static {v0}, Lcom/chipsea/view/ruler/RulerWheel;->access$700(Lcom/chipsea/view/ruler/RulerWheel;)Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/view/ruler/RulerWheel$1;->this$0:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-static {v1}, Lcom/chipsea/view/ruler/RulerWheel;->access$500(Lcom/chipsea/view/ruler/RulerWheel;)I

    move-result v1

    iget-object v3, p0, Lcom/chipsea/view/ruler/RulerWheel$1;->this$0:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-static {v3}, Lcom/chipsea/view/ruler/RulerWheel;->access$600(Lcom/chipsea/view/ruler/RulerWheel;)I

    move-result v3

    sub-int/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->scroll(II)V

    goto :goto_75

    .line 240
    :cond_66
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel$1;->this$0:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-static {v0}, Lcom/chipsea/view/ruler/RulerWheel;->access$700(Lcom/chipsea/view/ruler/RulerWheel;)Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/view/ruler/RulerWheel$1;->this$0:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-static {v1}, Lcom/chipsea/view/ruler/RulerWheel;->access$500(Lcom/chipsea/view/ruler/RulerWheel;)I

    move-result v1

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->scroll(II)V

    :cond_75
    :goto_75
    return-void
.end method

.method public onScroll(I)V
    .registers 3

    .line 213
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel$1;->this$0:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-static {v0, p1}, Lcom/chipsea/view/ruler/RulerWheel;->access$200(Lcom/chipsea/view/ruler/RulerWheel;I)V

    return-void
.end method

.method public onStarted()V
    .registers 3

    .line 207
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel$1;->this$0:Lcom/chipsea/view/ruler/RulerWheel;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/chipsea/view/ruler/RulerWheel;->access$002(Lcom/chipsea/view/ruler/RulerWheel;Z)Z

    .line 208
    iget-object v0, p0, Lcom/chipsea/view/ruler/RulerWheel$1;->this$0:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-static {v0}, Lcom/chipsea/view/ruler/RulerWheel;->access$100(Lcom/chipsea/view/ruler/RulerWheel;)V

    return-void
.end method
