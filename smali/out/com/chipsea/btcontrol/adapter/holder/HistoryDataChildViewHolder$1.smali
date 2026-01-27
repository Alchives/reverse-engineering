.class Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;
.super Ljava/lang/Object;
.source "HistoryDataChildViewHolder.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->refreshData(Lcom/chipsea/btcontrol/helper/RoleDataItemParam;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;

.field final synthetic val$data:Lcom/chipsea/btcontrol/helper/RoleDataItemParam;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;Lcom/chipsea/btcontrol/helper/RoleDataItemParam;)V
    .registers 3

    .line 83
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;->this$0:Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;

    iput-object p2, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;->val$data:Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .line 86
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;->val$data:Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->getPosition()I

    move-result p1

    const/16 v0, 0xb

    const/16 v1, 0xa

    if-eq p1, v1, :cond_60

    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;->val$data:Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->getPosition()I

    move-result p1

    if-ne p1, v0, :cond_15

    goto :goto_60

    .line 98
    :cond_15
    sget-object p1, Lcom/chipsea/btcontrol/newversion/config/Config;->weightValue:Ljava/util/List;

    if-eqz p1, :cond_f0

    .line 99
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;->val$data:Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->getStandardColor()I

    move-result p1

    if-eqz p1, :cond_f0

    .line 100
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;->this$0:Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 101
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;->val$data:Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->getDataInfo()Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v0

    const-string v1, "roledata"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 102
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;->val$data:Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->getPosition()I

    move-result v0

    const-string v1, "position"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 103
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;->this$0:Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;

    invoke-static {v0}, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->access$100(Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;)I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const-string v1, "parent_position"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 104
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;->this$0:Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_f0

    .line 87
    :cond_60
    :goto_60
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;->this$0:Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;

    new-instance v2, Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;

    iget-object v3, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;->this$0:Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;

    iget-object v3, v3, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;-><init>(Landroid/content/Context;)V

    invoke-static {p1, v2}, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->access$002(Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;)Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;

    .line 88
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;->val$data:Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->getPosition()I

    move-result p1

    if-ne p1, v1, :cond_ad

    .line 89
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;->this$0:Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;

    invoke-static {p1}, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->access$000(Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;)Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;

    move-result-object p1

    iget-object p1, p1, Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;->tipTv:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;->this$0:Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$string;->detailThinWeight:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 90
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;->this$0:Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;

    invoke-static {p1}, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->access$000(Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;)Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;

    move-result-object p1

    iget-object p1, p1, Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;->connect:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;->this$0:Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportThinWeightTip:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_e7

    .line 91
    :cond_ad
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;->val$data:Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->getPosition()I

    move-result p1

    if-ne p1, v0, :cond_e7

    .line 92
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;->this$0:Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;

    invoke-static {p1}, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->access$000(Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;)Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;

    move-result-object p1

    iget-object p1, p1, Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;->tipTv:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;->this$0:Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportBodyAge:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 93
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;->this$0:Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;

    invoke-static {p1}, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->access$000(Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;)Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;

    move-result-object p1

    iget-object p1, p1, Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;->connect:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;->this$0:Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$string;->body_Tip:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 95
    :cond_e7
    :goto_e7
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;->this$0:Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;

    invoke-static {p1}, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->access$000(Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;)Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;->show()V

    :cond_f0
    :goto_f0
    return-void
.end method
