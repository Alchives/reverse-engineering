.class public Lcom/chipsea/btcontrol/newversion/view/widget/FullyGridLayoutManager;
.super Landroidx/recyclerview/widget/GridLayoutManager;
.source "FullyGridLayoutManager.java"


# instance fields
.field private mMeasuredDimension:[I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 3

    .line 17
    invoke-direct {p0, p1, p2}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    const/4 p1, 0x2

    new-array p1, p1, [I

    .line 30
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/FullyGridLayoutManager;->mMeasuredDimension:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IIZ)V
    .registers 5

    .line 21
    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;IIZ)V

    const/4 p1, 0x2

    new-array p1, p1, [I

    .line 30
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/FullyGridLayoutManager;->mMeasuredDimension:[I

    return-void
.end method

.method private measureScrapChild(Landroidx/recyclerview/widget/RecyclerView$Recycler;III[I)V
    .registers 10

    .line 78
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/FullyGridLayoutManager;->getItemCount()I

    move-result v0

    if-ge p2, v0, :cond_55

    const/4 p2, 0x0

    .line 80
    :try_start_7
    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView$Recycler;->getViewForPosition(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_55

    .line 82
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    .line 84
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/FullyGridLayoutManager;->getPaddingLeft()I

    move-result v2

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/FullyGridLayoutManager;->getPaddingRight()I

    move-result v3

    add-int/2addr v2, v3

    iget v3, v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->width:I

    .line 83
    invoke-static {p3, v2, v3}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result p3

    .line 86
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/FullyGridLayoutManager;->getPaddingTop()I

    move-result v2

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/FullyGridLayoutManager;->getPaddingBottom()I

    move-result v3

    add-int/2addr v2, v3

    iget v3, v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->height:I

    .line 85
    invoke-static {p4, v2, v3}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result p4

    .line 87
    invoke-virtual {v0, p3, p4}, Landroid/view/View;->measure(II)V

    .line 88
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p3

    iget p4, v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->leftMargin:I

    add-int/2addr p3, p4

    iget p4, v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->rightMargin:I

    add-int/2addr p3, p4

    aput p3, p5, p2

    const/4 p2, 0x1

    .line 89
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p3

    iget p4, v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->bottomMargin:I

    add-int/2addr p3, p4

    iget p4, v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    add-int/2addr p3, p4

    aput p3, p5, p2

    .line 90
    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView$Recycler;->recycleView(Landroid/view/View;)V
    :try_end_50
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_50} :catch_51

    goto :goto_55

    :catch_51
    move-exception p1

    .line 93
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_55
    :goto_55
    return-void
.end method


# virtual methods
.method public getItemCount()I
    .registers 2

    .line 27
    invoke-super {p0}, Landroidx/recyclerview/widget/GridLayoutManager;->getItemCount()I

    move-result v0

    return v0
.end method

.method public onMeasure(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;II)V
    .registers 22

    move-object/from16 v6, p0

    .line 33
    invoke-static/range {p3 .. p3}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v7

    .line 34
    invoke-static/range {p4 .. p4}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v8

    .line 35
    invoke-static/range {p3 .. p3}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v9

    .line 36
    invoke-static/range {p4 .. p4}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v10

    .line 39
    invoke-virtual/range {p0 .. p0}, Lcom/chipsea/btcontrol/newversion/view/widget/FullyGridLayoutManager;->getItemCount()I

    move-result v11

    .line 40
    invoke-virtual/range {p0 .. p0}, Lcom/chipsea/btcontrol/newversion/view/widget/FullyGridLayoutManager;->getSpanCount()I

    move-result v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    :goto_1f
    if-ge v14, v11, :cond_5d

    .line 43
    invoke-static {v14, v13}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 44
    invoke-static {v14, v13}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    iget-object v5, v6, Lcom/chipsea/btcontrol/newversion/view/widget/FullyGridLayoutManager;->mMeasuredDimension:[I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v14

    .line 42
    invoke-direct/range {v0 .. v5}, Lcom/chipsea/btcontrol/newversion/view/widget/FullyGridLayoutManager;->measureScrapChild(Landroidx/recyclerview/widget/RecyclerView$Recycler;III[I)V

    .line 46
    invoke-virtual/range {p0 .. p0}, Lcom/chipsea/btcontrol/newversion/view/widget/FullyGridLayoutManager;->getOrientation()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_4a

    .line 47
    rem-int v0, v14, v12

    if-nez v0, :cond_43

    .line 48
    iget-object v0, v6, Lcom/chipsea/btcontrol/newversion/view/widget/FullyGridLayoutManager;->mMeasuredDimension:[I

    aget v0, v0, v13

    add-int/2addr v15, v0

    :cond_43
    if-nez v14, :cond_5a

    .line 51
    iget-object v0, v6, Lcom/chipsea/btcontrol/newversion/view/widget/FullyGridLayoutManager;->mMeasuredDimension:[I

    aget v16, v0, v1

    goto :goto_5a

    .line 54
    :cond_4a
    rem-int v0, v14, v12

    if-nez v0, :cond_54

    .line 55
    iget-object v0, v6, Lcom/chipsea/btcontrol/newversion/view/widget/FullyGridLayoutManager;->mMeasuredDimension:[I

    aget v0, v0, v1

    add-int v16, v16, v0

    :cond_54
    if-nez v14, :cond_5a

    .line 58
    iget-object v0, v6, Lcom/chipsea/btcontrol/newversion/view/widget/FullyGridLayoutManager;->mMeasuredDimension:[I

    aget v15, v0, v13

    :cond_5a
    :goto_5a
    add-int/lit8 v14, v14, 0x1

    goto :goto_1f

    :cond_5d
    const/high16 v0, 0x40000000    # 2.0f

    if-eq v7, v0, :cond_62

    move v9, v15

    :cond_62
    if-eq v8, v0, :cond_66

    move/from16 v10, v16

    .line 74
    :cond_66
    invoke-virtual {v6, v9, v10}, Lcom/chipsea/btcontrol/newversion/view/widget/FullyGridLayoutManager;->setMeasuredDimension(II)V

    return-void
.end method
