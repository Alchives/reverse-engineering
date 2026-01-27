.class public abstract Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "LRecyclerViewAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/chipsea/view/complexlistview/BaseHolder;",
        ">;"
    }
.end annotation


# static fields
.field public static final LOAD_MORE:I = 0x333b55


# instance fields
.field private loadOverText:I

.field private mLoadViewHolder:Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;

.field private recyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;)Lcom/chipsea/view/complexlistview/LRecyclerView;
    .registers 1

    .line 22
    iget-object p0, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->recyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;)I
    .registers 1

    .line 22
    iget p0, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->loadOverText:I

    return p0
.end method


# virtual methods
.method public getItemCount()I
    .registers 2

    .line 85
    invoke-virtual {p0}, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->getLItemCount()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public getItemViewType(I)I
    .registers 3

    .line 92
    invoke-virtual {p0}, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->getItemCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ne p1, v0, :cond_b

    .line 93
    sget p1, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->LOAD_MORE:I

    return p1

    .line 95
    :cond_b
    invoke-virtual {p0, p1}, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->getLItemViewType(I)I

    move-result p1

    return p1
.end method

.method protected abstract getLItemCount()I
.end method

.method protected abstract getLItemViewType(I)I
.end method

.method protected abstract onBindLViewHolder(Lcom/chipsea/view/complexlistview/BaseHolder;I)V
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .registers 3

    .line 22
    check-cast p1, Lcom/chipsea/view/complexlistview/BaseHolder;

    invoke-virtual {p0, p1, p2}, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->onBindViewHolder(Lcom/chipsea/view/complexlistview/BaseHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/chipsea/view/complexlistview/BaseHolder;I)V
    .registers 4

    .line 50
    instance-of v0, p1, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;

    if-eqz v0, :cond_14

    const/16 p2, 0x3ea

    .line 51
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0}, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->getItemCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, p2, v0}, Lcom/chipsea/view/complexlistview/BaseHolder;->refreshData(Ljava/lang/Object;I)V

    goto :goto_17

    .line 53
    :cond_14
    invoke-virtual {p0, p1, p2}, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->onBindLViewHolder(Lcom/chipsea/view/complexlistview/BaseHolder;I)V

    :goto_17
    return-void
.end method

.method public abstract onCreateLViewHolder(Landroid/view/ViewGroup;I)Lcom/chipsea/view/complexlistview/BaseHolder;
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .registers 3

    .line 22
    invoke-virtual {p0, p1, p2}, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/chipsea/view/complexlistview/BaseHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/chipsea/view/complexlistview/BaseHolder;
    .registers 5

    .line 35
    iget-object v0, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->recyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    if-nez v0, :cond_d

    instance-of v0, p1, Lcom/chipsea/view/complexlistview/LRecyclerView;

    if-eqz v0, :cond_d

    .line 36
    move-object v0, p1

    check-cast v0, Lcom/chipsea/view/complexlistview/LRecyclerView;

    iput-object v0, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->recyclerView:Lcom/chipsea/view/complexlistview/LRecyclerView;

    .line 38
    :cond_d
    sget v0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->LOAD_MORE:I

    if-ne p2, v0, :cond_1b

    .line 39
    new-instance v0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$layout;->listview_footer:I

    invoke-direct {v0, p0, v1, p1, p2}, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;-><init>(Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;ILandroid/view/ViewGroup;I)V

    iput-object v0, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->mLoadViewHolder:Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;

    return-object v0

    .line 42
    :cond_1b
    invoke-virtual {p0, p1, p2}, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->onCreateLViewHolder(Landroid/view/ViewGroup;I)Lcom/chipsea/view/complexlistview/BaseHolder;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .registers 2

    .line 22
    check-cast p1, Lcom/chipsea/view/complexlistview/BaseHolder;

    invoke-virtual {p0, p1}, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->onViewAttachedToWindow(Lcom/chipsea/view/complexlistview/BaseHolder;)V

    return-void
.end method

.method public onViewAttachedToWindow(Lcom/chipsea/view/complexlistview/BaseHolder;)V
    .registers 4

    .line 71
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onViewAttachedToWindow:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "mengyuan"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public bridge synthetic onViewDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .registers 2

    .line 22
    check-cast p1, Lcom/chipsea/view/complexlistview/BaseHolder;

    invoke-virtual {p0, p1}, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->onViewDetachedFromWindow(Lcom/chipsea/view/complexlistview/BaseHolder;)V

    return-void
.end method

.method public onViewDetachedFromWindow(Lcom/chipsea/view/complexlistview/BaseHolder;)V
    .registers 4

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onViewDetachedFromWindow:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "mengyuan"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setLoadOverText(I)V
    .registers 2

    .line 30
    iput p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->loadOverText:I

    return-void
.end method

.method public declared-synchronized setLoadState(I)V
    .registers 4

    monitor-enter p0

    .line 59
    :try_start_1
    iget-object v0, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->mLoadViewHolder:Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;

    if-eqz v0, :cond_12

    .line 60
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0}, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->getItemCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, p1, v1}, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;->refreshData(Ljava/lang/Integer;I)V
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_14

    .line 62
    :cond_12
    monitor-exit p0

    return-void

    :catchall_14
    move-exception p1

    monitor-exit p0

    throw p1
.end method
