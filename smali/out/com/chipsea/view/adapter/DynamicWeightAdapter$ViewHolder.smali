.class Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "DynamicWeightAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/adapter/DynamicWeightAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field axugeUnit:Lcom/chipsea/view/text/CustomTextView;

.field axugeValue:Lcom/chipsea/view/text/CustomTextView;

.field date:Lcom/chipsea/view/text/CustomTextView;

.field deleteButton:Landroid/widget/ImageView;

.field headImage:Lcom/chipsea/view/CircleImageView;

.field headLayout:Landroid/widget/RelativeLayout;

.field headLine:Landroid/widget/TextView;

.field nickname:Lcom/chipsea/view/text/CustomTextView;

.field swipeItemLayout:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

.field final synthetic this$0:Lcom/chipsea/view/adapter/DynamicWeightAdapter;

.field time:Lcom/chipsea/view/text/CustomTextView;

.field weightUnit:Lcom/chipsea/view/text/CustomTextView;

.field weightValue:Lcom/chipsea/view/text/CustomTextView;


# direct methods
.method private constructor <init>(Lcom/chipsea/view/adapter/DynamicWeightAdapter;)V
    .registers 2

    .line 647
    iput-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->this$0:Lcom/chipsea/view/adapter/DynamicWeightAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/view/adapter/DynamicWeightAdapter;Lcom/chipsea/view/adapter/DynamicWeightAdapter$1;)V
    .registers 3

    .line 647
    invoke-direct {p0, p1}, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;-><init>(Lcom/chipsea/view/adapter/DynamicWeightAdapter;)V

    return-void
.end method
