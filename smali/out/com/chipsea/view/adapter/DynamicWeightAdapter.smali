.class public Lcom/chipsea/view/adapter/DynamicWeightAdapter;
.super Landroid/widget/BaseAdapter;
.source "DynamicWeightAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;,
        Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;
    }
.end annotation


# static fields
.field public static final CHANGE_BLUETOOTH_STATE:I = 0x0

.field public static final CHANGE_DELETE_STATE:I = 0x2

.field public static final CHANGE_WEIGHT_ADD_STATE:I = 0x1


# instance fields
.field private context:Landroid/content/Context;

.field private dataItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chipsea/mode/SwipeDataItem;",
            ">;"
        }
    .end annotation
.end field

.field private deleteDataInfo:Lcom/chipsea/mode/RoleDataInfo;

.field private emptyView:Landroid/view/View;

.field private format:Ljava/text/DecimalFormat;

.field private gifsize:I

.field private holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

.field private imageId:I

.field private l:Lcom/chipsea/code/listener/OnChangedListener;

.field private mDataEngine:Lcom/chipsea/code/engine/DataEngine;

.field private mInflater:Landroid/view/LayoutInflater;

.field private mOpenedSil:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;",
            ">;"
        }
    .end annotation
.end field

.field private mRoleDBUtil:Lcom/chipsea/code/db/RoleDBUtil;

.field private mRoleDataInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

.field private onswipeItemClicklisenter:Lcom/chipsea/code/listener/OnswipeItemClicklisenter;

.field private state:Ljava/lang/String;

.field private wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;I)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 76
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mOpenedSil:Ljava/util/List;

    .line 77
    iput-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->context:Landroid/content/Context;

    .line 78
    new-instance v0, Ljava/text/DecimalFormatSymbols;

    invoke-direct {v0}, Ljava/text/DecimalFormatSymbols;-><init>()V

    const/16 v1, 0x2e

    .line 79
    invoke-virtual {v0, v1}, Ljava/text/DecimalFormatSymbols;->setDecimalSeparator(C)V

    .line 80
    new-instance v1, Ljava/text/DecimalFormat;

    const-string v2, "##0.0"

    invoke-direct {v1, v2, v0}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    iput-object v1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->format:Ljava/text/DecimalFormat;

    .line 81
    invoke-static {p1}, Lcom/chipsea/code/db/RoleDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDBUtil;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mRoleDBUtil:Lcom/chipsea/code/db/RoleDBUtil;

    .line 82
    invoke-static {p1}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    .line 83
    invoke-static {p1}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    .line 84
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 85
    invoke-virtual {p0, p2, p3, p4}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->reLoadData(Ljava/util/List;Ljava/lang/String;I)V

    .line 86
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/leaone/btcontrol/view_library/R$mipmap;->weight_bg:I

    invoke-static {p1, p2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 87
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->gifsize:I

    return-void
.end method

.method static synthetic access$100(Lcom/chipsea/view/adapter/DynamicWeightAdapter;)Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    return-object p0
.end method

.method static synthetic access$200(Lcom/chipsea/view/adapter/DynamicWeightAdapter;)Landroid/content/Context;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$400(Lcom/chipsea/view/adapter/DynamicWeightAdapter;I)V
    .registers 2

    .line 50
    invoke-direct {p0, p1}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->onDelete(I)V

    return-void
.end method

.method static synthetic access$500(Lcom/chipsea/view/adapter/DynamicWeightAdapter;)Lcom/chipsea/code/listener/OnswipeItemClicklisenter;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->onswipeItemClicklisenter:Lcom/chipsea/code/listener/OnswipeItemClicklisenter;

    return-object p0
.end method

.method static synthetic access$600(Lcom/chipsea/view/adapter/DynamicWeightAdapter;)Ljava/util/List;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mOpenedSil:Ljava/util/List;

    return-object p0
.end method

.method private initValue(I)V
    .registers 10

    .line 609
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->dataItems:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/SwipeDataItem;

    const/4 v1, 0x0

    if-nez p1, :cond_14

    .line 611
    iget-object v2, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    iget-object v2, v2, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->headLine:Landroid/widget/TextView;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1b

    .line 613
    :cond_14
    iget-object v2, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    iget-object v2, v2, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->headLine:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 615
    :goto_1b
    invoke-virtual {v0}, Lcom/chipsea/mode/SwipeDataItem;->isHasHeadable()Z

    move-result v2

    const/16 v3, 0x8

    if-eqz v2, :cond_4a

    .line 616
    iget-object v2, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    iget-object v2, v2, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->headLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v2, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    if-eqz p1, :cond_33

    .line 618
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->headLine:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 620
    :cond_33
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->headImage:Lcom/chipsea/view/CircleImageView;

    sget v2, Lcom/leaone/btcontrol/view_library/R$mipmap;->default_head_image:I

    invoke-virtual {p1, v2}, Lcom/chipsea/view/CircleImageView;->setImageResource(I)V

    .line 621
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->headImage:Lcom/chipsea/view/CircleImageView;

    invoke-virtual {v0}, Lcom/chipsea/mode/SwipeDataItem;->getImgeUrl()Ljava/lang/String;

    move-result-object v2

    sget v4, Lcom/leaone/btcontrol/view_library/R$mipmap;->default_head_image:I

    invoke-static {p1, v2, v4}, Lcom/chipsea/code/business/ImageBusiness;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;I)V

    goto :goto_58

    .line 623
    :cond_4a
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->headLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v3}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 624
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->headLine:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 626
    :goto_58
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p1}, Lcom/chipsea/code/engine/DataEngine;->isAccountLogined()Z

    move-result p1

    const-string v2, ""

    if-eqz p1, :cond_76

    .line 627
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->nickname:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0}, Lcom/chipsea/mode/SwipeDataItem;->getNickName()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_6e

    move-object v4, v2

    goto :goto_72

    :cond_6e
    invoke-virtual {v0}, Lcom/chipsea/mode/SwipeDataItem;->getNickName()Ljava/lang/String;

    move-result-object v4

    :goto_72
    invoke-virtual {p1, v4}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_85

    .line 629
    :cond_76
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->nickname:Lcom/chipsea/view/text/CustomTextView;

    iget-object v4, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->context:Landroid/content/Context;

    sget v5, Lcom/leaone/btcontrol/view_library/R$string;->visitor:I

    invoke-virtual {v4, v5}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {p1, v4}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 632
    :goto_85
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->date:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0}, Lcom/chipsea/mode/SwipeDataItem;->getDate()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_91

    move-object v4, v2

    goto :goto_95

    :cond_91
    invoke-virtual {v0}, Lcom/chipsea/mode/SwipeDataItem;->getDate()Ljava/lang/String;

    move-result-object v4

    :goto_95
    invoke-virtual {p1, v4}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 633
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->time:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0}, Lcom/chipsea/mode/SwipeDataItem;->getTime()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_a4

    move-object v4, v2

    goto :goto_a8

    :cond_a4
    invoke-virtual {v0}, Lcom/chipsea/mode/SwipeDataItem;->getTime()Ljava/lang/String;

    move-result-object v4

    :goto_a8
    invoke-virtual {p1, v4}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 635
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {v0}, Lcom/chipsea/mode/SwipeDataItem;->getWeight()F

    move-result v4

    invoke-virtual {v0}, Lcom/chipsea/mode/SwipeDataItem;->getScaleWeight()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lcom/chipsea/mode/SwipeDataItem;->getScaleProperty()B

    move-result v6

    invoke-virtual {p1, v4, v5, v6}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object p1

    .line 636
    iget-object v4, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    iget-object v4, v4, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->weightValue:Lcom/chipsea/view/text/CustomTextView;

    const-string v5, "0"

    if-ne p1, v5, :cond_c6

    move-object p1, v2

    :cond_c6
    invoke-virtual {v4, p1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 637
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->weightUnit:Lcom/chipsea/view/text/CustomTextView;

    iget-object v4, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->context:Landroid/content/Context;

    sget v5, Lcom/leaone/btcontrol/view_library/R$string;->roleDataWeight:I

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    iget-object v6, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->context:Landroid/content/Context;

    iget-object v7, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {v7}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v1

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 638
    invoke-virtual {v0}, Lcom/chipsea/mode/SwipeDataItem;->getAxunge()F

    move-result p1

    const/4 v4, 0x0

    cmpl-float p1, p1, v4

    if-eqz p1, :cond_123

    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p1}, Lcom/chipsea/code/engine/DataEngine;->isAccountLogined()Z

    move-result p1

    if-nez p1, :cond_ff

    goto :goto_123

    .line 642
    :cond_ff
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->axugeValue:Lcom/chipsea/view/text/CustomTextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/chipsea/mode/SwipeDataItem;->getAxunge()F

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 643
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->axugeUnit:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {p1, v1}, Lcom/chipsea/view/text/CustomTextView;->setVisibility(I)V

    goto :goto_133

    .line 639
    :cond_123
    :goto_123
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->axugeValue:Lcom/chipsea/view/text/CustomTextView;

    const-string v0, "- -"

    invoke-virtual {p1, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 640
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->axugeUnit:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {p1, v3}, Lcom/chipsea/view/text/CustomTextView;->setVisibility(I)V

    :goto_133
    return-void
.end method

.method private onDelete(I)V
    .registers 7

    .line 566
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mRoleDataInfos:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RoleDataInfo;

    iput-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->deleteDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    if-eqz v0, :cond_24

    .line 568
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->deleteDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v1

    iget-object v2, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->deleteDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/code/db/RoleDataDBUtil;->findRoleDataByRoleIdAndTime(ILjava/lang/String;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->deleteDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    .line 569
    :cond_24
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->deleteDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    if-nez v0, :cond_29

    return-void

    :cond_29
    const-string v0, "yyyy-MM-dd HH:mm:ss"

    .line 572
    invoke-static {v0}, Lcom/chipsea/code/util/TimeUtil;->getCurrentTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->deleteDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    .line 573
    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    .line 571
    invoke-static {v0, v1}, Lcom/chipsea/code/util/TimeUtil;->getGapDays(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x7

    cmp-long v4, v0, v2

    if-lez v4, :cond_4c

    .line 575
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->context:Landroid/content/Context;

    sget v0, Lcom/leaone/btcontrol/view_library/R$string;->reportUnDelete:I

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_a2

    .line 577
    :cond_4c
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->dataItems:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 578
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mRoleDataInfos:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 579
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->deleteDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getId()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-nez p1, :cond_79

    .line 580
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->context:Landroid/content/Context;

    invoke-static {p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object p1

    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->deleteDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v0

    int-to-long v0, v0

    iget-object v2, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->deleteDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v0, v1, v2}, Lcom/chipsea/code/db/RoleDataDBUtil;->removeRoleData(JLjava/lang/String;)I

    goto :goto_8a

    .line 582
    :cond_79
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->deleteDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleDataInfo;->setIsdelete(I)V

    .line 583
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->context:Landroid/content/Context;

    invoke-static {p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object p1

    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->deleteDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p1, v0}, Lcom/chipsea/code/db/RoleDataDBUtil;->modifyRoleDataByTime(Lcom/chipsea/mode/RoleDataInfo;)I

    .line 585
    :goto_8a
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->deleteDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p1, v0}, Lcom/chipsea/code/engine/DataEngine;->parseDeleteRoleData(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 586
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->dataItems:Ljava/util/List;

    invoke-direct {p0, p1}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->onSwipeDataItems(Ljava/util/List;)V

    .line 587
    invoke-virtual {p0}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->notifyDataSetChanged()V

    .line 588
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->l:Lcom/chipsea/code/listener/OnChangedListener;

    if-eqz p1, :cond_a2

    const/4 v0, 0x0

    const/4 v1, 0x2

    .line 589
    invoke-interface {p1, v0, v1}, Lcom/chipsea/code/listener/OnChangedListener;->OnChanged(Landroid/view/View;I)V

    :cond_a2
    :goto_a2
    return-void
.end method

.method private onRoleData(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 6

    if-eqz p2, :cond_15

    .line 501
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    if-nez v0, :cond_b

    goto :goto_15

    .line 518
    :cond_b
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    iput-object p3, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    goto/16 :goto_bb

    .line 502
    :cond_15
    :goto_15
    new-instance p2, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;-><init>(Lcom/chipsea/view/adapter/DynamicWeightAdapter;Lcom/chipsea/view/adapter/DynamicWeightAdapter$1;)V

    iput-object p2, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    .line 503
    iget-object p2, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mInflater:Landroid/view/LayoutInflater;

    sget v0, Lcom/leaone/btcontrol/view_library/R$layout;->item_swipe:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 504
    iget-object p3, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    sget v0, Lcom/leaone/btcontrol/view_library/R$id;->head_line:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->headLine:Landroid/widget/TextView;

    .line 505
    iget-object p3, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    sget v0, Lcom/leaone/btcontrol/view_library/R$id;->item_swipe_head_name:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/text/CustomTextView;

    iput-object v0, p3, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->nickname:Lcom/chipsea/view/text/CustomTextView;

    .line 506
    iget-object p3, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    sget v0, Lcom/leaone/btcontrol/view_library/R$id;->item_swipe_date:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/text/CustomTextView;

    iput-object v0, p3, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->date:Lcom/chipsea/view/text/CustomTextView;

    .line 507
    iget-object p3, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    sget v0, Lcom/leaone/btcontrol/view_library/R$id;->item_swipe_time:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/text/CustomTextView;

    iput-object v0, p3, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->time:Lcom/chipsea/view/text/CustomTextView;

    .line 508
    iget-object p3, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    sget v0, Lcom/leaone/btcontrol/view_library/R$id;->item_swipe_content_weight_value:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/text/CustomTextView;

    iput-object v0, p3, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->weightValue:Lcom/chipsea/view/text/CustomTextView;

    .line 509
    iget-object p3, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    sget v0, Lcom/leaone/btcontrol/view_library/R$id;->item_swipe_content_weight_unit:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/text/CustomTextView;

    iput-object v0, p3, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->weightUnit:Lcom/chipsea/view/text/CustomTextView;

    .line 510
    iget-object p3, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    sget v0, Lcom/leaone/btcontrol/view_library/R$id;->item_swipe_content_axuge_value:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/text/CustomTextView;

    iput-object v0, p3, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->axugeValue:Lcom/chipsea/view/text/CustomTextView;

    .line 511
    iget-object p3, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    sget v0, Lcom/leaone/btcontrol/view_library/R$id;->item_swipe_content_axuge_unit:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/text/CustomTextView;

    iput-object v0, p3, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->axugeUnit:Lcom/chipsea/view/text/CustomTextView;

    .line 512
    iget-object p3, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    sget v0, Lcom/leaone/btcontrol/view_library/R$id;->item_swipe_head_image:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/CircleImageView;

    iput-object v0, p3, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->headImage:Lcom/chipsea/view/CircleImageView;

    .line 513
    iget-object p3, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    sget v0, Lcom/leaone/btcontrol/view_library/R$id;->head:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p3, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->headLayout:Landroid/widget/RelativeLayout;

    .line 514
    iget-object p3, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    sget v0, Lcom/leaone/btcontrol/view_library/R$id;->item_swipe_delete:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p3, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->deleteButton:Landroid/widget/ImageView;

    .line 515
    iget-object p3, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    sget v0, Lcom/leaone/btcontrol/view_library/R$id;->swipe_view:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    iput-object v0, p3, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->swipeItemLayout:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    .line 516
    iget-object p3, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 520
    :goto_bb
    iget-object p3, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    iget-object p3, p3, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->deleteButton:Landroid/widget/ImageView;

    new-instance v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$2;

    invoke-direct {v0, p0, p1}, Lcom/chipsea/view/adapter/DynamicWeightAdapter$2;-><init>(Lcom/chipsea/view/adapter/DynamicWeightAdapter;I)V

    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 527
    iget-object p3, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    iget-object p3, p3, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->swipeItemLayout:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->setTag(Ljava/lang/Object;)V

    .line 528
    iget-object p3, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    iget-object p3, p3, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->swipeItemLayout:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    new-instance v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$3;

    invoke-direct {v0, p0}, Lcom/chipsea/view/adapter/DynamicWeightAdapter$3;-><init>(Lcom/chipsea/view/adapter/DynamicWeightAdapter;)V

    invoke-virtual {p3, v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 536
    iget-object p3, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->holder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;

    iget-object p3, p3, Lcom/chipsea/view/adapter/DynamicWeightAdapter$ViewHolder;->swipeItemLayout:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    new-instance v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$4;

    invoke-direct {v0, p0}, Lcom/chipsea/view/adapter/DynamicWeightAdapter$4;-><init>(Lcom/chipsea/view/adapter/DynamicWeightAdapter;)V

    invoke-virtual {p3, v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->setDelegate(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BGASwipeItemLayoutDelegate;)V

    .line 554
    invoke-direct {p0, p1}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->initValue(I)V

    return-object p2
.end method

.method private onSwipeDataItems(Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/SwipeDataItem;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_91

    .line 210
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_91

    :cond_a
    const/4 v0, 0x0

    .line 213
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/SwipeDataItem;

    invoke-virtual {v1}, Lcom/chipsea/mode/SwipeDataItem;->getDate()Ljava/lang/String;

    move-result-object v1

    .line 214
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/mode/SwipeDataItem;

    invoke-virtual {v2}, Lcom/chipsea/mode/SwipeDataItem;->getNickName()Ljava/lang/String;

    move-result-object v2

    .line 215
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chipsea/mode/SwipeDataItem;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/SwipeDataItem;->setHasHeadable(Z)V

    const/4 v3, 0x1

    .line 216
    :goto_2a
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_91

    .line 217
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chipsea/mode/SwipeDataItem;

    invoke-virtual {v5}, Lcom/chipsea/mode/SwipeDataItem;->getDate()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6e

    .line 218
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chipsea/mode/SwipeDataItem;

    invoke-virtual {v5}, Lcom/chipsea/mode/SwipeDataItem;->getNickName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5a

    .line 219
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chipsea/mode/SwipeDataItem;

    invoke-virtual {v5, v0}, Lcom/chipsea/mode/SwipeDataItem;->setHasHeadable(Z)V

    goto :goto_8e

    .line 221
    :cond_5a
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/mode/SwipeDataItem;

    invoke-virtual {v2}, Lcom/chipsea/mode/SwipeDataItem;->getNickName()Ljava/lang/String;

    move-result-object v2

    .line 222
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chipsea/mode/SwipeDataItem;

    invoke-virtual {v5, v4}, Lcom/chipsea/mode/SwipeDataItem;->setHasHeadable(Z)V

    goto :goto_8e

    .line 225
    :cond_6e
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/SwipeDataItem;

    invoke-virtual {v1}, Lcom/chipsea/mode/SwipeDataItem;->getNickName()Ljava/lang/String;

    move-result-object v1

    .line 226
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/mode/SwipeDataItem;

    invoke-virtual {v2}, Lcom/chipsea/mode/SwipeDataItem;->getDate()Ljava/lang/String;

    move-result-object v2

    .line 227
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chipsea/mode/SwipeDataItem;

    invoke-virtual {v5, v4}, Lcom/chipsea/mode/SwipeDataItem;->setHasHeadable(Z)V

    move-object v6, v2

    move-object v2, v1

    move-object v1, v6

    :goto_8e
    add-int/lit8 v3, v3, 0x1

    goto :goto_2a

    :cond_91
    :goto_91
    return-void
.end method

.method private onSwipeDatas(Ljava/util/List;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/SwipeDataItem;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_28

    .line 191
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_28

    .line 194
    :cond_9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 195
    :goto_f
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_27

    .line 196
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {p0, v2}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->toSwipeData(Lcom/chipsea/mode/RoleDataInfo;)Lcom/chipsea/mode/SwipeDataItem;

    move-result-object v2

    if-eqz v2, :cond_24

    .line 198
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_24
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_27
    return-object v0

    :cond_28
    :goto_28
    const/4 p1, 0x0

    return-object p1
.end method

.method private onWeightData(Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 11

    .line 293
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mInflater:Landroid/view/LayoutInflater;

    sget v1, Lcom/leaone/btcontrol/view_library/R$layout;->item_swipe_weight:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 294
    new-instance v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;-><init>(Lcom/chipsea/view/adapter/DynamicWeightAdapter;Lcom/chipsea/view/adapter/DynamicWeightAdapter$1;)V

    iput-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    .line 295
    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->item_swipe_weight_state:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->state:Lcom/chipsea/view/text/CustomTextView;

    .line 296
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->item_swipe_weight_value:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->weightValue:Lcom/chipsea/view/text/CustomTextView;

    .line 297
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->item_swipe_weight_unit:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->weightUnit:Lcom/chipsea/view/text/CustomTextView;

    .line 298
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->item_swipe_week_compare_unit:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->lastWeekCompareUnit:Lcom/chipsea/view/text/CustomTextView;

    .line 299
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->item_swipe_week_compare_value:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->lastWeekCompareValue:Lcom/chipsea/view/text/CustomTextView;

    .line 300
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->item_swipe_weight_bmi_value:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->bmi:Lcom/chipsea/view/text/CustomTextView;

    .line 301
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->item_swipe_goal_compare_unit:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->goalCompareUnit:Lcom/chipsea/view/text/CustomTextView;

    .line 302
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->item_swipe_goal_compare_value:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->goalCompareValue:Lcom/chipsea/view/text/CustomTextView;

    .line 303
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->item_swipe_weight_add:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->weightAdd:Landroid/widget/ImageView;

    .line 304
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->item_swipe_weight_state_image:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->stateImage:Landroid/widget/ImageView;

    .line 305
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->item_swipe_weight_gif:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/gif/GifImageView;

    iput-object v1, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->gif:Lcom/chipsea/view/gif/GifImageView;

    .line 306
    invoke-virtual {p0}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->initGif()V

    .line 308
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mRoleDataInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_a8

    .line 309
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->weightValue:Lcom/chipsea/view/text/CustomTextView;

    const-string v1, "0.0"

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_d9

    .line 311
    :cond_a8
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    iget-object v1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mRoleDataInfos:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v1

    iget-object v3, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mRoleDataInfos:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v3}, Lcom/chipsea/mode/RoleDataInfo;->getScaleWeight()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mRoleDataInfos:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v4}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result v4

    invoke-virtual {v0, v1, v3, v4}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v0

    .line 312
    iget-object v1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v1, v1, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->weightValue:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v1, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 314
    :goto_d9
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->weightUnit:Lcom/chipsea/view/text/CustomTextView;

    iget-object v1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->context:Landroid/content/Context;

    sget v3, Lcom/leaone/btcontrol/view_library/R$string;->dynamicCurWeight:I

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->context:Landroid/content/Context;

    iget-object v6, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {v6}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v2

    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 315
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->lastWeekCompareUnit:Lcom/chipsea/view/text/CustomTextView;

    iget-object v1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->context:Landroid/content/Context;

    sget v4, Lcom/leaone/btcontrol/view_library/R$string;->dynamicCompareLastWeek:I

    .line 316
    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-array v4, v3, [Ljava/lang/Object;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "<small>"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v7, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->context:Landroid/content/Context;

    iget-object v8, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    .line 317
    invoke-virtual {v8}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "</small>"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v2

    .line 316
    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 315
    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 318
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->goalCompareUnit:Lcom/chipsea/view/text/CustomTextView;

    iget-object v1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->context:Landroid/content/Context;

    sget v4, Lcom/leaone/btcontrol/view_library/R$string;->dynamicCompareGoal:I

    .line 319
    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-array v4, v3, [Ljava/lang/Object;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->context:Landroid/content/Context;

    iget-object v8, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    .line 320
    invoke-virtual {v8}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v2

    .line 319
    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 318
    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 321
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->weightAdd:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 322
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->state:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 323
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->isBluetoothBounded()Z

    move-result v0

    if-eqz v0, :cond_1e3

    .line 324
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/engine/CsBtEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/CsBtEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/engine/CsBtEngine;->isBluetoothEnable()Z

    move-result v0

    if-eqz v0, :cond_1c9

    .line 325
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->isFatScale()Z

    move-result v0

    if-eqz v0, :cond_1b6

    .line 326
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->stateImage:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/view_library/R$mipmap;->ble_connecting_2:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 327
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->state:Lcom/chipsea/view/text/CustomTextView;

    sget v1, Lcom/leaone/btcontrol/view_library/R$string;->reportStateWatting:I

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    goto :goto_1db

    .line 329
    :cond_1b6
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->stateImage:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/view_library/R$mipmap;->ble_connecting_1:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 330
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->state:Lcom/chipsea/view/text/CustomTextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1db

    .line 333
    :cond_1c9
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->stateImage:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/view_library/R$mipmap;->ble_noconnect:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 334
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->state:Lcom/chipsea/view/text/CustomTextView;

    sget v1, Lcom/leaone/btcontrol/view_library/R$string;->reportStateClose:I

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    .line 336
    :goto_1db
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->state:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, v2}, Lcom/chipsea/view/text/CustomTextView;->setClickable(Z)V

    goto :goto_1fc

    .line 338
    :cond_1e3
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->stateImage:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/view_library/R$mipmap;->ble_connecting_1:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 339
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->state:Lcom/chipsea/view/text/CustomTextView;

    sget v1, Lcom/leaone/btcontrol/view_library/R$string;->reportBoundTip:I

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    .line 340
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->state:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, v3}, Lcom/chipsea/view/text/CustomTextView;->setClickable(Z)V

    .line 342
    :goto_1fc
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->stateImage:Landroid/widget/ImageView;

    iget v1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->imageId:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 343
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->state:Lcom/chipsea/view/text/CustomTextView;

    iget-object v1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->state:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 344
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mRoleDataInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_21c

    new-instance v0, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    goto :goto_224

    :cond_21c
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mRoleDataInfos:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RoleDataInfo;

    :goto_224
    invoke-virtual {p0, v0}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->setCompareData(Lcom/chipsea/mode/RoleDataInfo;)V

    return-object p1
.end method

.method private toSwipeData(Lcom/chipsea/mode/RoleDataInfo;)Lcom/chipsea/mode/SwipeDataItem;
    .registers 7

    .line 239
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mRoleDBUtil:Lcom/chipsea/code/db/RoleDBUtil;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/code/db/RoleDBUtil;->findRoleById(I)Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    if-nez v0, :cond_e

    const/4 p1, 0x0

    return-object p1

    .line 243
    :cond_e
    new-instance v1, Lcom/chipsea/mode/SwipeDataItem;

    invoke-direct {v1}, Lcom/chipsea/mode/SwipeDataItem;-><init>()V

    .line 244
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/SwipeDataItem;->setDate(Ljava/lang/String;)V

    .line 245
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/SwipeDataItem;->setAxunge(F)V

    .line 246
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/SwipeDataItem;->setWeight(F)V

    .line 248
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v2

    const-string v3, "yyyy-MM-dd HH:mm:ss"

    const-string v4, "HH:mm"

    invoke-static {v2, v3, v4}, Lcom/chipsea/code/util/TimeUtil;->dateFormatChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/SwipeDataItem;->setTime(Ljava/lang/String;)V

    .line 249
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/SwipeDataItem;->setNickName(Ljava/lang/String;)V

    .line 250
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getIcon_image_path()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/chipsea/mode/SwipeDataItem;->setImgeUrl(Ljava/lang/String;)V

    .line 251
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleWeight()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/chipsea/mode/SwipeDataItem;->setScaleWeight(Ljava/lang/String;)V

    .line 252
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result p1

    invoke-virtual {v1, p1}, Lcom/chipsea/mode/SwipeDataItem;->setScaleProperty(B)V

    return-object v1
.end method


# virtual methods
.method public closeOpenedSwipeItemLayout()V
    .registers 3

    .line 664
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mOpenedSil:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    .line 665
    invoke-virtual {v1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->close()V

    goto :goto_6

    .line 667
    :cond_16
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mOpenedSil:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public closeOpenedSwipeItemLayoutWithAnim()V
    .registers 3

    .line 657
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mOpenedSil:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    .line 658
    invoke-virtual {v1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->closeWithAnim()V

    goto :goto_6

    .line 660
    :cond_16
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mOpenedSil:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public delete(Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 6

    const/4 v0, 0x0

    .line 107
    :goto_1
    iget-object v1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mRoleDataInfos:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, -0x1

    if-ge v0, v1, :cond_24

    .line 108
    iget-object v1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mRoleDataInfos:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    goto :goto_25

    :cond_21
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_24
    const/4 v0, -0x1

    :goto_25
    if-eq v0, v2, :cond_2a

    .line 114
    invoke-direct {p0, v0}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->onDelete(I)V

    :cond_2a
    return-void
.end method

.method public getCount()I
    .registers 3

    .line 155
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->dataItems:Ljava/util/List;

    const/4 v1, 0x1

    if-nez v0, :cond_6

    goto :goto_b

    :cond_6
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/2addr v1, v0

    :goto_b
    return v1
.end method

.method public getDeleteRoleData()Lcom/chipsea/mode/RoleDataInfo;
    .registers 2

    .line 600
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->deleteDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    return-object v0
.end method

.method public getItem(I)Lcom/chipsea/mode/RoleDataInfo;
    .registers 3

    .line 160
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mRoleDataInfos:Ljava/util/List;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    goto :goto_c

    :cond_6
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/RoleDataInfo;

    :goto_c
    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .registers 2

    .line 50
    invoke-virtual {p0, p1}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->getItem(I)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .registers 4

    int-to-long v0, p1

    return-wide v0
.end method

.method public getItems()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    .line 150
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mRoleDataInfos:Ljava/util/List;

    return-object v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 7

    .line 170
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->emptyView:Landroid/view/View;

    const/4 v1, 0x1

    if-eqz v0, :cond_28

    .line 171
    invoke-virtual {p0}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->getCount()I

    move-result v0

    if-ne v0, v1, :cond_21

    .line 172
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->emptyView:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 173
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->emptyView:Landroid/view/View;

    iget-object v2, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->context:Landroid/content/Context;

    invoke-static {v2}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/code/util/LanguageUIUtil;->getRoleDataEmptyDrawbleResId()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_28

    .line 175
    :cond_21
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->emptyView:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_28
    :goto_28
    if-nez p1, :cond_2f

    .line 179
    invoke-direct {p0, p3}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->onWeightData(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_2f
    sub-int/2addr p1, v1

    .line 181
    invoke-direct {p0, p1, p2, p3}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->onRoleData(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public initGif()V
    .registers 7

    .line 349
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    iget v1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->gifsize:I

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x11

    .line 350
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 351
    iget-object v1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v1, v1, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->gif:Lcom/chipsea/view/gif/GifImageView;

    invoke-virtual {v1, v0}, Lcom/chipsea/view/gif/GifImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 352
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->gif:Lcom/chipsea/view/gif/GifImageView;

    iget-object v1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->context:Landroid/content/Context;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v1, v2}, Lcom/chipsea/code/util/ImageUtil;->dip2px(Landroid/content/Context;F)I

    move-result v1

    iget-object v3, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->context:Landroid/content/Context;

    invoke-static {v3, v2}, Lcom/chipsea/code/util/ImageUtil;->dip2px(Landroid/content/Context;F)I

    move-result v3

    iget-object v4, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->context:Landroid/content/Context;

    invoke-static {v4, v2}, Lcom/chipsea/code/util/ImageUtil;->dip2px(Landroid/content/Context;F)I

    move-result v4

    iget-object v5, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->context:Landroid/content/Context;

    invoke-static {v5, v2}, Lcom/chipsea/code/util/ImageUtil;->dip2px(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v4, v2}, Lcom/chipsea/view/gif/GifImageView;->setPadding(IIII)V

    const/4 v0, 0x0

    .line 355
    :try_start_34
    iget-object v1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "weight.gif"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 356
    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v1

    .line 357
    new-array v1, v1, [B

    .line 358
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    .line 359
    iget-object v2, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v2, v2, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->gif:Lcom/chipsea/view/gif/GifImageView;

    invoke-virtual {v2, v1}, Lcom/chipsea/view/gif/GifImageView;->setBytes([B)V

    .line 360
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_53
    .catch Ljava/io/IOException; {:try_start_34 .. :try_end_53} :catch_5b
    .catchall {:try_start_34 .. :try_end_53} :catchall_59

    if-eqz v0, :cond_69

    .line 366
    :try_start_55
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_58
    .catch Ljava/io/IOException; {:try_start_55 .. :try_end_58} :catch_65

    goto :goto_69

    :catchall_59
    move-exception v1

    goto :goto_6a

    :catch_5b
    move-exception v1

    .line 362
    :try_start_5c
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_5f
    .catchall {:try_start_5c .. :try_end_5f} :catchall_59

    if-eqz v0, :cond_69

    .line 366
    :try_start_61
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_64
    .catch Ljava/io/IOException; {:try_start_61 .. :try_end_64} :catch_65

    goto :goto_69

    :catch_65
    move-exception v0

    .line 368
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_69
    :goto_69
    return-void

    :goto_6a
    if-eqz v0, :cond_74

    .line 366
    :try_start_6c
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_6f
    .catch Ljava/io/IOException; {:try_start_6c .. :try_end_6f} :catch_70

    goto :goto_74

    :catch_70
    move-exception v0

    .line 368
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 369
    :cond_74
    :goto_74
    throw v1
.end method

.method public onBluetoothState(Ljava/lang/String;I)V
    .registers 4

    .line 452
    iput-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->state:Ljava/lang/String;

    .line 453
    iput p2, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->imageId:I

    .line 454
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    if-nez v0, :cond_9

    return-void

    :cond_9
    if-eqz p1, :cond_24

    .line 457
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->isFatScale()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 458
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->state:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, p1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_24

    .line 460
    :cond_1b
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->state:Lcom/chipsea/view/text/CustomTextView;

    const-string v0, ""

    invoke-virtual {p1, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    :cond_24
    :goto_24
    if-eqz p2, :cond_2d

    .line 464
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->stateImage:Landroid/widget/ImageView;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_2d
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 406
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    if-eqz v0, :cond_1f

    .line 407
    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->state:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v0, :cond_11

    .line 408
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->l:Lcom/chipsea/code/listener/OnChangedListener;

    if-eqz v0, :cond_1f

    const/4 v1, 0x0

    .line 409
    invoke-interface {v0, p1, v1}, Lcom/chipsea/code/listener/OnChangedListener;->OnChanged(Landroid/view/View;I)V

    goto :goto_1f

    .line 411
    :cond_11
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->weightAdd:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_1f

    .line 412
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->l:Lcom/chipsea/code/listener/OnChangedListener;

    if-eqz v0, :cond_1f

    const/4 v1, 0x1

    .line 413
    invoke-interface {v0, p1, v1}, Lcom/chipsea/code/listener/OnChangedListener;->OnChanged(Landroid/view/View;I)V

    :cond_1f
    :goto_1f
    return-void
.end method

.method public reLoadData(Ljava/util/List;Ljava/lang/String;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 123
    iput-object p2, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->state:Ljava/lang/String;

    .line 124
    iput p3, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->imageId:I

    .line 125
    iput-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mRoleDataInfos:Ljava/util/List;

    .line 126
    invoke-direct {p0, p1}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->onSwipeDatas(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->dataItems:Ljava/util/List;

    .line 127
    invoke-direct {p0, p1}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->onSwipeDataItems(Ljava/util/List;)V

    .line 128
    invoke-virtual {p0}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setCompareData(Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 4

    .line 474
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    if-nez v0, :cond_5

    return-void

    .line 476
    :cond_5
    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->goalCompareValue:Lcom/chipsea/view/text/CustomTextView;

    iget-object v1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v1, p1}, Lcom/chipsea/code/engine/DataEngine;->getGoalCompare(Lcom/chipsea/mode/RoleDataInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 477
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->lastWeekCompareValue:Lcom/chipsea/view/text/CustomTextView;

    iget-object v1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v1, p1}, Lcom/chipsea/code/engine/DataEngine;->getLastWeekCompare(Lcom/chipsea/mode/RoleDataInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 478
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->isAccountLogined()Z

    move-result v0

    if-eqz v0, :cond_4e

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_2f

    goto :goto_4e

    .line 481
    :cond_2f
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->bmi:Lcom/chipsea/view/text/CustomTextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ""

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_57

    .line 479
    :cond_4e
    :goto_4e
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->bmi:Lcom/chipsea/view/text/CustomTextView;

    const-string v0, "- - "

    invoke-virtual {p1, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    :goto_57
    return-void
.end method

.method public setDynamicState(FF)V
    .registers 7

    .line 426
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    if-eqz v0, :cond_32

    .line 427
    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->weightValue:Lcom/chipsea/view/text/CustomTextView;

    iget-object v1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->format:Ljava/text/DecimalFormat;

    float-to-double v2, p1

    invoke-virtual {v1, v2, v3}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 428
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p1}, Lcom/chipsea/code/engine/DataEngine;->isAccountLogined()Z

    move-result p1

    if-eqz p1, :cond_32

    .line 429
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->bmi:Lcom/chipsea/view/text/CustomTextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ""

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    :cond_32
    return-void
.end method

.method public setDynamicState(Ljava/lang/String;F)V
    .registers 4

    .line 436
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    if-eqz v0, :cond_2b

    .line 437
    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->weightValue:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, p1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 438
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p1}, Lcom/chipsea/code/engine/DataEngine;->isAccountLogined()Z

    move-result p1

    if-eqz p1, :cond_2b

    .line 439
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->bmi:Lcom/chipsea/view/text/CustomTextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ""

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2b
    return-void
.end method

.method public setEmptyVIew(Landroid/view/View;)V
    .registers 2

    .line 97
    iput-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->emptyView:Landroid/view/View;

    return-void
.end method

.method public setOnChangedListener(Lcom/chipsea/code/listener/OnChangedListener;)V
    .registers 2

    .line 397
    iput-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->l:Lcom/chipsea/code/listener/OnChangedListener;

    return-void
.end method

.method public setOnswipeItemClicklisenter(Lcom/chipsea/code/listener/OnswipeItemClicklisenter;)V
    .registers 2

    .line 401
    iput-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->onswipeItemClicklisenter:Lcom/chipsea/code/listener/OnswipeItemClicklisenter;

    return-void
.end method

.method public startGif()V
    .registers 3

    .line 375
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->gif:Lcom/chipsea/view/gif/GifImageView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/gif/GifImageView;->setRepeatCount(I)V

    .line 376
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->gif:Lcom/chipsea/view/gif/GifImageView;

    invoke-virtual {v0}, Lcom/chipsea/view/gif/GifImageView;->startAnimation()V

    .line 377
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->wHolder:Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->gif:Lcom/chipsea/view/gif/GifImageView;

    new-instance v1, Lcom/chipsea/view/adapter/DynamicWeightAdapter$1;

    invoke-direct {v1, p0}, Lcom/chipsea/view/adapter/DynamicWeightAdapter$1;-><init>(Lcom/chipsea/view/adapter/DynamicWeightAdapter;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/view/gif/GifImageView;->setOnFrameAvailable(Lcom/chipsea/view/gif/GifImageView$OnFrameAvailable;)V

    return-void
.end method

.method public upData(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;)V"
        }
    .end annotation

    .line 137
    invoke-direct {p0, p1}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->onSwipeDatas(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 138
    iget-object v1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->dataItems:Ljava/util/List;

    if-nez v1, :cond_f

    .line 139
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->dataItems:Ljava/util/List;

    :cond_f
    if-eqz v0, :cond_21

    .line 141
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_21

    .line 142
    iget-object v1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->mRoleDataInfos:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 143
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->dataItems:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 145
    :cond_21
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->dataItems:Ljava/util/List;

    invoke-direct {p0, p1}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->onSwipeDataItems(Ljava/util/List;)V

    .line 146
    invoke-virtual {p0}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->notifyDataSetChanged()V

    return-void
.end method
