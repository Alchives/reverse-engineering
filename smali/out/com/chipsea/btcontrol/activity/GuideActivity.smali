.class public Lcom/chipsea/btcontrol/activity/GuideActivity;
.super Landroid/app/Activity;
.source "GuideActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;
    }
.end annotation


# instance fields
.field private imageId:[I

.field private img:[Landroid/widget/ImageView;

.field private list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 29
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->list:Ljava/util/List;

    .line 33
    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->img:[Landroid/widget/ImageView;

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btcontrol/activity/GuideActivity;)Ljava/util/List;
    .registers 1

    .line 29
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->list:Ljava/util/List;

    return-object p0
.end method

.method private getLastView()Landroid/view/View;
    .registers 6

    .line 69
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 70
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 74
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 75
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 77
    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->imageId:[I

    const/4 v3, 0x3

    aget v2, v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 80
    new-instance v2, Lcom/chipsea/view/text/CustomTextView;

    invoke-direct {v2, p0}, Lcom/chipsea/view/text/CustomTextView;-><init>(Landroid/content/Context;)V

    .line 81
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0x51

    .line 84
    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/high16 v4, 0x42b40000    # 90.0f

    .line 85
    invoke-static {p0, v4}, Lcom/chipsea/code/util/ImageUtil;->dip2px(Landroid/content/Context;F)I

    move-result v4

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 86
    invoke-virtual {v2, v3}, Lcom/chipsea/view/text/CustomTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 87
    sget v3, Lcom/leaone/btcontrol/main/R$mipmap;->guide_page4_button:I

    invoke-virtual {v2, v3}, Lcom/chipsea/view/text/CustomTextView;->setBackgroundResource(I)V

    .line 88
    sget v3, Lcom/leaone/btcontrol/main/R$string;->guideTest:I

    invoke-virtual {v2, v3}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    .line 89
    invoke-virtual {v2, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v3, 0x2

    .line 90
    invoke-virtual {v2, v3}, Lcom/chipsea/view/text/CustomTextView;->setTypeface(I)V

    const/16 v3, 0x24

    .line 91
    invoke-virtual {v2, v3}, Lcom/chipsea/view/text/CustomTextView;->setTextSize(I)V

    .line 92
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/GuideActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/leaone/btcontrol/main/R$color;->activityBackground:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/view/text/CustomTextView;->setTextColor(I)V

    const/16 v3, 0x11

    .line 93
    invoke-virtual {v2, v3}, Lcom/chipsea/view/text/CustomTextView;->setGravity(I)V

    .line 94
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 95
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 126
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 127
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/GuideActivity;->startActivity(Landroid/content/Intent;)V

    .line 128
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/GuideActivity;->finish()V

    .line 129
    sget p1, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget v0, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/GuideActivity;->overridePendingTransition(II)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    .line 39
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 40
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_guide:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/GuideActivity;->setContentView(I)V

    .line 41
    new-instance p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    invoke-direct {p1, p0}, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/GuideActivity;)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    .line 42
    sget v0, Lcom/leaone/btcontrol/main/R$id;->guide_viewpager:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/GuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/viewpager/widget/ViewPager;

    iput-object v0, p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;->viewpager:Landroidx/viewpager/widget/ViewPager;

    .line 43
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    sget v0, Lcom/leaone/btcontrol/main/R$id;->guide_viewpager1:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/GuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;->view1:Landroid/widget/TextView;

    .line 44
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    sget v0, Lcom/leaone/btcontrol/main/R$id;->guide_viewpager2:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/GuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;->view2:Landroid/widget/TextView;

    .line 45
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    sget v0, Lcom/leaone/btcontrol/main/R$id;->guide_viewpager3:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/GuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;->view3:Landroid/widget/TextView;

    .line 46
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    sget v0, Lcom/leaone/btcontrol/main/R$id;->guide_viewpager4:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/GuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;->view4:Landroid/widget/TextView;

    .line 47
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;->view1:Landroid/widget/TextView;

    sget v0, Lcom/leaone/btcontrol/main/R$drawable;->guide_on:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 49
    invoke-static {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/util/LanguageUIUtil;->getGuideDrawbleResId()[I

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->imageId:[I

    .line 50
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->list:Ljava/util/List;

    .line 51
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->imageId:[I

    array-length p1, p1

    new-array p1, p1, [Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->img:[Landroid/widget/ImageView;

    const/4 p1, 0x0

    .line 52
    :goto_6b
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->imageId:[I

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    if-ge p1, v0, :cond_a8

    .line 53
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->img:[Landroid/widget/ImageView;

    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    aput-object v1, v0, p1

    .line 54
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->img:[Landroid/widget/ImageView;

    aget-object v0, v0, p1

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 56
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->img:[Landroid/widget/ImageView;

    aget-object v0, v0, p1

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->imageId:[I

    aget v1, v1, p1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 57
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->img:[Landroid/widget/ImageView;

    aget-object v0, v0, p1

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 58
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->list:Ljava/util/List;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->img:[Landroid/widget/ImageView;

    aget-object v1, v1, p1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_6b

    .line 61
    :cond_a8
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->list:Ljava/util/List;

    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/GuideActivity;->getLastView()Landroid/view/View;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 62
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;->viewpager:Landroidx/viewpager/widget/ViewPager;

    new-instance v0, Lcom/chipsea/btcontrol/adapter/ViewPagerAdapter;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->list:Ljava/util/List;

    invoke-direct {v0, v1}, Lcom/chipsea/btcontrol/adapter/ViewPagerAdapter;-><init>(Ljava/util/List;)V

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 63
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;->viewpager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1, p0}, Landroidx/viewpager/widget/ViewPager;->setOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .line 109
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 110
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/chipsea/btcontrol/activity/GuideActivity$1;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/activity/GuideActivity$1;-><init>(Lcom/chipsea/btcontrol/activity/GuideActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onPageScrollStateChanged(I)V
    .registers 2

    return-void
.end method

.method public onPageScrolled(IFI)V
    .registers 4

    return-void
.end method

.method public onPageSelected(I)V
    .registers 3

    if-eqz p1, :cond_7c

    const/4 v0, 0x1

    if-eq p1, v0, :cond_57

    const/4 v0, 0x2

    if-eq p1, v0, :cond_32

    const/4 v0, 0x3

    if-eq p1, v0, :cond_d

    goto/16 :goto_a0

    .line 164
    :cond_d
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;->view4:Landroid/widget/TextView;

    sget v0, Lcom/leaone/btcontrol/main/R$drawable;->guide_on:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 165
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;->view2:Landroid/widget/TextView;

    sget v0, Lcom/leaone/btcontrol/main/R$drawable;->guide_off:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 166
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;->view3:Landroid/widget/TextView;

    sget v0, Lcom/leaone/btcontrol/main/R$drawable;->guide_off:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 167
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;->view1:Landroid/widget/TextView;

    sget v0, Lcom/leaone/btcontrol/main/R$drawable;->guide_off:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_a0

    .line 158
    :cond_32
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;->view3:Landroid/widget/TextView;

    sget v0, Lcom/leaone/btcontrol/main/R$drawable;->guide_on:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 159
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;->view2:Landroid/widget/TextView;

    sget v0, Lcom/leaone/btcontrol/main/R$drawable;->guide_off:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 160
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;->view1:Landroid/widget/TextView;

    sget v0, Lcom/leaone/btcontrol/main/R$drawable;->guide_off:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 161
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;->view4:Landroid/widget/TextView;

    sget v0, Lcom/leaone/btcontrol/main/R$drawable;->guide_off:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_a0

    .line 152
    :cond_57
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;->view2:Landroid/widget/TextView;

    sget v0, Lcom/leaone/btcontrol/main/R$drawable;->guide_on:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 153
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;->view1:Landroid/widget/TextView;

    sget v0, Lcom/leaone/btcontrol/main/R$drawable;->guide_off:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 154
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;->view3:Landroid/widget/TextView;

    sget v0, Lcom/leaone/btcontrol/main/R$drawable;->guide_off:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 155
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;->view4:Landroid/widget/TextView;

    sget v0, Lcom/leaone/btcontrol/main/R$drawable;->guide_off:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_a0

    .line 146
    :cond_7c
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;->view1:Landroid/widget/TextView;

    sget v0, Lcom/leaone/btcontrol/main/R$drawable;->guide_on:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 147
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;->view2:Landroid/widget/TextView;

    sget v0, Lcom/leaone/btcontrol/main/R$drawable;->guide_off:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 148
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;->view3:Landroid/widget/TextView;

    sget v0, Lcom/leaone/btcontrol/main/R$drawable;->guide_off:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 149
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/GuideActivity$ViewHolder;->view4:Landroid/widget/TextView;

    sget v0, Lcom/leaone/btcontrol/main/R$drawable;->guide_off:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    :goto_a0
    return-void
.end method
