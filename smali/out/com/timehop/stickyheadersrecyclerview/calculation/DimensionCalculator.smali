.class public Lcom/timehop/stickyheadersrecyclerview/calculation/DimensionCalculator;
.super Ljava/lang/Object;
.source "DimensionCalculator.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private initMarginRect(Landroid/graphics/Rect;Landroid/view/ViewGroup$MarginLayoutParams;)V
    .registers 6

    .line 40
    iget v0, p2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v1, p2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v2, p2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iget p2, p2, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method


# virtual methods
.method public initMargins(Landroid/graphics/Rect;Landroid/view/View;)V
    .registers 4

    .line 22
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    .line 24
    instance-of v0, p2, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_e

    .line 25
    check-cast p2, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 26
    invoke-direct {p0, p1, p2}, Lcom/timehop/stickyheadersrecyclerview/calculation/DimensionCalculator;->initMarginRect(Landroid/graphics/Rect;Landroid/view/ViewGroup$MarginLayoutParams;)V

    goto :goto_12

    :cond_e
    const/4 p2, 0x0

    .line 28
    invoke-virtual {p1, p2, p2, p2, p2}, Landroid/graphics/Rect;->set(IIII)V

    :goto_12
    return-void
.end method
