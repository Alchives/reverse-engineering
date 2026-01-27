.class Lcom/chipsea/view/ruler/WheelHorizontalScroller$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "WheelHorizontalScroller.java"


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

    .line 123
    iput-object p1, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller$1;->this$0:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .registers 14

    .line 134
    iget-object p1, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller$1;->this$0:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->access$002(Lcom/chipsea/view/ruler/WheelHorizontalScroller;I)I

    .line 137
    iget-object p1, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller$1;->this$0:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    invoke-static {p1}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->access$100(Lcom/chipsea/view/ruler/WheelHorizontalScroller;)Landroid/widget/Scroller;

    move-result-object v0

    iget-object p1, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller$1;->this$0:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    invoke-static {p1}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->access$000(Lcom/chipsea/view/ruler/WheelHorizontalScroller;)I

    move-result v2

    neg-float p1, p3

    float-to-int v3, p1

    const/4 v1, 0x0

    const/4 v4, 0x0

    const v5, -0x7fffffff

    const v6, 0x7fffffff

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v0 .. v8}, Landroid/widget/Scroller;->fling(IIIIIIII)V

    .line 139
    iget-object p1, p0, Lcom/chipsea/view/ruler/WheelHorizontalScroller$1;->this$0:Lcom/chipsea/view/ruler/WheelHorizontalScroller;

    invoke-static {p1, p2}, Lcom/chipsea/view/ruler/WheelHorizontalScroller;->access$200(Lcom/chipsea/view/ruler/WheelHorizontalScroller;I)V

    const/4 p1, 0x1

    return p1
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .registers 5

    const/4 p1, 0x1

    return p1
.end method
