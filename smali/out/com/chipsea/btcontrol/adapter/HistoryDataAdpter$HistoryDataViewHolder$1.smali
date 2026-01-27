.class Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder$1;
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

    .line 347
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder$1;->this$1:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;

    iput-object p2, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder$1;->val$data:Lcom/chipsea/mode/RoleDataInfo;

    iput p3, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder$1;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 350
    invoke-static {}, Lcom/chipsea/btcontrol/helper/BGASwipeImpl;->create()Lcom/chipsea/btcontrol/helper/BGASwipeImpl;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/helper/BGASwipeImpl;->closeOpenedSwipeItemLayout()V

    .line 351
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder$1;->this$1:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder$1;->val$data:Lcom/chipsea/mode/RoleDataInfo;

    iget v1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder$1;->val$position:I

    invoke-static {p1, v0, v1}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->access$200(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;Lcom/chipsea/mode/RoleDataInfo;I)V

    return-void
.end method
