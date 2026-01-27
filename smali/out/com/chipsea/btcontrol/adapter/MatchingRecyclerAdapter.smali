.class public Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "MatchingRecyclerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field deleteEntities:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/json/WeightTmpEntity;",
            ">;"
        }
    .end annotation
.end field

.field private ischeckeds:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private tmpEntities:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/json/WeightTmpEntity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 27
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->ischeckeds:Ljava/util/ArrayList;

    .line 72
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->deleteEntities:Ljava/util/ArrayList;

    .line 28
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;)Ljava/util/ArrayList;
    .registers 1

    .line 22
    iget-object p0, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->tmpEntities:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;)Ljava/util/ArrayList;
    .registers 1

    .line 22
    iget-object p0, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->ischeckeds:Ljava/util/ArrayList;

    return-object p0
.end method


# virtual methods
.method public checkAll(Z)V
    .registers 5

    .line 64
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->ischeckeds:Ljava/util/ArrayList;

    if-eqz v0, :cond_19

    const/4 v0, 0x0

    .line 65
    :goto_5
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->ischeckeds:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_19

    .line 66
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->ischeckeds:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 69
    :cond_19
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public deleteNotify()V
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 87
    :goto_2
    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->deleteEntities:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_4a

    const/4 v2, 0x0

    .line 88
    :goto_b
    iget-object v3, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->tmpEntities:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_47

    .line 89
    iget-object v3, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->deleteEntities:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chipsea/mode/json/WeightTmpEntity;

    invoke-virtual {v3}, Lcom/chipsea/mode/json/WeightTmpEntity;->getId()I

    move-result v3

    iget-object v4, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->tmpEntities:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/mode/json/WeightTmpEntity;

    invoke-virtual {v4}, Lcom/chipsea/mode/json/WeightTmpEntity;->getId()I

    move-result v4

    if-ne v3, v4, :cond_44

    .line 90
    iget-object v3, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->tmpEntities:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 91
    iget-object v3, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->ischeckeds:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 92
    invoke-virtual {p0, v2}, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->notifyItemRemoved(I)V

    .line 93
    iget-object v3, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->tmpEntities:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-virtual {p0, v2, v3}, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->notifyItemRangeChanged(II)V

    :cond_44
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_47
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_4a
    return-void
.end method

.method public getItemCount()I
    .registers 2

    .line 60
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->tmpEntities:Ljava/util/ArrayList;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_a
    return v0
.end method

.method public getItemViewType(I)I
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public getSelected()Ljava/util/ArrayList;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/json/WeightTmpEntity;",
            ">;"
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->deleteEntities:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 76
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->ischeckeds:Ljava/util/ArrayList;

    if-eqz v0, :cond_2e

    const/4 v0, 0x0

    .line 77
    :goto_a
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->ischeckeds:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_2e

    .line 78
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->ischeckeds:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_2b

    .line 79
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->deleteEntities:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->tmpEntities:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2b
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    .line 83
    :cond_2e
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->deleteEntities:Ljava/util/ArrayList;

    return-object v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .registers 3

    .line 22
    check-cast p1, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->onBindViewHolder(Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;I)V
    .registers 3

    .line 55
    invoke-virtual {p1, p2}, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;->refreshData(I)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .registers 3

    .line 22
    invoke-virtual {p0, p1, p2}, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;
    .registers 5

    .line 44
    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->context:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/leaone/btcontrol/main/R$layout;->matching_recyclerview_item:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 45
    new-instance p2, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;

    invoke-direct {p2, p0, p1}, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;-><init>(Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;Landroid/view/View;)V

    return-object p2
.end method

.method public setData(Ljava/util/ArrayList;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/json/WeightTmpEntity;",
            ">;)V"
        }
    .end annotation

    .line 32
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->tmpEntities:Ljava/util/ArrayList;

    .line 33
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->ischeckeds:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    if-eqz p1, :cond_1d

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 35
    :goto_b
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1d

    .line 36
    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->ischeckeds:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 39
    :cond_1d
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->notifyDataSetChanged()V

    return-void
.end method
