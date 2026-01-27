.class Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$2;
.super Ljava/lang/Object;
.source "ChartView.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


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


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;)V
    .registers 2

    .line 472
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$2;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 3

    .line 485
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$2;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->access$302(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;Z)Z

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    .line 480
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$2;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->access$302(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;Z)Z

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .registers 2

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .registers 3

    .line 475
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView$2;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;->access$302(Lcom/chipsea/btcontrol/newversion/view/widget/ChartView;Z)Z

    return-void
.end method
