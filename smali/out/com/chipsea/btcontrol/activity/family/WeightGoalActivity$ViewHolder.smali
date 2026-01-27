.class Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;
.super Ljava/lang/Object;
.source "WeightGoalActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field canel:Landroid/widget/ImageView;

.field goalUnit:Lcom/chipsea/view/text/CustomTextView;

.field goalValue:Lcom/chipsea/view/text/CustomTextView;

.field rulerWheel:Lcom/chipsea/view/ruler/RulerWheel;

.field standarUnit:Lcom/chipsea/view/text/CustomTextView;

.field standarWeighttValue:Lcom/chipsea/view/text/CustomTextView;

.field sure:Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;)V
    .registers 2

    .line 35
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;->this$0:Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$1;)V
    .registers 3

    .line 35
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;)V

    return-void
.end method
