.class public abstract Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration;
.super Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
.source "UniversalItemDecoration.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$ColorDecoration;,
        Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "UniversalItemDecoration"


# instance fields
.field private decorations:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V

    .line 23
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration;->decorations:Ljava/util/Map;

    return-void
.end method

.method public static string2Int(Ljava/lang/String;I)I
    .registers 2

    .line 135
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4} :catch_5

    return p0

    :catch_5
    return p1
.end method


# virtual methods
.method public abstract getItemOffsets(I)Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;
.end method

.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
    .registers 8

    .line 67
    invoke-super {p0, p1, p2, p3, p4}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;->getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V

    .line 70
    invoke-virtual {p3, p2}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p3

    .line 71
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {p2, p4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 74
    invoke-virtual {p0, p3}, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration;->getItemOffsets(I)Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;

    move-result-object p2

    if-eqz p2, :cond_1f

    .line 78
    iget p4, p2, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;->left:I

    iget v0, p2, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;->top:I

    iget v1, p2, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;->right:I

    iget v2, p2, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;->bottom:I

    invoke-virtual {p1, p4, v0, v1, v2}, Landroid/graphics/Rect;->set(IIII)V

    .line 82
    :cond_1f
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration;->decorations:Ljava/util/Map;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p1, p3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
    .registers 20

    .line 29
    invoke-super/range {p0 .. p3}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;->onDraw(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V

    .line 31
    invoke-virtual/range {p2 .. p2}, Landroidx/recyclerview/widget/RecyclerView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v0, :cond_a8

    move-object/from16 v3, p2

    .line 34
    invoke-virtual {v3, v2}, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 36
    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration;->string2Int(Ljava/lang/String;I)I

    move-result v5

    move-object/from16 v6, p0

    .line 37
    iget-object v7, v6, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration;->decorations:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v7, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;

    if-nez v5, :cond_2f

    goto/16 :goto_a4

    .line 40
    :cond_2f
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    .line 43
    invoke-virtual {v4}, Landroid/view/View;->getBottom()I

    move-result v8

    iget v9, v7, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->bottomMargin:I

    add-int v13, v8, v9

    .line 44
    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v8

    iget v9, v7, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->leftMargin:I

    sub-int v14, v8, v9

    .line 45
    invoke-virtual {v4}, Landroid/view/View;->getRight()I

    move-result v8

    iget v9, v7, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->rightMargin:I

    add-int v15, v8, v9

    .line 46
    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v4

    iget v7, v7, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    sub-int/2addr v4, v7

    .line 49
    iget v7, v5, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;->bottom:I

    if-eqz v7, :cond_6b

    .line 50
    iget v7, v5, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;->left:I

    sub-int v9, v14, v7

    iget v7, v5, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;->right:I

    add-int v11, v15, v7

    iget v7, v5, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;->bottom:I

    add-int v12, v13, v7

    move-object v7, v5

    move-object/from16 v8, p1

    move v10, v13

    invoke-virtual/range {v7 .. v12}, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;->drawItemOffsets(Landroid/graphics/Canvas;IIII)V

    .line 52
    :cond_6b
    iget v7, v5, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;->top:I

    if-eqz v7, :cond_82

    .line 53
    iget v7, v5, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;->left:I

    sub-int v9, v14, v7

    iget v7, v5, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;->top:I

    sub-int v10, v4, v7

    iget v7, v5, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;->right:I

    add-int v11, v15, v7

    move-object v7, v5

    move-object/from16 v8, p1

    move v12, v4

    invoke-virtual/range {v7 .. v12}, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;->drawItemOffsets(Landroid/graphics/Canvas;IIII)V

    .line 55
    :cond_82
    iget v7, v5, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;->left:I

    if-eqz v7, :cond_93

    .line 56
    iget v7, v5, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;->left:I

    sub-int v9, v14, v7

    move-object v7, v5

    move-object/from16 v8, p1

    move v10, v4

    move v11, v14

    move v12, v13

    invoke-virtual/range {v7 .. v12}, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;->drawItemOffsets(Landroid/graphics/Canvas;IIII)V

    .line 58
    :cond_93
    iget v7, v5, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;->right:I

    if-eqz v7, :cond_a4

    .line 59
    iget v7, v5, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;->right:I

    add-int v11, v15, v7

    move-object v7, v5

    move-object/from16 v8, p1

    move v9, v15

    move v10, v4

    move v12, v13

    invoke-virtual/range {v7 .. v12}, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;->drawItemOffsets(Landroid/graphics/Canvas;IIII)V

    :cond_a4
    :goto_a4
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_9

    :cond_a8
    move-object/from16 v6, p0

    return-void
.end method
