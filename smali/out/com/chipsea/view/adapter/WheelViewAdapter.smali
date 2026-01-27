.class public Lcom/chipsea/view/adapter/WheelViewAdapter;
.super Landroid/widget/BaseAdapter;
.source "WheelViewAdapter.java"


# instance fields
.field private context:Landroid/content/Context;

.field private gravity:I

.field private mCenterColor:I

.field private mCenterIndex:I

.field private mHeight:I

.field private mHeightSelected:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mOthersColor:I


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .registers 5

    .line 27
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, -0x1

    .line 21
    iput v0, p0, Lcom/chipsea/view/adapter/WheelViewAdapter;->mCenterIndex:I

    const/16 v0, 0x5a

    .line 25
    iput v0, p0, Lcom/chipsea/view/adapter/WheelViewAdapter;->mHeight:I

    .line 28
    iput-object p1, p0, Lcom/chipsea/view/adapter/WheelViewAdapter;->context:Landroid/content/Context;

    const/high16 v0, 0x42200000    # 40.0f

    .line 29
    invoke-static {p1, v0}, Lcom/chipsea/code/util/ImageUtil;->dip2px(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/chipsea/view/adapter/WheelViewAdapter;->mHeight:I

    .line 30
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/chipsea/view/adapter/WheelViewAdapter;->mHeightSelected:Ljava/util/List;

    :goto_1b
    if-gt p2, p3, :cond_29

    .line 32
    iget-object p1, p0, Lcom/chipsea/view/adapter/WheelViewAdapter;->mHeightSelected:Ljava/util/List;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_1b

    :cond_29
    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 2

    .line 38
    iget-object v0, p0, Lcom/chipsea/view/adapter/WheelViewAdapter;->mHeightSelected:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 3

    .line 43
    iget-object v0, p0, Lcom/chipsea/view/adapter/WheelViewAdapter;->mHeightSelected:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .registers 4

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 7

    if-nez p2, :cond_18

    .line 75
    new-instance p2, Lcom/chipsea/view/text/CustomTextView;

    iget-object p3, p0, Lcom/chipsea/view/adapter/WheelViewAdapter;->context:Landroid/content/Context;

    invoke-direct {p2, p3}, Lcom/chipsea/view/text/CustomTextView;-><init>(Landroid/content/Context;)V

    .line 76
    new-instance p3, Lcom/chipsea/view/wheel/TosGallery$LayoutParams;

    const/4 v0, -0x1

    iget v1, p0, Lcom/chipsea/view/adapter/WheelViewAdapter;->mHeight:I

    invoke-direct {p3, v0, v1}, Lcom/chipsea/view/wheel/TosGallery$LayoutParams;-><init>(II)V

    .line 77
    invoke-virtual {p2, p3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    move-object p3, p2

    check-cast p3, Lcom/chipsea/view/text/CustomTextView;

    goto :goto_19

    :cond_18
    const/4 p3, 0x0

    .line 81
    :goto_19
    iget-object v0, p0, Lcom/chipsea/view/adapter/WheelViewAdapter;->mHeightSelected:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0xa

    if-ge v0, v1, :cond_3f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/view/adapter/WheelViewAdapter;->mHeightSelected:Ljava/util/List;

    .line 82
    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    goto :goto_54

    :cond_3f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/chipsea/view/adapter/WheelViewAdapter;->mHeightSelected:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    :goto_54
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez p3, :cond_5d

    .line 84
    move-object p3, p2

    check-cast p3, Lcom/chipsea/view/text/CustomTextView;

    :cond_5d
    const/4 v1, 0x1

    const/high16 v2, 0x41a80000    # 21.0f

    .line 86
    invoke-virtual {p3, v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setTextSize(IF)V

    .line 88
    iget v1, p0, Lcom/chipsea/view/adapter/WheelViewAdapter;->gravity:I

    invoke-virtual {p3, v1}, Lcom/chipsea/view/text/CustomTextView;->setGravity(I)V

    .line 89
    iget v1, p0, Lcom/chipsea/view/adapter/WheelViewAdapter;->mCenterIndex:I

    if-ne v1, p1, :cond_72

    .line 90
    iget p1, p0, Lcom/chipsea/view/adapter/WheelViewAdapter;->mCenterColor:I

    invoke-virtual {p3, p1}, Lcom/chipsea/view/text/CustomTextView;->setTextColor(I)V

    goto :goto_77

    .line 92
    :cond_72
    iget p1, p0, Lcom/chipsea/view/adapter/WheelViewAdapter;->mOthersColor:I

    invoke-virtual {p3, p1}, Lcom/chipsea/view/text/CustomTextView;->setTextColor(I)V

    .line 94
    :goto_77
    invoke-virtual {p3, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method

.method public setDateRanger(I)V
    .registers 5

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/view/adapter/WheelViewAdapter;->mHeightSelected:Ljava/util/List;

    const/4 v0, 0x1

    :goto_8
    if-gt v0, p1, :cond_16

    .line 65
    iget-object v1, p0, Lcom/chipsea/view/adapter/WheelViewAdapter;->mHeightSelected:Ljava/util/List;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 67
    :cond_16
    invoke-virtual {p0}, Lcom/chipsea/view/adapter/WheelViewAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setGravity(I)V
    .registers 2

    .line 59
    iput p1, p0, Lcom/chipsea/view/adapter/WheelViewAdapter;->gravity:I

    return-void
.end method

.method public setTextColor(III)V
    .registers 4

    .line 52
    iput p1, p0, Lcom/chipsea/view/adapter/WheelViewAdapter;->mCenterIndex:I

    .line 53
    iput p2, p0, Lcom/chipsea/view/adapter/WheelViewAdapter;->mCenterColor:I

    .line 54
    iput p3, p0, Lcom/chipsea/view/adapter/WheelViewAdapter;->mOthersColor:I

    .line 55
    invoke-virtual {p0}, Lcom/chipsea/view/adapter/WheelViewAdapter;->notifyDataSetChanged()V

    return-void
.end method
