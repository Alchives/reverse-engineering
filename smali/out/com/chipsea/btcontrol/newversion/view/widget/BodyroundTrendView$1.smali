.class Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView$1;
.super Ljava/lang/Object;
.source "BodyroundTrendView.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;)V
    .registers 2

    .line 182
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView$1;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 5

    .line 185
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 p2, 0x0

    const/4 v0, 0x1

    if-ne p1, v0, :cond_12

    .line 186
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView$1;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, p2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_26

    .line 188
    :cond_12
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView$1;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->access$000(Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;)F

    move-result p1

    const/4 v1, 0x0

    cmpl-float p1, p1, v1

    if-lez p1, :cond_26

    .line 189
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView$1;->this$0:Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/view/widget/BodyroundTrendView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_26
    :goto_26
    return p2
.end method
