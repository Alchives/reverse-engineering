.class public Lcom/chipsea/btcontrol/adapter/SettingAdapter;
.super Landroid/widget/BaseAdapter;
.source "SettingAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private button:Lcom/chipsea/view/text/CustomTextView;

.field private changedListener:Lcom/chipsea/code/listener/OnChangedListener;

.field private l:Landroid/view/View$OnClickListener;

.field private mContext:Landroid/content/Context;

.field private mInflater:Landroid/view/LayoutInflater;

.field private settingDrawble:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private settingName:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private viewHolder:Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 42
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 43
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 44
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->mContext:Landroid/content/Context;

    .line 45
    invoke-direct {p0}, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->initList()V

    return-void
.end method

.method private initList()V
    .registers 5

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingName:Ljava/util/List;

    .line 53
    sget v1, Lcom/leaone/btcontrol/main/R$string;->settingDevice:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 54
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingName:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->settingAccount:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 56
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingName:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->settingUnit:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 57
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingName:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->settingWeightTip:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 58
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingName:Ljava/util/List;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 59
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingName:Ljava/util/List;

    sget v2, Lcom/leaone/btcontrol/main/R$string;->settingFeedback:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 62
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingName:Ljava/util/List;

    sget v2, Lcom/leaone/btcontrol/main/R$string;->settingAboutOkok:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 63
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingName:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 65
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingName:Ljava/util/List;

    sget v2, Lcom/leaone/btcontrol/main/R$string;->settingClear:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 66
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingName:Ljava/util/List;

    sget v2, Lcom/leaone/btcontrol/main/R$string;->settingGoogleFit:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 67
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingName:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 68
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingName:Ljava/util/List;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingDrawble:Ljava/util/List;

    .line 70
    sget v3, Lcom/leaone/btcontrol/main/R$mipmap;->setting_device:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 71
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingDrawble:Ljava/util/List;

    sget v3, Lcom/leaone/btcontrol/main/R$mipmap;->setting_accout:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 73
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingDrawble:Ljava/util/List;

    sget v3, Lcom/leaone/btcontrol/main/R$mipmap;->setting_unit:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 74
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingDrawble:Ljava/util/List;

    sget v3, Lcom/leaone/btcontrol/main/R$mipmap;->setting_remind:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 75
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingDrawble:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 76
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingDrawble:Ljava/util/List;

    sget v3, Lcom/leaone/btcontrol/main/R$mipmap;->setting_feedback:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 79
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingDrawble:Ljava/util/List;

    sget v3, Lcom/leaone/btcontrol/main/R$mipmap;->setting_aboutokok:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 80
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingDrawble:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 82
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingDrawble:Ljava/util/List;

    sget v3, Lcom/leaone/btcontrol/main/R$mipmap;->setting_clear:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 83
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingDrawble:Ljava/util/List;

    sget v3, Lcom/leaone/btcontrol/main/R$mipmap;->setting_google_fit:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 84
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingDrawble:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 85
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingDrawble:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public dp2px(F)I
    .registers 3

    .line 104
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method public getCount()I
    .registers 2

    .line 90
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingName:Ljava/util/List;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_a
    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 3

    .line 95
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingName:Ljava/util/List;

    if-nez v0, :cond_7

    const-string p1, ""

    goto :goto_d

    :cond_7
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/Serializable;

    :goto_d
    return-object p1
.end method

.method public getItemId(I)J
    .registers 4

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 12

    .line 111
    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingName:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    const/4 v0, -0x1

    if-nez p2, :cond_2c

    .line 112
    new-instance p1, Landroid/view/View;

    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->mContext:Landroid/content/Context;

    invoke-direct {p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 113
    new-instance p2, Landroid/widget/AbsListView$LayoutParams;

    const/16 p3, 0x14

    invoke-direct {p2, v0, p3}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 p2, 0xf5

    const/16 p3, 0xf0

    .line 114
    invoke-static {p3, p3, p2}, Landroid/graphics/Color;->rgb(III)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    return-object p1

    .line 116
    :cond_2c
    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingName:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p2, v1, :cond_f6

    .line 117
    new-instance p1, Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->mContext:Landroid/content/Context;

    invoke-direct {p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 118
    new-instance p2, Landroid/widget/AbsListView$LayoutParams;

    const/4 p3, -0x2

    invoke-direct {p2, v0, p3}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 p2, 0x41a00000    # 20.0f

    .line 119
    invoke-virtual {p0, p2}, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->dp2px(F)I

    move-result p2

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->dp2px(F)I

    move-result v4

    const/high16 v5, 0x42100000    # 36.0f

    invoke-virtual {p0, v5}, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->dp2px(F)I

    move-result v6

    invoke-virtual {p0, v5}, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->dp2px(F)I

    move-result v7

    invoke-virtual {p1, p2, v4, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 120
    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v4, Lcom/leaone/btcontrol/main/R$color;->white:I

    invoke-virtual {p2, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/16 p2, 0x11

    .line 121
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 124
    new-instance v4, Lcom/chipsea/view/text/CustomTextView;

    iget-object v6, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v4, v6}, Lcom/chipsea/view/text/CustomTextView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->button:Lcom/chipsea/view/text/CustomTextView;

    .line 125
    new-instance v6, Landroid/widget/AbsListView$LayoutParams;

    invoke-direct {v6, v0, p3}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6}, Lcom/chipsea/view/text/CustomTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->button:Lcom/chipsea/view/text/CustomTextView;

    sget v0, Lcom/leaone/btcontrol/main/R$drawable;->red_corner_box:I

    invoke-virtual {p3, v0}, Lcom/chipsea/view/text/CustomTextView;->setBackgroundResource(I)V

    .line 128
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->button:Lcom/chipsea/view/text/CustomTextView;

    const/high16 v0, 0x41300000    # 11.0f

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->dp2px(F)I

    move-result v4

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->dp2px(F)I

    move-result v0

    invoke-virtual {p3, v2, v4, v2, v0}, Lcom/chipsea/view/text/CustomTextView;->setPadding(IIII)V

    .line 129
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->mContext:Landroid/content/Context;

    new-array v0, v1, [Landroid/widget/TextView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->button:Lcom/chipsea/view/text/CustomTextView;

    aput-object v1, v0, v2

    invoke-static {p3, v0}, Lcom/chipsea/btcontrol/newversion/utils/FontUtils;->setTextTypeFace(Landroid/content/Context;[Landroid/widget/TextView;)V

    .line 131
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->button:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {p3, p2}, Lcom/chipsea/view/text/CustomTextView;->setGravity(I)V

    .line 132
    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->button:Lcom/chipsea/view/text/CustomTextView;

    sget p3, Lcom/leaone/btcontrol/main/R$string;->loginOut:I

    invoke-virtual {p2, p3}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    .line 133
    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->button:Lcom/chipsea/view/text/CustomTextView;

    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lcom/leaone/btcontrol/main/R$color;->rd_close_bg:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p3

    invoke-virtual {p2, p3}, Lcom/chipsea/view/text/CustomTextView;->setTextColor(I)V

    .line 134
    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->mContext:Landroid/content/Context;

    invoke-static {p2}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p2

    invoke-virtual {p2}, Lcom/chipsea/code/engine/DataEngine;->isAccountLogined()Z

    move-result p2

    if-eqz p2, :cond_ee

    const/high16 p2, 0x42820000    # 65.0f

    .line 135
    invoke-virtual {p0, p2}, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->dp2px(F)I

    move-result p3

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->dp2px(F)I

    move-result v0

    invoke-virtual {p0, p2}, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->dp2px(F)I

    move-result p2

    invoke-virtual {p0, v5}, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->dp2px(F)I

    move-result v1

    invoke-virtual {p1, p3, v0, p2, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 136
    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->button:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 138
    :cond_ee
    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->button:Lcom/chipsea/view/text/CustomTextView;

    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->l:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, p3}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1

    .line 142
    :cond_f6
    new-instance p2, Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;-><init>(Lcom/chipsea/btcontrol/adapter/SettingAdapter;Lcom/chipsea/btcontrol/adapter/SettingAdapter$1;)V

    iput-object p2, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->viewHolder:Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;

    .line 143
    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->mInflater:Landroid/view/LayoutInflater;

    sget v0, Lcom/leaone/btcontrol/main/R$layout;->item_setting:I

    invoke-virtual {p2, v0, p3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 144
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->viewHolder:Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;

    sget v0, Lcom/leaone/btcontrol/main/R$id;->item_setting_head_image:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p3, Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;->headImage:Landroid/widget/ImageView;

    .line 145
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->viewHolder:Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;

    sget v0, Lcom/leaone/btcontrol/main/R$id;->item_setting_arrow:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p3, Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;->arrow:Landroid/widget/ImageView;

    .line 146
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->viewHolder:Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;

    sget v0, Lcom/leaone/btcontrol/main/R$id;->item_setting_head_name:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/text/CustomTextView;

    iput-object v0, p3, Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;->headName:Lcom/chipsea/view/text/CustomTextView;

    .line 147
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->viewHolder:Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;

    sget v0, Lcom/leaone/btcontrol/main/R$id;->item_setting_value:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/text/CustomTextView;

    iput-object v0, p3, Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    .line 148
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->viewHolder:Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;

    sget v0, Lcom/leaone/btcontrol/main/R$id;->item_setting_wifi:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/button/SwitchButton;

    iput-object v0, p3, Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;->wifi:Lcom/chipsea/view/button/SwitchButton;

    .line 151
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->viewHolder:Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;

    iget-object p3, p3, Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;->headName:Lcom/chipsea/view/text/CustomTextView;

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v3, Lcom/leaone/btcontrol/main/R$color;->rd_close_bg:I

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p3, v0}, Lcom/chipsea/view/text/CustomTextView;->setTextColor(I)V

    .line 153
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->mContext:Landroid/content/Context;

    new-array v0, v1, [Landroid/widget/TextView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->viewHolder:Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;->headName:Lcom/chipsea/view/text/CustomTextView;

    aput-object v1, v0, v2

    invoke-static {p3, v0}, Lcom/chipsea/btcontrol/newversion/utils/FontUtils;->setTextTypeFace(Landroid/content/Context;[Landroid/widget/TextView;)V

    const/4 p3, 0x7

    if-ne p1, p3, :cond_17f

    .line 156
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->viewHolder:Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;

    iget-object p3, p3, Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {p3, v2}, Lcom/chipsea/view/text/CustomTextView;->setVisibility(I)V

    .line 158
    :try_start_16c
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->viewHolder:Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;

    iget-object p3, p3, Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/util/DataCleanManager;->getTotalCacheSize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_179
    .catch Ljava/lang/Exception; {:try_start_16c .. :try_end_179} :catch_17a

    goto :goto_187

    :catch_17a
    move-exception p3

    .line 160
    invoke-virtual {p3}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_187

    .line 163
    :cond_17f
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->viewHolder:Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;

    iget-object p3, p3, Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    const/4 v0, 0x4

    invoke-virtual {p3, v0}, Lcom/chipsea/view/text/CustomTextView;->setVisibility(I)V

    .line 187
    :goto_187
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->viewHolder:Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;

    iget-object p3, p3, Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;->wifi:Lcom/chipsea/view/button/SwitchButton;

    const/16 v0, 0x8

    invoke-virtual {p3, v0}, Lcom/chipsea/view/button/SwitchButton;->setVisibility(I)V

    .line 188
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->viewHolder:Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;

    iget-object p3, p3, Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;->arrow:Landroid/widget/ImageView;

    invoke-virtual {p3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 190
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->viewHolder:Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;

    iget-object p3, p3, Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;->headImage:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingDrawble:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 191
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->viewHolder:Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;

    iget-object p3, p3, Lcom/chipsea/btcontrol/adapter/SettingAdapter$ViewHolder;->headName:Lcom/chipsea/view/text/CustomTextView;

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->settingName:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p3, p1}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    return-object p2
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 206
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->l:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_7

    .line 207
    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_7
    return-void
.end method

.method public setOnChangedListener(Lcom/chipsea/code/listener/OnChangedListener;)V
    .registers 2

    .line 197
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->changedListener:Lcom/chipsea/code/listener/OnChangedListener;

    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .registers 2

    .line 201
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->l:Landroid/view/View$OnClickListener;

    return-void
.end method
