.class Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;
.super Ljava/lang/Object;
.source "TrendFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/fragment/TrendFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field avageUnit:Lcom/chipsea/view/text/CustomTextView;

.field avageValue:Lcom/chipsea/view/text/CustomTextView;

.field back:Landroid/widget/ImageView;

.field barChart:Lcom/chipsea/view/CustomBarChart;

.field compareName:Lcom/chipsea/view/text/CustomTextView;

.field compareValue:Lcom/chipsea/view/text/CustomTextView;

.field dateSelecte:Lcom/chipsea/view/button/ThreeSwitchButton;

.field dateType:Lcom/chipsea/view/text/CustomTextView;

.field heightValue:Lcom/chipsea/view/text/CustomTextView;

.field left:Landroid/widget/ImageView;

.field lowValue:Lcom/chipsea/view/text/CustomTextView;

.field right:Landroid/widget/ImageView;

.field role:Lcom/chipsea/view/CircleImageView;

.field roleNameScrollView:Lcom/chipsea/view/SelecteScrollView;

.field selecteDate:Lcom/chipsea/view/text/CustomTextView;

.field share:Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/fragment/TrendFragment;

.field weightValueUnit:Lcom/chipsea/view/text/CustomTextView;

.field weightWalue:Lcom/chipsea/view/text/CustomTextView;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/fragment/TrendFragment;)V
    .registers 2

    .line 66
    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;->this$0:Lcom/chipsea/btcontrol/fragment/TrendFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/fragment/TrendFragment;Lcom/chipsea/btcontrol/fragment/TrendFragment$1;)V
    .registers 3

    .line 66
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/fragment/TrendFragment$ViewHolder;-><init>(Lcom/chipsea/btcontrol/fragment/TrendFragment;)V

    return-void
.end method
