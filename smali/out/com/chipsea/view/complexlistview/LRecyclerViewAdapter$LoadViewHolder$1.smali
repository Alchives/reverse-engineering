.class Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder$1;
.super Ljava/lang/Object;
.source "LRecyclerViewAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;-><init>(Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;ILandroid/view/ViewGroup;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;

.field final synthetic val$this$0:Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;


# direct methods
.method constructor <init>(Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;)V
    .registers 3

    .line 113
    iput-object p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder$1;->this$1:Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;

    iput-object p2, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder$1;->val$this$0:Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 116
    iget-object p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder$1;->this$1:Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;->this$0:Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;

    invoke-static {p1}, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->access$000(Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;)Lcom/chipsea/view/complexlistview/LRecyclerView;

    move-result-object p1

    if-eqz p1, :cond_15

    .line 117
    iget-object p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder$1;->this$1:Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;->this$0:Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;

    invoke-static {p1}, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->access$000(Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;)Lcom/chipsea/view/complexlistview/LRecyclerView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/view/complexlistview/LRecyclerView;->loadMore()V

    :cond_15
    return-void
.end method
