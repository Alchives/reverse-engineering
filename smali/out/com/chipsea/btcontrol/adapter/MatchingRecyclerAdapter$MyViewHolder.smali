.class Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "MatchingRecyclerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MyViewHolder"
.end annotation


# instance fields
.field checkBox:Landroid/widget/CheckBox;

.field context:Landroid/content/Context;

.field dateText:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;

.field timeText:Landroid/widget/TextView;

.field weightText:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;Landroid/view/View;)V
    .registers 3

    .line 106
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;->this$0:Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;

    .line 107
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 108
    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;->context:Landroid/content/Context;

    .line 109
    sget p1, Lcom/leaone/btcontrol/main/R$id;->dateText:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;->dateText:Landroid/widget/TextView;

    .line 110
    sget p1, Lcom/leaone/btcontrol/main/R$id;->timeText:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;->timeText:Landroid/widget/TextView;

    .line 111
    sget p1, Lcom/leaone/btcontrol/main/R$id;->weightText:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;->weightText:Landroid/widget/TextView;

    .line 112
    sget p1, Lcom/leaone/btcontrol/main/R$id;->weightCheckbox:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;->checkBox:Landroid/widget/CheckBox;

    return-void
.end method


# virtual methods
.method public refreshData(I)V
    .registers 7

    .line 116
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;->this$0:Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;

    invoke-static {v0}, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->access$000(Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/json/WeightTmpEntity;

    .line 117
    invoke-virtual {v0}, Lcom/chipsea/mode/json/WeightTmpEntity;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_28

    const-string v2, " "

    .line 119
    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 120
    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;->dateText:Landroid/widget/TextView;

    const/4 v3, 0x0

    aget-object v3, v1, v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 121
    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;->timeText:Landroid/widget/TextView;

    const/4 v3, 0x1

    aget-object v1, v1, v3

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 123
    :cond_28
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;->checkBox:Landroid/widget/CheckBox;

    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;->this$0:Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;

    invoke-static {v2}, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->access$100(Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 124
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;->weightText:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;->context:Landroid/content/Context;

    invoke-static {v2}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v2

    invoke-virtual {v0}, Lcom/chipsea/mode/json/WeightTmpEntity;->getWeight()F

    move-result v3

    invoke-virtual {v0}, Lcom/chipsea/mode/json/WeightTmpEntity;->getScaleweight()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/chipsea/mode/json/WeightTmpEntity;->getScaleproperty()B

    move-result v0

    invoke-virtual {v2, v3, v4, v0}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 125
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;->checkBox:Landroid/widget/CheckBox;

    new-instance v1, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder$1;

    invoke-direct {v1, p0, p1}, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder$1;-><init>(Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter$MyViewHolder;I)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method
