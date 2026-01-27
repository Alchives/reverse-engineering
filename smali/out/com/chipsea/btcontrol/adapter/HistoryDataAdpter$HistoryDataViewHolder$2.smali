.class Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder$2;
.super Ljava/lang/Object;
.source "HistoryDataAdpter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->refreshData(Lcom/chipsea/mode/RoleDataInfo;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;

.field final synthetic val$data:Lcom/chipsea/mode/RoleDataInfo;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;Lcom/chipsea/mode/RoleDataInfo;I)V
    .registers 4

    .line 354
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder$2;->this$1:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;

    iput-object p2, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder$2;->val$data:Lcom/chipsea/mode/RoleDataInfo;

    iput p3, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder$2;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 357
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder$2;->val$data:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->isExpanded()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleDataInfo;->setExpanded(Z)V

    .line 358
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder$2;->this$1:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder$2;->val$data:Lcom/chipsea/mode/RoleDataInfo;

    invoke-static {p1, v0}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->access$300(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;Lcom/chipsea/mode/RoleDataInfo;)V

    .line 359
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder$2;->this$1:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->this$0:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    iget v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder$2;->val$position:I

    invoke-static {p1, v0}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->access$400(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;I)V

    return-void
.end method
