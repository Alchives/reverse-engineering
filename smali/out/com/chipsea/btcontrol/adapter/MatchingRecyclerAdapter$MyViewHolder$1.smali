.class Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder$1;
.super Ljava/lang/Object;
.source "MatchingRecyclerAdapter.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;->refreshData(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;I)V
    .registers 3

    .line 125
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder$1;->this$1:Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;

    iput p2, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder$1;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 4

    .line 128
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder$1;->this$1:Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;->this$0:Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;

    invoke-static {p1}, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->access$100(Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;)Ljava/util/ArrayList;

    move-result-object p1

    iget v0, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder$1;->val$position:I

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
