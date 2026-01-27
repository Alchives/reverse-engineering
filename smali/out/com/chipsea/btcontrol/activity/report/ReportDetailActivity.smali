.class public Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;
.super Landroidx/fragment/app/FragmentActivity;
.source "ReportDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$DetailOnPageChangeListener;,
        Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$DetailFragmentPagerAdapter;,
        Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "ReportDetailActivity"


# instance fields
.field private index:I

.field public mDataEngine:Lcom/chipsea/code/engine/DataEngine;

.field private mDataItemInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chipsea/mode/DetailDataItemInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mFragments:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/Fragment;",
            ">;"
        }
    .end annotation
.end field

.field private mPoints:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private mRoleInfo:Lcom/chipsea/mode/RoleInfo;

.field private mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

.field private mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;)Ljava/util/ArrayList;
    .registers 1

    .line 42
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$202(Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;I)I
    .registers 2

    .line 42
    iput p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->index:I

    return p1
.end method

.method static synthetic access$300(Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;)V
    .registers 1

    .line 42
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->initState()V

    return-void
.end method

.method private iniValue()V
    .registers 3

    .line 328
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    if-nez v0, :cond_5

    return-void

    .line 330
    :cond_5
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->title:Lcom/chipsea/view/text/CustomTextView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    if-nez v1, :cond_10

    const-string v1, ""

    goto :goto_14

    :cond_10
    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v1

    :goto_14
    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 331
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->initState()V

    return-void
.end method

.method private initState()V
    .registers 5

    .line 335
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataItemInfos:Ljava/util/List;

    iget v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->index:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/DetailDataItemInfo;

    .line 336
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->bg:Landroid/widget/ImageView;

    invoke-virtual {v0}, Lcom/chipsea/mode/DetailDataItemInfo;->getBgId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 337
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->tag:Landroid/widget/ImageView;

    invoke-virtual {v0}, Lcom/chipsea/mode/DetailDataItemInfo;->getImageId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 338
    invoke-virtual {v0}, Lcom/chipsea/mode/DetailDataItemInfo;->getValue()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-nez v1, :cond_3c

    .line 339
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    sget v2, Lcom/leaone/btcontrol/main/R$string;->reportNoData:I

    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    .line 340
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    const/16 v2, 0x32

    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setTextSize(I)V

    goto :goto_75

    .line 342
    :cond_3c
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    const/16 v2, 0x7a

    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setTextSize(I)V

    .line 343
    invoke-virtual {v0}, Lcom/chipsea/mode/DetailDataItemInfo;->getDisplayValue()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_57

    .line 344
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0}, Lcom/chipsea/mode/DetailDataItemInfo;->getDisplayValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_75

    .line 346
    :cond_57
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/chipsea/mode/DetailDataItemInfo;->getValue()F

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 349
    :goto_75
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->unit:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0}, Lcom/chipsea/mode/DetailDataItemInfo;->getUnit()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 350
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->bg:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/main/R$anim;->upgrade_alpha_out:I

    invoke-static {p0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    .line 351
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->tag:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/main/R$anim;->upgrade_alpha_out:I

    invoke-static {p0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    .line 352
    iget v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->index:I

    invoke-direct {p0, v0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->setPoint(I)V

    return-void
.end method

.method private initView()V
    .registers 4

    .line 78
    new-instance v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$1;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    .line 79
    sget v1, Lcom/leaone/btcontrol/main/R$id;->report_detail_viewpager:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/viewpager/widget/ViewPager;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->detail:Landroidx/viewpager/widget/ViewPager;

    .line 80
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->detail_back:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->back:Landroid/widget/ImageView;

    .line 81
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->detail_text:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->title:Lcom/chipsea/view/text/CustomTextView;

    .line 82
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->detail_value:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    .line 83
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->detail_unit:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->unit:Lcom/chipsea/view/text/CustomTextView;

    .line 84
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->detail_tag_image:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->tag:Landroid/widget/ImageView;

    .line 85
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->contentLinearLayout:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->contentLinearLayout:Landroid/widget/LinearLayout;

    .line 86
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->detail_bg:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->bg:Landroid/widget/ImageView;

    .line 87
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->slide_layout:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/SildingFinishLayout;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->sildingFinishLayout:Lcom/chipsea/view/SildingFinishLayout;

    .line 88
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->detail_point1:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point1:Landroid/widget/TextView;

    .line 89
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->detail_point2:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point2:Landroid/widget/TextView;

    .line 90
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->detail_point3:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point3:Landroid/widget/TextView;

    .line 91
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->detail_point4:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point4:Landroid/widget/TextView;

    .line 92
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->detail_point5:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point5:Landroid/widget/TextView;

    .line 93
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->detail_point6:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point6:Landroid/widget/TextView;

    .line 94
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->detail_point7:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point7:Landroid/widget/TextView;

    .line 95
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->detail_point8:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point8:Landroid/widget/TextView;

    .line 96
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->detail_point9:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point9:Landroid/widget/TextView;

    .line 97
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->detail_point10:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point10:Landroid/widget/TextView;

    .line 99
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mPoints:Ljava/util/List;

    .line 100
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point1:Landroid/widget/TextView;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mPoints:Ljava/util/List;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point2:Landroid/widget/TextView;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 102
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mPoints:Ljava/util/List;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point3:Landroid/widget/TextView;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 103
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mPoints:Ljava/util/List;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point4:Landroid/widget/TextView;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 104
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mPoints:Ljava/util/List;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point5:Landroid/widget/TextView;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 105
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mPoints:Ljava/util/List;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point6:Landroid/widget/TextView;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 106
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mPoints:Ljava/util/List;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point7:Landroid/widget/TextView;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 107
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mPoints:Ljava/util/List;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point8:Landroid/widget/TextView;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 108
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mPoints:Ljava/util/List;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point9:Landroid/widget/TextView;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 109
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mPoints:Ljava/util/List;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point10:Landroid/widget/TextView;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 110
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataItemInfos:Ljava/util/List;

    .line 111
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    .line 112
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->tidyTypeData()V

    .line 113
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->detail:Landroidx/viewpager/widget/ViewPager;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setOffscreenPageLimit(I)V

    .line 114
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->detail:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$DetailFragmentPagerAdapter;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$DetailFragmentPagerAdapter;-><init>(Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;Landroidx/fragment/app/FragmentManager;)V

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 115
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->detail:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Lcom/chipsea/btcontrol/adapter/DetailPageTransformer;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/adapter/DetailPageTransformer;-><init>()V

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroidx/viewpager/widget/ViewPager;->setPageTransformer(ZLandroidx/viewpager/widget/ViewPager$PageTransformer;)V

    .line 116
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->detail:Landroidx/viewpager/widget/ViewPager;

    iget v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->index:I

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 117
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->detail:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$DetailOnPageChangeListener;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$DetailOnPageChangeListener;-><init>(Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;)V

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 119
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->back:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 120
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->sildingFinishLayout:Lcom/chipsea/view/SildingFinishLayout;

    new-instance v1, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$1;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$1;-><init>(Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/view/SildingFinishLayout;->setOnSildingFinishListener(Lcom/chipsea/view/SildingFinishLayout$OnSildingFinishListener;)V

    .line 127
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->sildingFinishLayout:Lcom/chipsea/view/SildingFinishLayout;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->contentLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Lcom/chipsea/view/SildingFinishLayout;->setTouchView(Landroid/view/View;)V

    return-void
.end method

.method private setPoint(I)V
    .registers 5

    .line 361
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mPoints:Ljava/util/List;

    if-eqz v0, :cond_2d

    const/4 v0, 0x0

    .line 362
    :goto_5
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mPoints:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2d

    if-ne v0, p1, :cond_1d

    .line 364
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mPoints:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/main/R$drawable;->detail_on:I

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_2a

    .line 366
    :cond_1d
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mPoints:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/main/R$drawable;->detail_off:I

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundResource(I)V

    :goto_2a
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_2d
    return-void
.end method

.method private tidyTypeData()V
    .registers 3

    .line 131
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    invoke-static {v0}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->judgeRlAndBw(Lcom/chipsea/mode/RoleDataInfo;)Z

    move-result v0

    if-eqz v0, :cond_c8

    .line 132
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 133
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 134
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 135
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 136
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 138
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/dynamic/DetailVisceraFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailVisceraFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 139
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 140
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 141
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 142
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 143
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getWeightItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 144
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getBmiItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 145
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getAxungeItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 146
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getCorpulentItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 147
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getMuscleItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 149
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getVisceraItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 150
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getProteinItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 151
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getBoneItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 152
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getMetabolismItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 153
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getWaterItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1f3

    .line 155
    :cond_c8
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_135

    .line 156
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point3:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 157
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point4:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 158
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point5:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 159
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point6:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 160
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point7:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 161
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point8:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 162
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point9:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 163
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->point10:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 164
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 165
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 166
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getWeightItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 167
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getBmiItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1f3

    .line 169
    :cond_135
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWeightFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 170
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBmiFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 171
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailAxungeFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 172
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailCorpulentFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 173
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMuscleFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 174
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/dynamic/DetailVisceraFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailVisceraFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 175
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailProteinFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 176
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailBoneFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 177
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailMetabolismFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 178
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailWaterFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 179
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getWeightItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 180
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getBmiItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 181
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getAxungeItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 182
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getAxungeCorpulentItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 183
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getMuscleItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 184
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getVisceraItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 185
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getAxungeProteinItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 186
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getBoneItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 187
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getMetabolismItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 188
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataItemInfos:Ljava/util/List;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getWaterItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1f3
    return-void
.end method


# virtual methods
.method public finish()V
    .registers 3

    .line 417
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->finish()V

    .line 418
    sget v0, Lcom/leaone/btcontrol/main/R$anim;->slide_left_in:I

    sget v1, Lcom/leaone/btcontrol/main/R$anim;->slide_right_out:I

    invoke-virtual {p0, v0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->overridePendingTransition(II)V

    return-void
.end method

.method public getAxungeCorpulentItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;
    .registers 6

    .line 268
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalHeight(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result v0

    .line 269
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    invoke-static {v1, v2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalSex(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)Ljava/lang/String;

    move-result-object v1

    .line 270
    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    iget-object v3, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    invoke-static {v2, v3}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalAge(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result v2

    const-string v3, "\u5973"

    .line 271
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    int-to-byte v1, v1

    .line 272
    iget-object v3, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    int-to-float v0, v0

    invoke-virtual {v3}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v4

    invoke-static {v3, v0, v4, v1, v2}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->calOD(Lcom/chipsea/mode/RoleDataInfo;FFBI)F

    move-result v0

    invoke-static {v0}, Lcom/chipsea/code/util/DecimalFormatUtils;->getOneFloat(F)F

    move-result v0

    .line 273
    new-instance v1, Lcom/chipsea/mode/DetailDataItemInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/DetailDataItemInfo;-><init>()V

    .line 274
    sget v2, Lcom/leaone/btcontrol/main/R$mipmap;->detail_corpulent:I

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/DetailDataItemInfo;->setImageId(I)V

    .line 275
    sget v2, Lcom/leaone/btcontrol/main/R$mipmap;->detail_weigh_bg:I

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/DetailDataItemInfo;->setBgId(I)V

    .line 276
    invoke-virtual {v1, v0}, Lcom/chipsea/mode/DetailDataItemInfo;->setValue(F)V

    .line 277
    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportCorpulent:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/chipsea/mode/DetailDataItemInfo;->setUnit(Ljava/lang/String;)V

    return-object v1
.end method

.method public getAxungeItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;
    .registers 3

    .line 211
    new-instance v0, Lcom/chipsea/mode/DetailDataItemInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/DetailDataItemInfo;-><init>()V

    .line 212
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_axunge:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setImageId(I)V

    .line 213
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_axunge_bg:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setBgId(I)V

    .line 214
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setValue(F)V

    .line 215
    sget v1, Lcom/leaone/btcontrol/main/R$string;->detailAxungeUnit:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setUnit(Ljava/lang/String;)V

    return-object v0
.end method

.method public getAxungeProteinItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;
    .registers 5

    .line 290
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalSex(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u5973"

    .line 291
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    int-to-byte v0, v0

    .line 292
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v2

    iget-object v3, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v3}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v3

    invoke-static {v1, v0, v2, v3}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->calPM(FBFF)F

    move-result v0

    invoke-static {v0}, Lcom/chipsea/code/util/DecimalFormatUtils;->getOneFloat(F)F

    move-result v0

    .line 293
    new-instance v1, Lcom/chipsea/mode/DetailDataItemInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/DetailDataItemInfo;-><init>()V

    .line 294
    sget v2, Lcom/leaone/btcontrol/main/R$mipmap;->detail_protein:I

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/DetailDataItemInfo;->setImageId(I)V

    .line 295
    sget v2, Lcom/leaone/btcontrol/main/R$mipmap;->detail_axunge_bg:I

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/DetailDataItemInfo;->setBgId(I)V

    .line 296
    invoke-virtual {v1, v0}, Lcom/chipsea/mode/DetailDataItemInfo;->setValue(F)V

    .line 297
    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportProtein:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/chipsea/mode/DetailDataItemInfo;->setUnit(Ljava/lang/String;)V

    return-object v1
.end method

.method public getBmiItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;
    .registers 3

    .line 203
    new-instance v0, Lcom/chipsea/mode/DetailDataItemInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/DetailDataItemInfo;-><init>()V

    .line 204
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_bmi:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setImageId(I)V

    .line 205
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_bmi_bg:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setBgId(I)V

    .line 206
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setValue(F)V

    .line 207
    sget v1, Lcom/leaone/btcontrol/main/R$string;->detailBMIUnit:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setUnit(Ljava/lang/String;)V

    return-object v0
.end method

.method public getBoneItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;
    .registers 6

    .line 235
    new-instance v0, Lcom/chipsea/mode/DetailDataItemInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/DetailDataItemInfo;-><init>()V

    .line 236
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_bone:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setImageId(I)V

    .line 237
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_bone_bg:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setBgId(I)V

    .line 238
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/code/engine/DataEngine;->getWeightExchangeValue(F)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setValue(F)V

    .line 239
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result v2

    const-string v3, ""

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lcom/chipsea/code/engine/DataEngine;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setDisplayValue(Ljava/lang/String;)V

    .line 240
    sget v1, Lcom/leaone/btcontrol/main/R$string;->detailBoneUnit:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-array v2, v4, [Ljava/lang/Object;

    iget-object v3, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v3}, Lcom/chipsea/code/engine/DataEngine;->getWeightExchangeUnit()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setUnit(Ljava/lang/String;)V

    return-object v0
.end method

.method public getCorpulentItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;
    .registers 4

    .line 260
    new-instance v0, Lcom/chipsea/mode/DetailDataItemInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/DetailDataItemInfo;-><init>()V

    .line 261
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_corpulent:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setImageId(I)V

    .line 262
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_weigh_bg:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setBgId(I)V

    .line 263
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-static {v1, v2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getOd(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setValue(F)V

    .line 264
    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportCorpulent:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setUnit(Ljava/lang/String;)V

    return-object v0
.end method

.method public getMetabolismItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;
    .registers 3

    .line 252
    new-instance v0, Lcom/chipsea/mode/DetailDataItemInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/DetailDataItemInfo;-><init>()V

    .line 253
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_metabolism:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setImageId(I)V

    .line 254
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_metabolism_bg:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setBgId(I)V

    .line 255
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setValue(F)V

    .line 256
    sget v1, Lcom/leaone/btcontrol/main/R$string;->detailMetabolismUnit:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setUnit(Ljava/lang/String;)V

    return-object v0
.end method

.method public getMuscleItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;
    .registers 3

    .line 227
    new-instance v0, Lcom/chipsea/mode/DetailDataItemInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/DetailDataItemInfo;-><init>()V

    .line 228
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_muscle:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setImageId(I)V

    .line 229
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_muscle_bg:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setBgId(I)V

    .line 230
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setValue(F)V

    .line 231
    sget v1, Lcom/leaone/btcontrol/main/R$string;->detailMuscleUnit:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setUnit(Ljava/lang/String;)V

    return-object v0
.end method

.method public getProteinItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;
    .registers 4

    .line 282
    new-instance v0, Lcom/chipsea/mode/DetailDataItemInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/DetailDataItemInfo;-><init>()V

    .line 283
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_protein:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setImageId(I)V

    .line 284
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_axunge_bg:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setBgId(I)V

    .line 285
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-static {v1, v2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getProtein(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setValue(F)V

    .line 286
    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportProtein:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setUnit(Ljava/lang/String;)V

    return-object v0
.end method

.method public getRoleDataInfo()Lcom/chipsea/mode/RoleDataInfo;
    .registers 2

    .line 314
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    return-object v0
.end method

.method public getRoleInfo()Lcom/chipsea/mode/RoleInfo;
    .registers 2

    .line 318
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    return-object v0
.end method

.method public getVisceraItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;
    .registers 3

    .line 219
    new-instance v0, Lcom/chipsea/mode/DetailDataItemInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/DetailDataItemInfo;-><init>()V

    .line 220
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_viscera:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setImageId(I)V

    .line 221
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_viscera_bg:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setBgId(I)V

    .line 222
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getViscera()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setValue(F)V

    .line 223
    sget v1, Lcom/leaone/btcontrol/main/R$string;->detailVisceraUnit:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setUnit(Ljava/lang/String;)V

    return-object v0
.end method

.method public getWaterItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;
    .registers 3

    .line 244
    new-instance v0, Lcom/chipsea/mode/DetailDataItemInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/DetailDataItemInfo;-><init>()V

    .line 245
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_water:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setImageId(I)V

    .line 246
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_water_bg:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setBgId(I)V

    .line 247
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setValue(F)V

    .line 248
    sget v1, Lcom/leaone/btcontrol/main/R$string;->detailWaterUnit:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setUnit(Ljava/lang/String;)V

    return-object v0
.end method

.method public getWeightItemInfo()Lcom/chipsea/mode/DetailDataItemInfo;
    .registers 6

    .line 194
    new-instance v0, Lcom/chipsea/mode/DetailDataItemInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/DetailDataItemInfo;-><init>()V

    .line 195
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_weight:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setImageId(I)V

    .line 196
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->detail_weigh_bg:I

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setBgId(I)V

    .line 197
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/code/engine/DataEngine;->getWeightExchangeValue(F)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setValue(F)V

    .line 198
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v2

    iget-object v3, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v3}, Lcom/chipsea/mode/RoleDataInfo;->getScaleWeight()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v4}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/chipsea/code/engine/DataEngine;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setDisplayValue(Ljava/lang/String;)V

    .line 199
    sget v1, Lcom/leaone/btcontrol/main/R$string;->detailWeightUnit:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v3}, Lcom/chipsea/code/engine/DataEngine;->getWeightExchangeUnit()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/DetailDataItemInfo;->setUnit(Ljava/lang/String;)V

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 410
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->back:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_9

    .line 411
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->finish()V

    :cond_9
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 65
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 66
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_report_detail:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->setContentView(I)V

    .line 67
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "position"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->index:I

    .line 68
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "roledata"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/RoleDataInfo;

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    if-nez p1, :cond_26

    return-void

    .line 72
    :cond_26
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    .line 73
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mWeightEntity:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/chipsea/code/engine/DataEngine;->findRole(I)Lcom/chipsea/mode/RoleInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    .line 74
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->initView()V

    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .line 302
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onDestroy()V

    .line 303
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    if-eqz v0, :cond_20

    const/4 v0, 0x0

    .line 304
    :goto_8
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_20

    .line 305
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->mFragments:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/Fragment;

    if-eqz v1, :cond_1d

    .line 307
    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    :cond_1d
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_20
    return-void
.end method

.method protected onResume()V
    .registers 1

    .line 323
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    .line 324
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;->iniValue()V

    return-void
.end method
