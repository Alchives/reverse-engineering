.class public Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;
.super Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;
.source "NewMainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity$BaseVPAdapter;
    }
.end annotation


# static fields
.field private static final REQUEST_CODE_BLUETOOTH_UP_SCALE:I = 0x5b

.field private static final TAG:Ljava/lang/String; = "NewMainActivity"

.field private static final TOKEN_OVER_MIN_TIME:J = 0x240c8400L


# instance fields
.field private dashboard:Landroid/widget/RadioButton;

.field doubleBackToExitPressedOnce:Z

.field private family:Landroid/widget/RadioButton;

.field private fragments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/fragment/app/Fragment;",
            ">;"
        }
    .end annotation
.end field

.field private mTabRg:Landroid/widget/RadioGroup;

.field public mainRootLl:Landroid/widget/LinearLayout;

.field private newDynamicFragment:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

.field private newFamilyFragment:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;

.field private newSetFragment:Lcom/chipsea/btcontrol/fragment/SettingFragment;

.field private set:Landroid/widget/RadioButton;

.field private support:Landroid/widget/RadioButton;

.field private supportFragment:Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;

.field private upScale:Landroid/widget/ImageView;

.field private viewPager:Lcom/chipsea/btcontrol/newversion/view/widget/CustomViewPager;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 49
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;-><init>()V

    const/4 v0, 0x0

    .line 138
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->doubleBackToExitPressedOnce:Z

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;)Ljava/util/List;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->fragments:Ljava/util/List;

    return-object p0
.end method

.method private initData()V
    .registers 4

    .line 182
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->fragments:Ljava/util/List;

    .line 183
    new-instance v0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->newDynamicFragment:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    .line 184
    new-instance v0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->newFamilyFragment:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;

    .line 185
    new-instance v0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->supportFragment:Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;

    .line 186
    new-instance v0, Lcom/chipsea/btcontrol/fragment/SettingFragment;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/fragment/SettingFragment;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->newSetFragment:Lcom/chipsea/btcontrol/fragment/SettingFragment;

    .line 188
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->fragments:Ljava/util/List;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->newDynamicFragment:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 189
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->fragments:Ljava/util/List;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->newFamilyFragment:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 190
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->fragments:Ljava/util/List;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->supportFragment:Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 191
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->fragments:Ljava/util/List;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->newSetFragment:Lcom/chipsea/btcontrol/fragment/SettingFragment;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 193
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->viewPager:Lcom/chipsea/btcontrol/newversion/view/widget/CustomViewPager;

    new-instance v1, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity$BaseVPAdapter;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity$BaseVPAdapter;-><init>(Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;Landroidx/fragment/app/FragmentManager;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/CustomViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 194
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->viewPager:Lcom/chipsea/btcontrol/newversion/view/widget/CustomViewPager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/CustomViewPager;->setCurrentItem(IZ)V

    .line 195
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->viewPager:Lcom/chipsea/btcontrol/newversion/view/widget/CustomViewPager;

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/CustomViewPager;->setScanScroll(Z)V

    return-void
.end method

.method private initView()V
    .registers 4

    .line 161
    sget v0, Lcom/leaone/btcontrol/main/R$id;->connect_vp:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/btcontrol/newversion/view/widget/CustomViewPager;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->viewPager:Lcom/chipsea/btcontrol/newversion/view/widget/CustomViewPager;

    .line 162
    sget v0, Lcom/leaone/btcontrol/main/R$id;->rb_dashboard:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->dashboard:Landroid/widget/RadioButton;

    .line 163
    sget v0, Lcom/leaone/btcontrol/main/R$id;->rb_family:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->family:Landroid/widget/RadioButton;

    .line 164
    sget v0, Lcom/leaone/btcontrol/main/R$id;->rb_support:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->support:Landroid/widget/RadioButton;

    .line 165
    sget v0, Lcom/leaone/btcontrol/main/R$id;->rb_set:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->set:Landroid/widget/RadioButton;

    .line 166
    sget v0, Lcom/leaone/btcontrol/main/R$id;->iv_up_scale:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->upScale:Landroid/widget/ImageView;

    .line 167
    sget v0, Lcom/leaone/btcontrol/main/R$id;->main_tab:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->mTabRg:Landroid/widget/RadioGroup;

    .line 168
    sget v0, Lcom/leaone/btcontrol/main/R$id;->main_layout_ll:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->mainRootLl:Landroid/widget/LinearLayout;

    const/4 v0, 0x4

    new-array v0, v0, [Landroid/widget/TextView;

    .line 169
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->dashboard:Landroid/widget/RadioButton;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->family:Landroid/widget/RadioButton;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->support:Landroid/widget/RadioButton;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->set:Landroid/widget/RadioButton;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    invoke-static {p0, v0}, Lcom/chipsea/btcontrol/newversion/utils/FontUtils;->setNumTypeFace(Landroid/content/Context;[Landroid/widget/TextView;)V

    .line 172
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->dashboard:Landroid/widget/RadioButton;

    invoke-virtual {v0, p0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 173
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->family:Landroid/widget/RadioButton;

    invoke-virtual {v0, p0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 174
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->support:Landroid/widget/RadioButton;

    invoke-virtual {v0, p0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 175
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->set:Landroid/widget/RadioButton;

    invoke-virtual {v0, p0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 176
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->upScale:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private tokenCheck()V
    .registers 11

    .line 110
    invoke-static {p0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v0

    .line 111
    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getAccountInfo()Lcom/chipsea/mode/AccountInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v1

    if-eqz v1, :cond_61

    .line 112
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 113
    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getHeadInfo()Lcom/chipsea/mode/HeadInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/chipsea/mode/HeadInfo;->getToken_expirytime()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_61

    .line 114
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_29

    goto :goto_61

    .line 117
    :cond_29
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    sub-long v5, v3, v1

    const-wide/32 v7, 0x240c8400

    cmp-long v9, v5, v7

    if-lez v9, :cond_3a

    cmp-long v5, v1, v3

    if-ltz v5, :cond_61

    .line 119
    :cond_3a
    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getAccountInfo()Lcom/chipsea/mode/AccountInfo;

    move-result-object v0

    .line 120
    new-instance v8, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-direct {v8, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    .line 121
    invoke-virtual {v0}, Lcom/chipsea/mode/AccountInfo;->getEmail()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v0}, Lcom/chipsea/mode/AccountInfo;->getPassword()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/util/StandardUtil;->md5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, ""

    move-object v1, v8

    invoke-virtual/range {v1 .. v7}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->login(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    new-instance v0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity$1;

    invoke-direct {v0, p0, v8}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity$1;-><init>(Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;Lcom/chipsea/btcontrol/helper/HttpsBusiness;)V

    invoke-virtual {v8, v0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    nop

    :cond_61
    :goto_61
    return-void
.end method


# virtual methods
.method public bluetoothUpScale()V
    .registers 3

    .line 92
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/chipsea/btcontrol/upscale/BluetoothUpScaleActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v1, 0x5b

    .line 93
    invoke-virtual {p0, v0, v1}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public onBackPressed()V
    .registers 5

    .line 143
    iget-boolean v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->doubleBackToExitPressedOnce:Z

    if-eqz v0, :cond_15

    .line 144
    invoke-static {}, Lcom/chipsea/code/business/ActivityBusiness;->getInstance()Lcom/chipsea/code/business/ActivityBusiness;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/business/ActivityBusiness;->finishAllActivity()V

    .line 145
    invoke-static {}, Lcom/chipsea/code/util/ActivityUtil;->getInstance()Lcom/chipsea/code/util/ActivityUtil;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/chipsea/code/util/ActivityUtil;->AppExit(Landroid/content/Context;)V

    .line 146
    invoke-super {p0}, Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;->onBackPressed()V

    :cond_15
    const/4 v0, 0x1

    .line 148
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->doubleBackToExitPressedOnce:Z

    .line 150
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity$2;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity$2;-><init>(Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;)V

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 157
    sget v0, Lcom/leaone/btcontrol/main/R$string;->keyback:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 201
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    .line 202
    sget v0, Lcom/leaone/btcontrol/main/R$id;->rb_dashboard:I

    const/4 v1, 0x0

    if-ne p1, v0, :cond_f

    .line 203
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->viewPager:Lcom/chipsea/btcontrol/newversion/view/widget/CustomViewPager;

    invoke-virtual {p1, v1, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/CustomViewPager;->setCurrentItem(IZ)V

    goto :goto_41

    .line 204
    :cond_f
    sget v0, Lcom/leaone/btcontrol/main/R$id;->rb_family:I

    if-ne p1, v0, :cond_1a

    .line 205
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->viewPager:Lcom/chipsea/btcontrol/newversion/view/widget/CustomViewPager;

    const/4 v0, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/CustomViewPager;->setCurrentItem(IZ)V

    goto :goto_41

    .line 206
    :cond_1a
    sget v0, Lcom/leaone/btcontrol/main/R$id;->rb_support:I

    if-ne p1, v0, :cond_25

    .line 207
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->viewPager:Lcom/chipsea/btcontrol/newversion/view/widget/CustomViewPager;

    const/4 v0, 0x2

    invoke-virtual {p1, v0, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/CustomViewPager;->setCurrentItem(IZ)V

    goto :goto_41

    .line 208
    :cond_25
    sget v0, Lcom/leaone/btcontrol/main/R$id;->iv_up_scale:I

    if-ne p1, v0, :cond_3b

    .line 209
    invoke-static {p0}, Lcom/chipsea/code/business/ScaleParser;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/business/ScaleParser;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/business/ScaleParser;->isBluetoothBounded()Z

    move-result p1

    if-nez p1, :cond_37

    .line 210
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->upScaleFirest()V

    goto :goto_41

    .line 212
    :cond_37
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->bluetoothUpScale()V

    goto :goto_41

    .line 215
    :cond_3b
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->viewPager:Lcom/chipsea/btcontrol/newversion/view/widget/CustomViewPager;

    const/4 v0, 0x3

    invoke-virtual {p1, v0, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/CustomViewPager;->setCurrentItem(IZ)V

    :goto_41
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 70
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;->onCreate(Landroid/os/Bundle;)V

    .line 71
    invoke-static {}, Lcom/chipsea/code/business/ActivityBusiness;->getInstance()Lcom/chipsea/code/business/ActivityBusiness;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/chipsea/code/business/ActivityBusiness;->addActivity(Landroid/app/Activity;)V

    .line 72
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_base:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->setContentView(I)V

    const-string p1, "NewMainActivity"

    const-string v0, "++onCreate++"

    .line 74
    invoke-static {p1, v0}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->initView()V

    .line 76
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->initData()V

    .line 77
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->tokenCheck()V

    .line 79
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "bluetoothUpScale"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_2f

    .line 80
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->bluetoothUpScale()V

    :cond_2f
    return-void
.end method

.method protected onDestroy()V
    .registers 1

    .line 244
    invoke-super {p0}, Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .registers 1

    .line 239
    invoke-super {p0}, Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .registers 3

    .line 98
    invoke-super {p0}, Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;->onResume()V

    .line 99
    sget-boolean v0, Lcom/chipsea/btcontrol/newversion/config/Config;->upScaleSuccess:Z

    if-eqz v0, :cond_16

    .line 100
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->mTabRg:Landroid/widget/RadioGroup;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->rb_dashboard:I

    invoke-virtual {v0, v1}, Landroid/widget/RadioGroup;->check(I)V

    .line 101
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->viewPager:Lcom/chipsea/btcontrol/newversion/view/widget/CustomViewPager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/CustomViewPager;->setCurrentItem(IZ)V

    .line 102
    sput-boolean v1, Lcom/chipsea/btcontrol/newversion/config/Config;->upScaleSuccess:Z

    :cond_16
    return-void
.end method

.method public upScaleFirest()V
    .registers 3

    .line 87
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 88
    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
