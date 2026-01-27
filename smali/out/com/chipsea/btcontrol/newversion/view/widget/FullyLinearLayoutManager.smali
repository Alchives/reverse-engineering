.class public Lcom/chipsea/btcontrol/newversion/view/widget/FullyLinearLayoutManager;
.super Landroidx/recyclerview/widget/LinearLayoutManager;
.source "FullyLinearLayoutManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "FullyLinearLayoutManager"


# instance fields
.field private mMeasuredDimension:[I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 19
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x2

    new-array p1, p1, [I

    .line 26
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/FullyLinearLayoutManager;->mMeasuredDimension:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IZ)V
    .registers 4

    .line 23
    invoke-direct {p0, p1, p2, p3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    const/4 p1, 0x2

    new-array p1, p1, [I

    .line 26
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/FullyLinearLayoutManager;->mMeasuredDimension:[I

    return-void
.end method

.method private measureScrapChild(Landroidx/recyclerview/widget/RecyclerView$Recycler;III[I)V
    .registers 10

    const/4 p2, 0x0

    .line 75
    :try_start_1
    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView$Recycler;->getViewForPosition(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_51

    .line 77
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    .line 79
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/FullyLinearLayoutManager;->getPaddingLeft()I

    move-result v2

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/FullyLinearLayoutManager;->getPaddingRight()I

    move-result v3

    add-int/2addr v2, v3

    iget v3, v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->width:I

    .line 78
    invoke-static {p3, v2, v3}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result p3

    .line 81
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/FullyLinearLayoutManager;->getPaddingTop()I

    move-result v2

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/FullyLinearLayoutManager;->getPaddingBottom()I

    move-result v3

    add-int/2addr v2, v3

    iget v3, v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->height:I

    .line 80
    invoke-static {p4, v2, v3}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result p4

    .line 82
    invoke-virtual {v0, p3, p4}, Landroid/view/View;->measure(II)V

    .line 83
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p3

    iget p4, v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->leftMargin:I

    add-int/2addr p3, p4

    iget p4, v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->rightMargin:I

    add-int/2addr p3, p4

    aput p3, p5, p2

    const/4 p2, 0x1

    .line 84
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p3

    iget p4, v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->bottomMargin:I

    add-int/2addr p3, p4

    iget p4, v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    add-int/2addr p3, p4

    aput p3, p5, p2

    .line 85
    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView$Recycler;->recycleView(Landroid/view/View;)V
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_4a} :catch_4d
    .catchall {:try_start_1 .. :try_end_4a} :catchall_4b

    goto :goto_51

    :catchall_4b
    move-exception p1

    goto :goto_52

    :catch_4d
    move-exception p1

    .line 88
    :try_start_4e
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_51
    .catchall {:try_start_4e .. :try_end_51} :catchall_4b

    :cond_51
    :goto_51
    return-void

    .line 89
    :goto_52
    throw p1
.end method


# virtual methods
.method public onMeasure(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;II)V
    .registers 16

    .line 30
    invoke-static {p3}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p2

    .line 31
    invoke-static {p4}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 32
    invoke-static {p3}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p3

    .line 33
    invoke-static {p4}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p4

    const/4 v1, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 41
    :goto_14
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/FullyLinearLayoutManager;->getItemCount()I

    move-result v2

    if-ge v8, v2, :cond_47

    .line 43
    invoke-static {v8, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    .line 44
    invoke-static {v8, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    iget-object v7, p0, Lcom/chipsea/btcontrol/newversion/view/widget/FullyLinearLayoutManager;->mMeasuredDimension:[I

    move-object v2, p0

    move-object v3, p1

    move v4, v8

    .line 42
    invoke-direct/range {v2 .. v7}, Lcom/chipsea/btcontrol/newversion/view/widget/FullyLinearLayoutManager;->measureScrapChild(Landroidx/recyclerview/widget/RecyclerView$Recycler;III[I)V

    .line 46
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/FullyLinearLayoutManager;->getOrientation()I

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_3b

    .line 47
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/FullyLinearLayoutManager;->mMeasuredDimension:[I

    aget v4, v2, v1

    add-int/2addr v10, v4

    if-nez v8, :cond_44

    .line 49
    aget v9, v2, v3

    goto :goto_44

    .line 52
    :cond_3b
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/widget/FullyLinearLayoutManager;->mMeasuredDimension:[I

    aget v3, v2, v3

    add-int/2addr v9, v3

    if-nez v8, :cond_44

    .line 54
    aget v10, v2, v1

    :cond_44
    :goto_44
    add-int/lit8 v8, v8, 0x1

    goto :goto_14

    :cond_47
    const/high16 p1, 0x40000000    # 2.0f

    if-eq p2, p1, :cond_4c

    move p3, v10

    :cond_4c
    if-eq v0, p1, :cond_4f

    move p4, v9

    .line 70
    :cond_4f
    invoke-virtual {p0, p3, p4}, Lcom/chipsea/btcontrol/newversion/view/widget/FullyLinearLayoutManager;->setMeasuredDimension(II)V

    return-void
.end method
