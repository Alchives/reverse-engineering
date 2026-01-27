.class Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$4;
.super Ljava/lang/Object;
.source "WeightMatchingActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->initGridview()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;)V
    .registers 2

    .line 122
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$4;->this$0:Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 125
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 126
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 127
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$4;->this$0:Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;

    invoke-static {v1}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->access$000(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;)Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->getSelected()Ljava/util/ArrayList;

    move-result-object v1

    .line 128
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_32

    .line 129
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$4;->this$0:Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;

    sget v0, Lcom/leaone/btcontrol/main/R$string;->match_data_get_tip:I

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 132
    :cond_32
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_36
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/mode/json/WeightTmpEntity;

    .line 133
    invoke-virtual {v2}, Lcom/chipsea/mode/json/WeightTmpEntity;->getWeightEntity()Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_36

    .line 135
    :cond_4a
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$4;->this$0:Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;

    invoke-static {v1, v0}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->access$302(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 136
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$4;->this$0:Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->access$400(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;)Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;->getCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ne p1, v0, :cond_63

    .line 137
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$4;->this$0:Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->startAddRoleActivity()V

    goto :goto_70

    .line 139
    :cond_63
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$4;->this$0:Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->access$400(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;)Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;->getItem(I)Lcom/chipsea/mode/RoleInfo;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->access$500(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;Lcom/chipsea/mode/RoleInfo;)V

    :goto_70
    return-void
.end method
