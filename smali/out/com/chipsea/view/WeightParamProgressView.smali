.class public Lcom/chipsea/view/WeightParamProgressView;
.super Landroid/widget/LinearLayout;
.source "WeightParamProgressView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/view/WeightParamProgressView$ViewHolder;
    }
.end annotation


# instance fields
.field protected mContext:Landroid/content/Context;

.field private mInflater:Landroid/view/LayoutInflater;

.field private mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

.field private totalWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 31
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 32
    invoke-direct {p0, p1}, Lcom/chipsea/view/WeightParamProgressView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 36
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 37
    invoke-direct {p0, p1}, Lcom/chipsea/view/WeightParamProgressView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 42
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 43
    invoke-direct {p0, p1}, Lcom/chipsea/view/WeightParamProgressView;->init(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/view/WeightParamProgressView;)Lcom/chipsea/view/WeightParamProgressView$ViewHolder;
    .registers 1

    .line 24
    iget-object p0, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    return-object p0
.end method

.method static synthetic access$100(Lcom/chipsea/view/WeightParamProgressView;)I
    .registers 1

    .line 24
    iget p0, p0, Lcom/chipsea/view/WeightParamProgressView;->totalWidth:I

    return p0
.end method

.method static synthetic access$102(Lcom/chipsea/view/WeightParamProgressView;I)I
    .registers 2

    .line 24
    iput p1, p0, Lcom/chipsea/view/WeightParamProgressView;->totalWidth:I

    return p1
.end method

.method static synthetic access$200(Lcom/chipsea/view/WeightParamProgressView;FFFFFF)F
    .registers 7

    .line 24
    invoke-direct/range {p0 .. p6}, Lcom/chipsea/view/WeightParamProgressView;->calculatePogress4(FFFFFF)F

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/chipsea/view/WeightParamProgressView;FFFFFFF)F
    .registers 8

    .line 24
    invoke-direct/range {p0 .. p7}, Lcom/chipsea/view/WeightParamProgressView;->calculatePogress5(FFFFFFF)F

    move-result p0

    return p0
.end method

.method static synthetic access$400(Lcom/chipsea/view/WeightParamProgressView;FFFFFFFF)F
    .registers 9

    .line 24
    invoke-direct/range {p0 .. p8}, Lcom/chipsea/view/WeightParamProgressView;->calculatePogress6(FFFFFFFF)F

    move-result p0

    return p0
.end method

.method private calculatePogress4(FFFFFF)F
    .registers 8

    cmpg-float v0, p1, p2

    if-gtz v0, :cond_6

    const/4 p1, 0x0

    return p1

    :cond_6
    cmpl-float v0, p1, p5

    if-lez v0, :cond_f

    const/high16 p1, 0x40400000    # 3.0f

    mul-float p6, p6, p1

    return p6

    :cond_f
    cmpg-float v0, p1, p3

    if-gtz v0, :cond_19

    sub-float/2addr p1, p2

    mul-float p1, p1, p6

    sub-float/2addr p3, p2

    div-float/2addr p1, p3

    return p1

    :cond_19
    cmpg-float p2, p1, p4

    if-gtz p2, :cond_24

    sub-float/2addr p1, p3

    mul-float p1, p1, p6

    sub-float/2addr p4, p3

    div-float/2addr p1, p4

    add-float/2addr p1, p6

    return p1

    :cond_24
    sub-float/2addr p1, p4

    mul-float p1, p1, p6

    sub-float/2addr p5, p4

    div-float/2addr p1, p5

    const/high16 p2, 0x40000000    # 2.0f

    mul-float p6, p6, p2

    add-float/2addr p1, p6

    return p1
.end method

.method private calculatePogress5(FFFFFFF)F
    .registers 9

    cmpg-float v0, p1, p2

    if-gtz v0, :cond_6

    const/4 p1, 0x0

    return p1

    :cond_6
    cmpl-float v0, p1, p6

    if-lez v0, :cond_f

    const/high16 p1, 0x40800000    # 4.0f

    mul-float p7, p7, p1

    return p7

    :cond_f
    cmpg-float v0, p1, p3

    if-gtz v0, :cond_19

    sub-float/2addr p1, p2

    mul-float p1, p1, p7

    sub-float/2addr p3, p2

    div-float/2addr p1, p3

    return p1

    :cond_19
    cmpg-float p2, p1, p4

    if-gtz p2, :cond_24

    sub-float/2addr p1, p3

    mul-float p1, p1, p7

    sub-float/2addr p4, p3

    div-float/2addr p1, p4

    add-float/2addr p1, p7

    return p1

    :cond_24
    cmpg-float p2, p1, p5

    if-gtz p2, :cond_33

    sub-float/2addr p1, p4

    mul-float p1, p1, p7

    sub-float/2addr p5, p4

    div-float/2addr p1, p5

    const/high16 p2, 0x40000000    # 2.0f

    mul-float p7, p7, p2

    add-float/2addr p1, p7

    return p1

    :cond_33
    sub-float/2addr p1, p5

    mul-float p1, p1, p7

    sub-float/2addr p6, p5

    div-float/2addr p1, p6

    const/high16 p2, 0x40400000    # 3.0f

    mul-float p7, p7, p2

    add-float/2addr p1, p7

    return p1
.end method

.method private calculatePogress6(FFFFFFFF)F
    .registers 10

    cmpg-float v0, p1, p2

    if-gtz v0, :cond_6

    const/4 p1, 0x0

    return p1

    :cond_6
    cmpl-float v0, p1, p7

    if-lez v0, :cond_f

    const/high16 p1, 0x40a00000    # 5.0f

    mul-float p8, p8, p1

    return p8

    :cond_f
    cmpg-float v0, p1, p3

    if-gtz v0, :cond_19

    sub-float/2addr p1, p2

    mul-float p1, p1, p8

    sub-float/2addr p3, p2

    div-float/2addr p1, p3

    return p1

    :cond_19
    cmpg-float p2, p1, p4

    if-gtz p2, :cond_24

    sub-float/2addr p1, p3

    mul-float p1, p1, p8

    sub-float/2addr p4, p3

    div-float/2addr p1, p4

    add-float/2addr p1, p8

    return p1

    :cond_24
    cmpg-float p2, p1, p5

    if-gtz p2, :cond_33

    sub-float/2addr p1, p4

    mul-float p1, p1, p8

    sub-float/2addr p5, p4

    div-float/2addr p1, p5

    const/high16 p2, 0x40000000    # 2.0f

    mul-float p8, p8, p2

    add-float/2addr p1, p8

    return p1

    :cond_33
    cmpg-float p2, p1, p6

    if-gtz p2, :cond_42

    sub-float/2addr p1, p5

    mul-float p1, p1, p8

    sub-float/2addr p6, p5

    div-float/2addr p1, p6

    const/high16 p2, 0x40400000    # 3.0f

    mul-float p8, p8, p2

    add-float/2addr p1, p8

    return p1

    :cond_42
    sub-float/2addr p1, p6

    mul-float p1, p1, p8

    sub-float/2addr p7, p6

    div-float/2addr p1, p7

    const/high16 p2, 0x40800000    # 4.0f

    mul-float p8, p8, p2

    add-float/2addr p1, p8

    return p1
.end method

.method private init(Landroid/content/Context;)V
    .registers 4

    .line 49
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mInflater:Landroid/view/LayoutInflater;

    .line 50
    sget v0, Lcom/leaone/btcontrol/view_library/R$layout;->item_weight_param:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x1

    .line 51
    invoke-virtual {p0, v0}, Lcom/chipsea/view/WeightParamProgressView;->setOrientation(I)V

    .line 52
    new-instance v0, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    invoke-direct {v0, p0}, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;-><init>(Lcom/chipsea/view/WeightParamProgressView;)V

    iput-object v0, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    .line 53
    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->progress_father_ll:I

    invoke-virtual {p0, v1}, Lcom/chipsea/view/WeightParamProgressView;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    iput-object v1, v0, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->fatherLL:Landroid/widget/FrameLayout;

    .line 54
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->progress_standard:I

    .line 55
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressBg:Landroid/widget/ImageView;

    .line 56
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->progress_percent1:I

    .line 57
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->percent1:Landroid/widget/TextView;

    .line 58
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->progress_percent2:I

    .line 59
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->percent2:Landroid/widget/TextView;

    .line 60
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->progress_percent3:I

    .line 61
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->percent3:Landroid/widget/TextView;

    .line 62
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->progress_percent4:I

    .line 63
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->percent4:Landroid/widget/TextView;

    .line 64
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->progress_standard_name1:I

    .line 65
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name1:Landroid/widget/TextView;

    .line 66
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->progress_standard_name2:I

    .line 67
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name2:Landroid/widget/TextView;

    .line 68
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->progress_standard_name3:I

    .line 69
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name3:Landroid/widget/TextView;

    .line 70
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->progress_standard_name4:I

    .line 71
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name4:Landroid/widget/TextView;

    .line 72
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->progress_standard_name5:I

    .line 73
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name5:Landroid/widget/TextView;

    .line 74
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->progress_point:I

    .line 75
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressPoint:Landroid/widget/ImageView;

    .line 76
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->progress_fl:I

    .line 77
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, v0, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressFL:Landroid/widget/LinearLayout;

    .line 80
    invoke-virtual {p0, p1}, Lcom/chipsea/view/WeightParamProgressView;->addView(Landroid/view/View;)V

    .line 83
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressFL:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    .line 84
    new-instance v0, Lcom/chipsea/view/WeightParamProgressView$1;

    invoke-direct {v0, p0}, Lcom/chipsea/view/WeightParamProgressView$1;-><init>(Lcom/chipsea/view/WeightParamProgressView;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    return-void
.end method


# virtual methods
.method public setPercent(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 162
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->percent1:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 163
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->percent2:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 164
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->percent3:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public setPercent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 175
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->percent1:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 176
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->percent2:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 177
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->percent3:Landroid/widget/TextView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 178
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->percent3:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setPercent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 182
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->percent1:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 183
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->percent2:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 184
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->percent3:Landroid/widget/TextView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 185
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->percent3:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 186
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->percent4:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 187
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->percent4:Landroid/widget/TextView;

    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setPosinVisibility(I)V
    .registers 3

    .line 100
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    if-eqz v0, :cond_9

    .line 101
    iget-object v0, v0, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressPoint:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_9
    return-void
.end method

.method public setProgress(Landroid/content/Context;F)V
    .registers 5

    .line 196
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/view_library/R$mipmap;->flage_one:I

    invoke-static {p1, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 197
    iget v0, p0, Lcom/chipsea/view/WeightParamProgressView;->totalWidth:I

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_1e

    .line 198
    iget p2, p0, Lcom/chipsea/view/WeightParamProgressView;->totalWidth:I

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    sub-int/2addr p2, p1

    int-to-float p2, p2

    :cond_1e
    const/4 p1, 0x0

    cmpg-float v0, p2, p1

    if-gez v0, :cond_24

    const/4 p2, 0x0

    .line 203
    :cond_24
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressPoint:Landroid/widget/ImageView;

    if-eqz p1, :cond_3e

    .line 204
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressPoint:Landroid/widget/ImageView;

    .line 205
    invoke-virtual {p1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    float-to-int p2, p2

    .line 206
    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 207
    iget-object p2, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p2, p2, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressPoint:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_3e
    return-void
.end method

.method public setProgress3(FFFFF)V
    .registers 15

    .line 263
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v8, Lcom/chipsea/view/WeightParamProgressView$2;

    move-object v1, v8

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/chipsea/view/WeightParamProgressView$2;-><init>(Lcom/chipsea/view/WeightParamProgressView;FFFFF)V

    const-wide/16 p1, 0xc8

    invoke-virtual {v0, v8, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public setProgress4(FFFFFF)V
    .registers 17

    .line 281
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v9, Lcom/chipsea/view/WeightParamProgressView$3;

    move-object v1, v9

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    move/from16 v8, p6

    invoke-direct/range {v1 .. v8}, Lcom/chipsea/view/WeightParamProgressView$3;-><init>(Lcom/chipsea/view/WeightParamProgressView;FFFFFF)V

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v9, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public setProgress5(FFFFFFF)V
    .registers 19

    .line 299
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v10, Lcom/chipsea/view/WeightParamProgressView$4;

    move-object v1, v10

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    invoke-direct/range {v1 .. v9}, Lcom/chipsea/view/WeightParamProgressView$4;-><init>(Lcom/chipsea/view/WeightParamProgressView;FFFFFFF)V

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v10, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public setProgressBackgound(I)V
    .registers 3

    .line 110
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressBg:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    return-void
.end method

.method public setStandardName(III)V
    .registers 5

    .line 149
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name1:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    .line 150
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name2:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    .line 151
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name3:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(I)V

    .line 152
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name4:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public setStandardName(IIII)V
    .registers 6

    .line 123
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name1:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    .line 124
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name2:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    .line 125
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name3:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(I)V

    .line 126
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name4:Landroid/widget/TextView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 127
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name4:Landroid/widget/TextView;

    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method public setStandardName(IIIII)V
    .registers 7

    .line 132
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name1:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    .line 133
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name2:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    .line 134
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name3:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(I)V

    .line 135
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name4:Landroid/widget/TextView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 136
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name4:Landroid/widget/TextView;

    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setText(I)V

    .line 137
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name5:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 138
    iget-object p1, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name5:Landroid/widget/TextView;

    invoke-virtual {p1, p5}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method public setValueText(Landroid/content/Context;IFFFFFFF)V
    .registers 10

    const/4 p4, 0x4

    const/4 p9, 0x3

    if-ne p2, p9, :cond_4d

    cmpg-float p2, p3, p5

    if-gez p2, :cond_1b

    .line 219
    iget-object p2, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p2, p2, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressPoint:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget p5, Lcom/leaone/btcontrol/view_library/R$mipmap;->flage_one:I

    invoke-static {p3, p5}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto/16 :goto_128

    :cond_1b
    cmpl-float p2, p3, p5

    if-ltz p2, :cond_36

    cmpg-float p2, p3, p6

    if-gtz p2, :cond_36

    .line 221
    iget-object p2, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p2, p2, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressPoint:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget p5, Lcom/leaone/btcontrol/view_library/R$mipmap;->flage_two:I

    invoke-static {p3, p5}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto/16 :goto_128

    :cond_36
    cmpl-float p2, p3, p6

    if-lez p2, :cond_128

    .line 223
    iget-object p2, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p2, p2, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressPoint:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget p5, Lcom/leaone/btcontrol/view_library/R$mipmap;->flage_three:I

    invoke-static {p3, p5}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto/16 :goto_128

    :cond_4d
    if-ne p2, p4, :cond_af

    cmpg-float p2, p3, p5

    if-gez p2, :cond_66

    .line 228
    iget-object p2, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p2, p2, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressPoint:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget p5, Lcom/leaone/btcontrol/view_library/R$mipmap;->flage_one:I

    invoke-static {p3, p5}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto/16 :goto_128

    :cond_66
    cmpl-float p2, p3, p5

    if-ltz p2, :cond_81

    cmpg-float p2, p3, p6

    if-gez p2, :cond_81

    .line 230
    iget-object p2, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p2, p2, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressPoint:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget p5, Lcom/leaone/btcontrol/view_library/R$mipmap;->flage_two:I

    invoke-static {p3, p5}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto/16 :goto_128

    :cond_81
    cmpl-float p2, p3, p6

    if-ltz p2, :cond_9c

    cmpg-float p2, p3, p7

    if-gez p2, :cond_9c

    .line 232
    iget-object p2, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p2, p2, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressPoint:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget p5, Lcom/leaone/btcontrol/view_library/R$mipmap;->flage_three:I

    invoke-static {p3, p5}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto/16 :goto_128

    .line 234
    :cond_9c
    iget-object p2, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p2, p2, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressPoint:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget p5, Lcom/leaone/btcontrol/view_library/R$mipmap;->flage_sex:I

    invoke-static {p3, p5}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto/16 :goto_128

    :cond_af
    cmpg-float p2, p3, p5

    if-gez p2, :cond_c5

    .line 239
    iget-object p2, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p2, p2, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressPoint:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget p5, Lcom/leaone/btcontrol/view_library/R$mipmap;->flage_two:I

    invoke-static {p3, p5}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_128

    :cond_c5
    cmpl-float p2, p3, p5

    if-ltz p2, :cond_df

    cmpg-float p2, p3, p6

    if-gez p2, :cond_df

    .line 241
    iget-object p2, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p2, p2, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressPoint:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget p5, Lcom/leaone/btcontrol/view_library/R$mipmap;->flage_three:I

    invoke-static {p3, p5}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_128

    :cond_df
    cmpl-float p2, p3, p6

    if-ltz p2, :cond_f9

    cmpg-float p2, p3, p7

    if-gez p2, :cond_f9

    .line 243
    iget-object p2, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p2, p2, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressPoint:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget p5, Lcom/leaone/btcontrol/view_library/R$mipmap;->flage_four:I

    invoke-static {p3, p5}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_128

    :cond_f9
    cmpl-float p2, p3, p7

    if-ltz p2, :cond_113

    cmpg-float p2, p3, p8

    if-gez p2, :cond_113

    .line 245
    iget-object p2, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p2, p2, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressPoint:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget p5, Lcom/leaone/btcontrol/view_library/R$mipmap;->flage_five:I

    invoke-static {p3, p5}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_128

    :cond_113
    cmpl-float p2, p3, p8

    if-ltz p2, :cond_128

    .line 247
    iget-object p2, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p2, p2, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressPoint:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget p5, Lcom/leaone/btcontrol/view_library/R$mipmap;->flage_seven:I

    invoke-static {p3, p5}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 251
    :cond_128
    :goto_128
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const/16 p2, 0x9

    new-array p2, p2, [Landroid/widget/TextView;

    const/4 p3, 0x0

    iget-object p5, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p5, p5, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->percent1:Landroid/widget/TextView;

    aput-object p5, p2, p3

    const/4 p3, 0x1

    iget-object p5, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p5, p5, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->percent2:Landroid/widget/TextView;

    aput-object p5, p2, p3

    const/4 p3, 0x2

    iget-object p5, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p5, p5, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->percent3:Landroid/widget/TextView;

    aput-object p5, p2, p3

    iget-object p3, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p3, p3, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->percent4:Landroid/widget/TextView;

    aput-object p3, p2, p9

    iget-object p3, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p3, p3, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name1:Landroid/widget/TextView;

    aput-object p3, p2, p4

    const/4 p3, 0x5

    iget-object p4, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p4, p4, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name2:Landroid/widget/TextView;

    aput-object p4, p2, p3

    const/4 p3, 0x6

    iget-object p4, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p4, p4, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name3:Landroid/widget/TextView;

    aput-object p4, p2, p3

    const/4 p3, 0x7

    iget-object p4, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p4, p4, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name4:Landroid/widget/TextView;

    aput-object p4, p2, p3

    const/16 p3, 0x8

    iget-object p4, p0, Lcom/chipsea/view/WeightParamProgressView;->mViewHolder:Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    iget-object p4, p4, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->name5:Landroid/widget/TextView;

    aput-object p4, p2, p3

    invoke-static {p1, p2}, Lcom/chipsea/view/utils/FontUtils;->setTextTypeFace(Landroid/content/Context;[Landroid/widget/TextView;)V

    return-void
.end method
