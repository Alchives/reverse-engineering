.class Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;
.super Ljava/lang/Object;
.source "DynamicWeightAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/adapter/DynamicWeightAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WViewHolder"
.end annotation


# instance fields
.field bmi:Lcom/chipsea/view/text/CustomTextView;

.field gif:Lcom/chipsea/view/gif/GifImageView;

.field goalCompareUnit:Lcom/chipsea/view/text/CustomTextView;

.field goalCompareValue:Lcom/chipsea/view/text/CustomTextView;

.field lastWeekCompareUnit:Lcom/chipsea/view/text/CustomTextView;

.field lastWeekCompareValue:Lcom/chipsea/view/text/CustomTextView;

.field state:Lcom/chipsea/view/text/CustomTextView;

.field stateImage:Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/chipsea/view/adapter/DynamicWeightAdapter;

.field weightAdd:Landroid/widget/ImageView;

.field weightUnit:Lcom/chipsea/view/text/CustomTextView;

.field weightValue:Lcom/chipsea/view/text/CustomTextView;


# direct methods
.method private constructor <init>(Lcom/chipsea/view/adapter/DynamicWeightAdapter;)V
    .registers 2

    .line 485
    iput-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->this$0:Lcom/chipsea/view/adapter/DynamicWeightAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/view/adapter/DynamicWeightAdapter;Lcom/chipsea/view/adapter/DynamicWeightAdapter$1;)V
    .registers 3

    .line 485
    invoke-direct {p0, p1}, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;-><init>(Lcom/chipsea/view/adapter/DynamicWeightAdapter;)V

    return-void
.end method
