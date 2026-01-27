.class Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "CircleRangeView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->setValueWithAnim(Ljava/lang/String;Ljava/util/List;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;)V
    .registers 2

    .line 464
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView$2;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 3

    .line 479
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationCancel(Landroid/animation/Animator;)V

    .line 480
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView$2;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->access$102(Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;Z)Z

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    .line 473
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    .line 474
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView$2;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->access$102(Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;Z)Z

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .registers 3

    .line 467
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;)V

    .line 468
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView$2;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;->access$102(Lcom/chipsea/btcontrol/newversion/view/widget/CircleRangeView;Z)Z

    return-void
.end method
