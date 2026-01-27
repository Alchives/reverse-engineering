.class Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;
.super Lcom/chipsea/view/complexlistview/BaseHolder;
.source "LRecyclerViewAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LoadViewHolder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chipsea/view/complexlistview/BaseHolder<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field loadView:Landroid/widget/ProgressBar;

.field text:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;


# direct methods
.method public constructor <init>(Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;ILandroid/view/ViewGroup;I)V
    .registers 5

    .line 109
    iput-object p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;->this$0:Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;

    .line 110
    invoke-direct {p0, p2, p3, p4}, Lcom/chipsea/view/complexlistview/BaseHolder;-><init>(ILandroid/view/ViewGroup;I)V

    .line 111
    iget-object p2, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;->itemView:Landroid/view/View;

    sget p3, Lcom/leaone/btcontrol/view_library/R$id;->pull_to_refresh_loadmore_text:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;->text:Landroid/widget/TextView;

    .line 112
    iget-object p2, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;->itemView:Landroid/view/View;

    sget p3, Lcom/leaone/btcontrol/view_library/R$id;->pull_to_refresh_load_progress:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ProgressBar;

    iput-object p2, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;->loadView:Landroid/widget/ProgressBar;

    .line 113
    iget-object p2, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;->itemView:Landroid/view/View;

    new-instance p3, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder$1;

    invoke-direct {p3, p0, p1}, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder$1;-><init>(Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public refreshData(Ljava/lang/Integer;I)V
    .registers 4

    .line 125
    invoke-super {p0, p1, p2}, Lcom/chipsea/view/complexlistview/BaseHolder;->refreshData(Ljava/lang/Object;I)V

    .line 126
    iget-object p2, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;->itemView:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/view/View;->setClickable(Z)V

    .line 127
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    packed-switch p1, :pswitch_data_52

    goto :goto_51

    .line 129
    :pswitch_11
    iget-object p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;->loadView:Landroid/widget/ProgressBar;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 130
    iget-object p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;->text:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 131
    iget-object p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;->text:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;->this$0:Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;

    invoke-static {p2}, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->access$100(Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;)I

    move-result p2

    if-nez p2, :cond_2a

    sget p2, Lcom/leaone/btcontrol/view_library/R$string;->handlerRoleDataNomore:I

    goto :goto_30

    :cond_2a
    iget-object p2, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;->this$0:Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;

    invoke-static {p2}, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;->access$100(Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter;)I

    move-result p2

    :goto_30
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    goto :goto_51

    .line 140
    :pswitch_34
    iget-object p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;->loadView:Landroid/widget/ProgressBar;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 141
    iget-object p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;->text:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_51

    .line 134
    :pswitch_40
    iget-object p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;->loadView:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 135
    iget-object p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;->text:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 136
    iget-object p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;->text:Landroid/widget/TextView;

    sget p2, Lcom/leaone/btcontrol/view_library/R$string;->loadMore:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    :goto_51
    return-void

    :pswitch_data_52
    .packed-switch 0x3e9
        :pswitch_40
        :pswitch_34
        :pswitch_11
        :pswitch_34
    .end packed-switch
.end method

.method public bridge synthetic refreshData(Ljava/lang/Object;I)V
    .registers 3

    .line 105
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1, p2}, Lcom/chipsea/view/complexlistview/LRecyclerViewAdapter$LoadViewHolder;->refreshData(Ljava/lang/Integer;I)V

    return-void
.end method
