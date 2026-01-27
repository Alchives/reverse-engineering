.class public Lcom/chipsea/btcontrol/adapter/HistoryDataChildAdpter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "HistoryDataChildAdpter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;",
        ">;"
    }
.end annotation


# static fields
.field private static final TYPE_DATA:I = 0x5a3f51c


# instance fields
.field private itemParams:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chipsea/btcontrol/helper/RoleDataItemParam;",
            ">;"
        }
    .end annotation
.end field

.field private oneLineHeight:I

.field private postion:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Ljava/util/List;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/btcontrol/helper/RoleDataItemParam;",
            ">;II)V"
        }
    .end annotation

    .line 25
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataChildAdpter;->itemParams:Ljava/util/List;

    .line 27
    iput p2, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataChildAdpter;->oneLineHeight:I

    .line 28
    iput p3, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataChildAdpter;->postion:I

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .registers 2

    .line 47
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataChildAdpter;->itemParams:Ljava/util/List;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_a
    return v0
.end method

.method public getItemViewType(I)I
    .registers 2

    .line 52
    sget p1, Lcom/chipsea/btcontrol/adapter/HistoryDataChildAdpter;->TYPE_DATA:I

    return p1
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .registers 3

    .line 19
    check-cast p1, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/chipsea/btcontrol/adapter/HistoryDataChildAdpter;->onBindViewHolder(Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;I)V
    .registers 4

    .line 41
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataChildAdpter;->itemParams:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-virtual {v0, p2}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setPosition(I)V

    .line 42
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataChildAdpter;->itemParams:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataChildAdpter;->itemParams:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p1, p2, v0}, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->refreshData(Lcom/chipsea/btcontrol/helper/RoleDataItemParam;I)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .registers 3

    .line 19
    invoke-virtual {p0, p1, p2}, Lcom/chipsea/btcontrol/adapter/HistoryDataChildAdpter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;
    .registers 5

    .line 33
    sget v0, Lcom/chipsea/btcontrol/adapter/HistoryDataChildAdpter;->TYPE_DATA:I

    if-ne p2, v0, :cond_e

    .line 34
    new-instance p2, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;

    iget v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataChildAdpter;->oneLineHeight:I

    iget v1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataChildAdpter;->postion:I

    invoke-direct {p2, p1, v0, v1}, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;-><init>(Landroid/view/ViewGroup;II)V

    return-object p2

    :cond_e
    const/4 p1, 0x0

    return-object p1
.end method
