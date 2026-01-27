.class Lcom/chipsea/btcontrol/newversion/data/Unit$1;
.super Ljava/lang/Object;
.source "Unit.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/newversion/data/Unit;->startAnim(Landroid/animation/TimeInterpolator;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/newversion/data/Unit;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/newversion/data/Unit;)V
    .registers 2

    .line 129
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/data/Unit$1;->this$0:Lcom/chipsea/btcontrol/newversion/data/Unit;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 132
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/data/Unit$1;->this$0:Lcom/chipsea/btcontrol/newversion/data/Unit;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Lcom/chipsea/btcontrol/newversion/data/Unit;->access$002(Lcom/chipsea/btcontrol/newversion/data/Unit;F)F

    return-void
.end method
