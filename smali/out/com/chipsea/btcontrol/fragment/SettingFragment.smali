.class public Lcom/chipsea/btcontrol/fragment/SettingFragment;
.super Lcom/chipsea/btcontrol/newversion/view/fragment/BaseFragment;
.source "SettingFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SettingFragment"


# instance fields
.field private mDataEngine:Lcom/chipsea/code/engine/DataEngine;

.field private mParentView:Landroid/view/View;

.field private mSettingAdapter:Lcom/chipsea/btcontrol/adapter/SettingAdapter;

.field private mViewHolder:Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/BaseFragment;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btcontrol/fragment/SettingFragment;)Lcom/chipsea/code/engine/DataEngine;
    .registers 1

    .line 36
    iget-object p0, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    return-object p0
.end method

.method private cancel()V
    .registers 1

    return-void
.end method

.method private clearChache()V
    .registers 5

    .line 173
    new-instance v0, Lcom/chipsea/view/dialog/CacheCleanDialog;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->instance:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/chipsea/view/dialog/CacheCleanDialog;-><init>(Landroid/content/Context;)V

    .line 174
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;->settingList:Landroid/widget/ListView;

    const/16 v2, 0x11

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, v3}, Lcom/chipsea/view/dialog/CacheCleanDialog;->showAtLocation(Landroid/view/View;III)V

    .line 175
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/CacheCleanDialog;->start()V

    .line 176
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->instance:Landroid/app/Activity;

    invoke-static {v0}, Lcom/chipsea/code/util/DataCleanManager;->clearAllCache(Landroid/content/Context;)V

    .line 177
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mSettingAdapter:Lcom/chipsea/btcontrol/adapter/SettingAdapter;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method private initValue()V
    .registers 5

    .line 76
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;->title:Landroid/widget/TextView;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->menuSetting:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/fragment/SettingFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 77
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->instance:Landroid/app/Activity;

    const/4 v1, 0x1

    new-array v1, v1, [Landroid/widget/TextView;

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;

    iget-object v2, v2, Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;->title:Landroid/widget/TextView;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/newversion/utils/FontUtils;->setNumTypeFace(Landroid/content/Context;[Landroid/widget/TextView;)V

    .line 78
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mSettingAdapter:Lcom/chipsea/btcontrol/adapter/SettingAdapter;

    if-nez v0, :cond_31

    .line 79
    new-instance v0, Lcom/chipsea/btcontrol/adapter/SettingAdapter;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->instance:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/chipsea/btcontrol/adapter/SettingAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mSettingAdapter:Lcom/chipsea/btcontrol/adapter/SettingAdapter;

    .line 80
    new-instance v1, Lcom/chipsea/btcontrol/fragment/SettingFragment$1;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/fragment/SettingFragment$1;-><init>(Lcom/chipsea/btcontrol/fragment/SettingFragment;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 93
    :cond_31
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;->settingList:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mSettingAdapter:Lcom/chipsea/btcontrol/adapter/SettingAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 94
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mSettingAdapter:Lcom/chipsea/btcontrol/adapter/SettingAdapter;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/SettingFragment$2;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/fragment/SettingFragment$2;-><init>(Lcom/chipsea/btcontrol/fragment/SettingFragment;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/adapter/SettingAdapter;->setOnChangedListener(Lcom/chipsea/code/listener/OnChangedListener;)V

    return-void
.end method

.method private initView()V
    .registers 5

    .line 107
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->instance:Landroid/app/Activity;

    invoke-static {v0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    .line 108
    new-instance v0, Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;-><init>(Lcom/chipsea/btcontrol/fragment/SettingFragment;Lcom/chipsea/btcontrol/fragment/SettingFragment$1;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;

    .line 109
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mParentView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/main/R$id;->setting_listview:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;->settingList:Landroid/widget/ListView;

    .line 110
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mParentView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/main/R$id;->title_tv:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;->title:Landroid/widget/TextView;

    .line 111
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mParentView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/main/R$id;->title_ll:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;->titleLl:Landroid/widget/LinearLayout;

    .line 112
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mParentView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/main/R$id;->editer_tv:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;->otherTv:Landroid/widget/TextView;

    .line 113
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;->otherTv:Landroid/widget/TextView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 114
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;->titleLl:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/SettingFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1}, Lcom/chipsea/code/util/ScreenUtils;->getStatusBarHeight(Landroid/content/Context;)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x6

    invoke-virtual {v0, v2, v1, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 115
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;->settingList:Landroid/widget/ListView;

    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5

    .line 53
    sget p3, Lcom/leaone/btcontrol/main/R$layout;->fragment_setting:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mParentView:Landroid/view/View;

    .line 54
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/SettingFragment;->initView()V

    .line 55
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/SettingFragment;->initValue()V

    .line 56
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mParentView:Landroid/view/View;

    return-object p1
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 124
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p1}, Lcom/chipsea/code/engine/DataEngine;->isAccountLogined()Z

    move-result p1

    const/16 p2, 0x8

    const/4 p4, 0x2

    if-nez p1, :cond_1d

    if-eqz p3, :cond_11

    if-eq p3, p4, :cond_11

    if-ne p3, p2, :cond_1d

    .line 125
    :cond_11
    new-instance p1, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;

    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->instance:Landroid/app/Activity;

    const/4 p3, -0x2

    invoke-direct {p1, p2, p3, p3}, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;-><init>(Landroid/app/Activity;II)V

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->showDialog()V

    return-void

    :cond_1d
    const/4 p1, 0x0

    if-eqz p3, :cond_75

    const/4 p5, 0x1

    if-eq p3, p5, :cond_6b

    if-eq p3, p4, :cond_61

    const/4 p4, 0x3

    if-eq p3, p4, :cond_57

    const/4 p4, 0x5

    if-eq p3, p4, :cond_4d

    const/4 p4, 0x6

    if-eq p3, p4, :cond_43

    if-eq p3, p2, :cond_3f

    const/16 p2, 0x9

    if-eq p3, p2, :cond_35

    goto :goto_7e

    .line 161
    :cond_35
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->instance:Landroid/app/Activity;

    const-class p3, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_7e

    .line 158
    :cond_3f
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/SettingFragment;->clearChache()V

    goto :goto_7e

    .line 155
    :cond_43
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->instance:Landroid/app/Activity;

    const-class p3, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_7e

    .line 152
    :cond_4d
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->instance:Landroid/app/Activity;

    const-class p3, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_7e

    .line 140
    :cond_57
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->instance:Landroid/app/Activity;

    const-class p3, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_7e

    .line 137
    :cond_61
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->instance:Landroid/app/Activity;

    const-class p3, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_7e

    .line 134
    :cond_6b
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->instance:Landroid/app/Activity;

    const-class p3, Lcom/chipsea/btcontrol/activity/setting/AccountActivity;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_7e

    .line 131
    :cond_75
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->instance:Landroid/app/Activity;

    const-class p3, Lcom/chipsea/btcontrol/newversion/view/activity/SetingActivity;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    :goto_7e
    if-eqz p1, :cond_8c

    .line 166
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/fragment/SettingFragment;->startActivity(Landroid/content/Intent;)V

    .line 167
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->instance:Landroid/app/Activity;

    sget p2, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget p3, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {p1, p2, p3}, Landroid/app/Activity;->overridePendingTransition(II)V

    :cond_8c
    return-void
.end method

.method public onPause()V
    .registers 1

    .line 67
    invoke-super {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/BaseFragment;->onPause()V

    .line 68
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/SettingFragment;->cancel()V

    return-void
.end method

.method public onResume()V
    .registers 1

    .line 61
    invoke-super {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/BaseFragment;->onResume()V

    return-void
.end method
