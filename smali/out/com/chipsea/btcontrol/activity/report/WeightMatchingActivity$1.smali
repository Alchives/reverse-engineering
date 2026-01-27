.class Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$1;
.super Ljava/lang/Object;
.source "WeightMatchingActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->checkChangeListener()V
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

    .line 78
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 3

    .line 81
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;->access$000(Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;)Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/chipsea/btcontrol/adapter/MatchingRecyclerAdapter;->checkAll(Z)V

    return-void
.end method
