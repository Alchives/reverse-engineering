.class public Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;
.super Landroidx/fragment/app/FragmentActivity;
.source "RoleAddActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/activity/family/RoleAddActivity$ViewHolder;
    }
.end annotation


# instance fields
.field private crurrentF:Landroidx/fragment/app/Fragment;

.field private index:I

.field private isMatch:Z

.field private mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

.field private mFragmentManager:Landroidx/fragment/app/FragmentManager;

.field private mFragments:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/Fragment;",
            ">;"
        }
    .end annotation
.end field

.field private mHolder:Lcom/chipsea/btcontrol/activity/family/RoleAddActivity$ViewHolder;

.field private mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

.field private mRoleInfo:Lcom/chipsea/mode/RoleInfo;

.field private scaleProperty:B

.field private scaleWeight:Ljava/lang/String;

.field private weightValue:F


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    return-void
.end method

.method private closeLoadDailog()V
    .registers 2

    .line 123
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

    if-eqz v0, :cond_7

    .line 124
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/LoadDialog;->dismiss()V

    :cond_7
    return-void
.end method

.method private initView()V
    .registers 5

    .line 70
    new-instance v0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity$ViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;Lcom/chipsea/btcontrol/activity/family/RoleAddActivity$1;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mHolder:Lcom/chipsea/btcontrol/activity/family/RoleAddActivity$ViewHolder;

    .line 71
    sget v1, Lcom/leaone/btcontrol/main/R$id;->role_add_up:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity$ViewHolder;->up:Lcom/chipsea/view/text/CustomTextView;

    .line 72
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mHolder:Lcom/chipsea/btcontrol/activity/family/RoleAddActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->role_add_down:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity$ViewHolder;->down:Lcom/chipsea/view/text/CustomTextView;

    .line 74
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mHolder:Lcom/chipsea/btcontrol/activity/family/RoleAddActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity$ViewHolder;->up:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 75
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mHolder:Lcom/chipsea/btcontrol/activity/family/RoleAddActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity$ViewHolder;->down:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 76
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mFragmentManager:Landroidx/fragment/app/FragmentManager;

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mFragments:Ljava/util/ArrayList;

    .line 78
    new-instance v1, Lcom/chipsea/btcontrol/fragment/role/NicknameFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/role/NicknameFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 79
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/role/SexFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/role/SexFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 80
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 81
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 82
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mFragments:Ljava/util/ArrayList;

    iget v1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->index:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/Fragment;

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->crurrentF:Landroidx/fragment/app/Fragment;

    .line 83
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mFragmentManager:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 84
    sget v1, Lcom/leaone/btcontrol/main/R$id;->role_fragmnet:I

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mFragments:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/fragment/app/Fragment;

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 85
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    .line 87
    new-instance v0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    .line 88
    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    .line 89
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "DynamicFragment"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getFloatExtra(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->weightValue:F

    .line 90
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "ScaleWeight"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->scaleWeight:Ljava/lang/String;

    .line 91
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "ScaleProperty"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getByteExtra(Ljava/lang/String;B)B

    move-result v0

    iput-byte v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->scaleProperty:B

    .line 92
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "isMatch"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->isMatch:Z

    .line 93
    invoke-static {p0}, Lcom/chipsea/view/dialog/LoadDialog;->getShowDialog(Landroid/content/Context;)Lcom/chipsea/view/dialog/LoadDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

    return-void
.end method

.method private onFragment(I)Z
    .registers 5

    .line 135
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    if-nez v0, :cond_b

    .line 136
    new-instance v0, Lcom/chipsea/mode/RoleInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/RoleInfo;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    .line 138
    :cond_b
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mFragments:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/fragment/app/Fragment;

    .line 139
    instance-of v0, p1, Lcom/chipsea/btcontrol/fragment/role/NicknameFragment;

    const/4 v1, 0x1

    if-eqz v0, :cond_68

    .line 140
    invoke-static {}, Lcom/chipsea/btcontrol/fragment/role/NicknameFragment;->getNickName()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 141
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_30

    .line 142
    sget p1, Lcom/leaone/btcontrol/main/R$string;->nameCannotBeNull:I

    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->showToast(I)V

    return v1

    .line 146
    :cond_30
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_62

    invoke-static {p1}, Lcom/chipsea/code/util/StandardUtil;->isNameOk(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_43

    goto :goto_62

    .line 150
    :cond_43
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5c

    const/16 v0, 0x10

    .line 151
    invoke-static {p1, v0}, Lcom/chipsea/code/util/StandardUtil;->isTextLengthLimitOver(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_56

    goto :goto_5c

    .line 155
    :cond_56
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v0, p1}, Lcom/chipsea/mode/RoleInfo;->setNickname(Ljava/lang/String;)V

    goto :goto_b1

    .line 152
    :cond_5c
    :goto_5c
    sget p1, Lcom/leaone/btcontrol/main/R$string;->nameLengthOver:I

    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->showToast(I)V

    return v1

    .line 147
    :cond_62
    :goto_62
    sget p1, Lcom/leaone/btcontrol/main/R$string;->nameReinput:I

    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->showToast(I)V

    return v1

    .line 156
    :cond_68
    instance-of v0, p1, Lcom/chipsea/btcontrol/fragment/role/SexFragment;

    if-eqz v0, :cond_80

    .line 157
    sget p1, Lcom/chipsea/btcontrol/fragment/role/SexFragment;->sex:I

    if-ne p1, v1, :cond_78

    .line 158
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    const-string v0, "\u7537"

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleInfo;->setSex(Ljava/lang/String;)V

    goto :goto_b1

    .line 160
    :cond_78
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    const-string v0, "\u5973"

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleInfo;->setSex(Ljava/lang/String;)V

    goto :goto_b1

    .line 162
    :cond_80
    instance-of v0, p1, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;

    if-eqz v0, :cond_8e

    .line 163
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-static {}, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->getDate()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleInfo;->setBirthday(Ljava/lang/String;)V

    goto :goto_b1

    .line 164
    :cond_8e
    instance-of p1, p1, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;

    if-eqz p1, :cond_b1

    .line 165
    invoke-static {p0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/util/PrefsUtil;->getIntLengthUnit()I

    move-result p1

    const/16 v0, 0x579

    if-ne p1, v0, :cond_a8

    .line 167
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-static {p0}, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->getModeInch(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleInfo;->setHeight(I)V

    goto :goto_b1

    .line 169
    :cond_a8
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-static {}, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->getModeMitr()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleInfo;->setHeight(I)V

    :cond_b1
    :goto_b1
    const/4 p1, 0x0

    return p1
.end method

.method private showToast(I)V
    .registers 3

    const/4 v0, 0x0

    .line 180
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private showToast(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    .line 176
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private switchContent(IZ)V
    .registers 5

    .line 191
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mFragments:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/fragment/app/Fragment;

    if-eqz p1, :cond_46

    .line 193
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mFragmentManager:Landroidx/fragment/app/FragmentManager;

    .line 194
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    if-eqz p2, :cond_1a

    .line 196
    sget p2, Lcom/leaone/btcontrol/main/R$anim;->role_slide_right_in:I

    sget v1, Lcom/leaone/btcontrol/main/R$anim;->role_slide_left_out:I

    invoke-virtual {v0, p2, v1}, Landroidx/fragment/app/FragmentTransaction;->setCustomAnimations(II)Landroidx/fragment/app/FragmentTransaction;

    goto :goto_21

    .line 198
    :cond_1a
    sget p2, Lcom/leaone/btcontrol/main/R$anim;->role_slide_left_in:I

    sget v1, Lcom/leaone/btcontrol/main/R$anim;->role_slide_right_out:I

    invoke-virtual {v0, p2, v1}, Landroidx/fragment/app/FragmentTransaction;->setCustomAnimations(II)Landroidx/fragment/app/FragmentTransaction;

    .line 200
    :goto_21
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result p2

    if-nez p2, :cond_37

    .line 201
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->crurrentF:Landroidx/fragment/app/Fragment;

    invoke-virtual {v0, p2}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p2

    sget v0, Lcom/leaone/btcontrol/main/R$id;->role_fragmnet:I

    .line 202
    invoke-virtual {p2, v0, p1}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    goto :goto_44

    .line 204
    :cond_37
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->crurrentF:Landroidx/fragment/app/Fragment;

    invoke-virtual {v0, p2}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroidx/fragment/app/FragmentTransaction;->show(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    .line 206
    :goto_44
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->crurrentF:Landroidx/fragment/app/Fragment;

    :cond_46
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .line 98
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mHolder:Lcom/chipsea/btcontrol/activity/family/RoleAddActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity$ViewHolder;->up:Lcom/chipsea/view/text/CustomTextView;

    const/4 v1, 0x1

    if-ne p1, v0, :cond_20

    .line 99
    iget p1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->index:I

    if-nez p1, :cond_16

    .line 100
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->finish()V

    .line 101
    sget p1, Lcom/leaone/btcontrol/main/R$anim;->slide_left_in:I

    sget v0, Lcom/leaone/btcontrol/main/R$anim;->slide_right_out:I

    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->overridePendingTransition(II)V

    goto :goto_75

    :cond_16
    if-lt p1, v1, :cond_75

    sub-int/2addr p1, v1

    .line 103
    iput p1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->index:I

    const/4 v0, 0x0

    .line 104
    invoke-direct {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->switchContent(IZ)V

    goto :goto_75

    .line 107
    :cond_20
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mHolder:Lcom/chipsea/btcontrol/activity/family/RoleAddActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity$ViewHolder;->down:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v0, :cond_75

    .line 108
    iget p1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->index:I

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mFragments:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v1

    if-ge p1, v0, :cond_43

    .line 109
    iget p1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->index:I

    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->onFragment(I)Z

    move-result p1

    if-eqz p1, :cond_3a

    return-void

    .line 112
    :cond_3a
    iget p1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->index:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->index:I

    .line 113
    invoke-direct {p0, p1, v1}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->switchContent(IZ)V

    goto :goto_75

    .line 114
    :cond_43
    iget p1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->index:I

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mFragments:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v1

    if-ne p1, v0, :cond_75

    .line 115
    iget p1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->index:I

    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->onFragment(I)Z

    .line 116
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

    invoke-virtual {p1}, Lcom/chipsea/view/dialog/LoadDialog;->show()V

    .line 117
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v3}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v3

    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->createRole(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_75
    :goto_75
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 58
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 59
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_role_add:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->setContentView(I)V

    .line 60
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->initView()V

    return-void
.end method

.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    .line 246
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->showToast(Ljava/lang/String;)V

    .line 247
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->closeLoadDailog()V

    return-void
.end method

.method protected onPause()V
    .registers 1

    .line 65
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onPause()V

    .line 66
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->closeLoadDailog()V

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 7

    .line 213
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->closeLoadDailog()V

    if-eqz p1, :cond_98

    .line 215
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p2

    .line 216
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p2}, Lcom/chipsea/code/engine/DataEngine;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setAccount_id(I)V

    .line 217
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Lcom/chipsea/mode/RoleInfo;->setId(I)V

    .line 218
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-static {}, Lcom/chipsea/code/util/TimeUtil;->getCurDateAndTime()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleInfo;->setCreate_time(Ljava/lang/String;)V

    .line 219
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p2, p1}, Lcom/chipsea/code/engine/DataEngine;->storeRole(Lcom/chipsea/mode/RoleInfo;)V

    .line 220
    invoke-virtual {p2}, Lcom/chipsea/code/engine/DataEngine;->hasMainRole()Z

    move-result p1

    if-eqz p1, :cond_73

    .line 221
    iget p1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->weightValue:F

    const/4 v0, 0x0

    const/4 v1, -0x1

    cmpl-float p1, p1, v0

    if-eqz p1, :cond_5f

    .line 222
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p2, p1}, Lcom/chipsea/code/engine/DataEngine;->setRole(Lcom/chipsea/mode/RoleInfo;)V

    .line 223
    iget p1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->weightValue:F

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->scaleWeight:Ljava/lang/String;

    iget-byte v2, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->scaleProperty:B

    iget-object v3, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p2, p1, v0, v2, v3}, Lcom/chipsea/code/engine/DataEngine;->onAddWeight(FLjava/lang/String;BLcom/chipsea/mode/RoleInfo;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p1

    .line 224
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    const-string v0, "DynamicFragment"

    .line 225
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 226
    invoke-virtual {p0, v1, p2}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->setResult(ILandroid/content/Intent;)V

    goto :goto_8e

    .line 227
    :cond_5f
    iget-boolean p1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->isMatch:Z

    if-eqz p1, :cond_8e

    .line 228
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 229
    sget-object p2, Lcom/chipsea/mode/RoleInfo;->ROLE_KEY:Ljava/lang/String;

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 230
    invoke-virtual {p0, v1, p1}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->setResult(ILandroid/content/Intent;)V

    goto :goto_8e

    .line 233
    :cond_73
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p2, p1}, Lcom/chipsea/code/engine/DataEngine;->setRole(Lcom/chipsea/mode/RoleInfo;)V

    .line 234
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->mRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p2, p1}, Lcom/chipsea/code/engine/DataEngine;->setMainRole(Lcom/chipsea/mode/RoleInfo;)V

    .line 235
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 236
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->startActivity(Landroid/content/Intent;)V

    .line 237
    invoke-static {}, Lcom/chipsea/code/business/ActivityBusiness;->getInstance()Lcom/chipsea/code/business/ActivityBusiness;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/business/ActivityBusiness;->finishAllActivity()V

    .line 239
    :cond_8e
    :goto_8e
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->finish()V

    .line 240
    sget p1, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget p2, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {p0, p1, p2}, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;->overridePendingTransition(II)V

    :cond_98
    return-void
.end method
