.class Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$1;
.super Ljava/lang/Object;
.source "ChartView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->scrollAfterActionUp()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;

.field final synthetic val$velocity:F


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;F)V
    .registers 3

    .line 450
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$1;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;

    iput p2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$1;->val$velocity:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 5

    .line 453
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 454
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$1;->val$velocity:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_47

    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$1;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->access$000(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;)F

    move-result v0

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$1;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;

    invoke-static {v2}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->access$100(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;)F

    move-result v2

    cmpl-float v0, v0, v2

    if-lez v0, :cond_47

    .line 455
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$1;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->access$000(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;)F

    move-result v0

    sub-float/2addr v0, p1

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$1;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;

    invoke-static {v1}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->access$100(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;)F

    move-result v1

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_3c

    .line 456
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$1;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->access$100(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;)F

    move-result v0

    invoke-static {p1, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->access$002(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;F)F

    goto :goto_82

    .line 458
    :cond_3c
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$1;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->access$000(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;)F

    move-result v1

    sub-float/2addr v1, p1

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->access$002(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;F)F

    goto :goto_82

    .line 460
    :cond_47
    iget v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$1;->val$velocity:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_82

    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$1;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->access$000(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;)F

    move-result v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$1;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;

    invoke-static {v1}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->access$200(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;)F

    move-result v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_82

    .line 462
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$1;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->access$000(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;)F

    move-result v0

    add-float/2addr v0, p1

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$1;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;

    invoke-static {v1}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->access$200(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;)F

    move-result v1

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_78

    .line 463
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$1;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->access$200(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;)F

    move-result v0

    invoke-static {p1, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->access$002(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;F)F

    goto :goto_82

    .line 466
    :cond_78
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$1;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->access$000(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;)F

    move-result v1

    add-float/2addr v1, p1

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->access$002(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;F)F

    .line 469
    :cond_82
    :goto_82
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$1;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->invalidate()V

    return-void
.end method
