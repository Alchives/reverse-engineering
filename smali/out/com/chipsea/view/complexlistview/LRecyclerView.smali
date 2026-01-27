.class public Lcom/chipsea/view/complexlistview/LRecyclerView;
.super Landroidx/recyclerview/widget/RecyclerView;
.source "LRecyclerView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/view/complexlistview/LRecyclerView$OnLReclerLoad;,
        Lcom/chipsea/view/complexlistview/LRecyclerView$LAYOUT_MANAGER_TYPE;
    }
.end annotation


# static fields
.field public static final LOAD_ACTION_ING:I = 0x3e9

.field public static final LOAD_ACTION_OVER:I = 0x3ea

.field public static final LOAD_ERR:I = 0x3ec

.field public static final LOAD_OVER:I = 0x3eb


# instance fields
.field fastChecker:Lcom/chipsea/code/business/DelayTimer;

.field private lRecyclerViewAdapter:Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;

.field private lastPositions:[I

.field private lastVisibleItemPosition:I

.field private layoutManagerType:Lcom/chipsea/view/complexlistview/LRecyclerView$LAYOUT_MANAGER_TYPE;

.field private onLoadMore:Lcom/chipsea/view/complexlistview/LRecyclerView$OnLReclerLoad;

.field private state:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 54
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x3ea

    .line 25
    iput p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->state:I

    .line 139
    new-instance p1, Lcom/chipsea/code/business/DelayTimer;

    new-instance v0, Landroid/os/Handler;

    new-instance v1, Lcom/chipsea/view/complexlistview/LRecyclerView$1;

    invoke-direct {v1, p0}, Lcom/chipsea/view/complexlistview/LRecyclerView$1;-><init>(Lcom/chipsea/view/complexlistview/LRecyclerView;)V

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    invoke-direct {p1, v0}, Lcom/chipsea/code/business/DelayTimer;-><init>(Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->fastChecker:Lcom/chipsea/code/business/DelayTimer;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    .line 58
    invoke-direct {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 p1, 0x3ea

    .line 25
    iput p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->state:I

    .line 139
    new-instance p1, Lcom/chipsea/code/business/DelayTimer;

    new-instance p2, Landroid/os/Handler;

    new-instance v0, Lcom/chipsea/view/complexlistview/LRecyclerView$1;

    invoke-direct {v0, p0}, Lcom/chipsea/view/complexlistview/LRecyclerView$1;-><init>(Lcom/chipsea/view/complexlistview/LRecyclerView;)V

    invoke-direct {p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    invoke-direct {p1, p2}, Lcom/chipsea/code/business/DelayTimer;-><init>(Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->fastChecker:Lcom/chipsea/code/business/DelayTimer;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 63
    invoke-direct {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p1, 0x3ea

    .line 25
    iput p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->state:I

    .line 139
    new-instance p1, Lcom/chipsea/code/business/DelayTimer;

    new-instance p2, Landroid/os/Handler;

    new-instance p3, Lcom/chipsea/view/complexlistview/LRecyclerView$1;

    invoke-direct {p3, p0}, Lcom/chipsea/view/complexlistview/LRecyclerView$1;-><init>(Lcom/chipsea/view/complexlistview/LRecyclerView;)V

    invoke-direct {p2, p3}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    invoke-direct {p1, p2}, Lcom/chipsea/code/business/DelayTimer;-><init>(Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->fastChecker:Lcom/chipsea/code/business/DelayTimer;

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/view/complexlistview/LRecyclerView;)I
    .registers 1

    .line 20
    iget p0, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->state:I

    return p0
.end method

.method private findMax([I)I
    .registers 6

    const/4 v0, 0x0

    .line 161
    aget v1, p1, v0

    .line 162
    array-length v2, p1

    :goto_4
    if-ge v0, v2, :cond_e

    aget v3, p1, v0

    if-le v3, v1, :cond_b

    move v1, v3

    :cond_b
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_e
    return v1
.end method


# virtual methods
.method public addOnLReclerLoad(Lcom/chipsea/view/complexlistview/LRecyclerView$OnLReclerLoad;)V
    .registers 2

    .line 49
    iput-object p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->onLoadMore:Lcom/chipsea/view/complexlistview/LRecyclerView$OnLReclerLoad;

    return-void
.end method

.method public getLoadState()I
    .registers 2

    .line 123
    iget v0, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->state:I

    return v0
.end method

.method public loadMore()V
    .registers 4

    .line 153
    iget-object v0, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->onLoadMore:Lcom/chipsea/view/complexlistview/LRecyclerView$OnLReclerLoad;

    if-eqz v0, :cond_19

    iget v0, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->state:I

    const/16 v1, 0x3e9

    if-eq v0, v1, :cond_19

    .line 154
    invoke-virtual {p0, v1}, Lcom/chipsea/view/complexlistview/LRecyclerView;->setLoadState(I)V

    .line 155
    iget-object v0, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->fastChecker:Lcom/chipsea/code/business/DelayTimer;

    const-wide/16 v1, 0x2710

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/code/business/DelayTimer;->check(J)V

    .line 156
    iget-object v0, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->onLoadMore:Lcom/chipsea/view/complexlistview/LRecyclerView$OnLReclerLoad;

    invoke-interface {v0}, Lcom/chipsea/view/complexlistview/LRecyclerView$OnLReclerLoad;->onLoadMore()V

    :cond_19
    return-void
.end method

.method public onScrollStateChanged(I)V
    .registers 4

    .line 129
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->onScrollStateChanged(I)V

    .line 130
    invoke-virtual {p0}, Lcom/chipsea/view/complexlistview/LRecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    .line 131
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getChildCount()I

    move-result v1

    .line 132
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getItemCount()I

    move-result v0

    if-lez v1, :cond_1c

    if-nez p1, :cond_1c

    .line 133
    iget p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->lastVisibleItemPosition:I

    add-int/lit8 v0, v0, -0x1

    if-ne p1, v0, :cond_1c

    .line 134
    invoke-virtual {p0}, Lcom/chipsea/view/complexlistview/LRecyclerView;->loadMore()V

    :cond_1c
    return-void
.end method

.method public onScrolled(II)V
    .registers 4

    .line 78
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->onScrolled(II)V

    .line 80
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "   "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "onScrolled"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    invoke-virtual {p0}, Lcom/chipsea/view/complexlistview/LRecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p1

    .line 83
    iget-object p2, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->layoutManagerType:Lcom/chipsea/view/complexlistview/LRecyclerView$LAYOUT_MANAGER_TYPE;

    if-nez p2, :cond_41

    .line 84
    instance-of p2, p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz p2, :cond_30

    .line 85
    sget-object p2, Lcom/chipsea/view/complexlistview/LRecyclerView$LAYOUT_MANAGER_TYPE;->LINEAR:Lcom/chipsea/view/complexlistview/LRecyclerView$LAYOUT_MANAGER_TYPE;

    iput-object p2, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->layoutManagerType:Lcom/chipsea/view/complexlistview/LRecyclerView$LAYOUT_MANAGER_TYPE;

    goto :goto_41

    .line 86
    :cond_30
    instance-of p2, p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;

    if-eqz p2, :cond_39

    .line 87
    sget-object p2, Lcom/chipsea/view/complexlistview/LRecyclerView$LAYOUT_MANAGER_TYPE;->STAGGERED_GRID:Lcom/chipsea/view/complexlistview/LRecyclerView$LAYOUT_MANAGER_TYPE;

    iput-object p2, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->layoutManagerType:Lcom/chipsea/view/complexlistview/LRecyclerView$LAYOUT_MANAGER_TYPE;

    goto :goto_41

    .line 89
    :cond_39
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Unsupported LayoutManager used. Valid ones are LinearLayoutManager, GridLayoutManager and StaggeredGridLayoutManager"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 94
    :cond_41
    :goto_41
    sget-object p2, Lcom/chipsea/view/complexlistview/LRecyclerView$2;->$SwitchMap$com$chipsea$view$complexlistview$LRecyclerView$LAYOUT_MANAGER_TYPE:[I

    iget-object v0, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->layoutManagerType:Lcom/chipsea/view/complexlistview/LRecyclerView$LAYOUT_MANAGER_TYPE;

    invoke-virtual {v0}, Lcom/chipsea/view/complexlistview/LRecyclerView$LAYOUT_MANAGER_TYPE;->ordinal()I

    move-result v0

    aget p2, p2, v0

    const/4 v0, 0x1

    if-eq p2, v0, :cond_7a

    const/4 v0, 0x2

    if-eq p2, v0, :cond_71

    const/4 v0, 0x3

    if-eq p2, v0, :cond_55

    goto :goto_82

    .line 102
    :cond_55
    check-cast p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;

    .line 103
    iget-object p2, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->lastPositions:[I

    if-nez p2, :cond_63

    .line 104
    invoke-virtual {p1}, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getSpanCount()I

    move-result p2

    new-array p2, p2, [I

    iput-object p2, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->lastPositions:[I

    .line 106
    :cond_63
    iget-object p2, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->lastPositions:[I

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->findLastVisibleItemPositions([I)[I

    .line 107
    iget-object p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->lastPositions:[I

    invoke-direct {p0, p1}, Lcom/chipsea/view/complexlistview/LRecyclerView;->findMax([I)I

    move-result p1

    iput p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->lastVisibleItemPosition:I

    goto :goto_82

    .line 99
    :cond_71
    check-cast p1, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/GridLayoutManager;->findLastVisibleItemPosition()I

    move-result p1

    iput p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->lastVisibleItemPosition:I

    goto :goto_82

    .line 96
    :cond_7a
    check-cast p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastVisibleItemPosition()I

    move-result p1

    iput p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->lastVisibleItemPosition:I

    :goto_82
    return-void
.end method

.method public setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    .registers 3

    .line 70
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 71
    instance-of v0, p1, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;

    if-eqz v0, :cond_b

    .line 72
    check-cast p1, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;

    iput-object p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->lRecyclerViewAdapter:Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;

    :cond_b
    return-void
.end method

.method public setLoadState(I)V
    .registers 3

    .line 118
    iput p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->state:I

    .line 119
    iget-object v0, p0, Lcom/chipsea/view/complexlistview/LRecyclerView;->lRecyclerViewAdapter:Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;

    invoke-virtual {v0, p1}, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->setLoadState(I)V

    return-void
.end method
