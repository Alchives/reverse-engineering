.class public Lcom/chipsea/btcontrol/activity/account/RegisterActivity;
.super Lcom/chipsea/btcontrol/activity/CommonActivity;
.source "RegisterActivity.java"

# interfaces
.implements Lcom/chipsea/code/listener/ApiImplListener;
.implements Lcom/chipsea/btcontrol/DilogClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;
    }
.end annotation


# instance fields
.field private email:Ljava/lang/String;

.field private mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

.field private mDialog:Lcom/chipsea/view/dialog/LoadDialog;

.field private mPassword:Ljava/lang/String;

.field private mViewHolder:Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;

.field private privacy_util:Lcom/chipsea/btcontrol/Privacy_Util;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;-><init>()V

    return-void
.end method

.method private closeLoadDailog()V
    .registers 2

    .line 107
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mDialog:Lcom/chipsea/view/dialog/LoadDialog;

    if-eqz v0, :cond_7

    .line 108
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/LoadDialog;->dismiss()V

    :cond_7
    return-void
.end method

.method private getVerificationCode()V
    .registers 4

    .line 117
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;->phoneNumber:Lcom/chipsea/view/edit/CustomEditText;

    invoke-virtual {v0}, Lcom/chipsea/view/edit/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->email:Ljava/lang/String;

    const-string v1, ""

    .line 118
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 119
    sget v0, Lcom/leaone/btcontrol/main/R$string;->rlAccountEmptyTip:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->showToast(I)V

    return-void

    .line 123
    :cond_1c
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->email:Ljava/lang/String;

    invoke-static {v0}, Lcom/chipsea/code/util/StandardUtil;->isEmail(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2a

    .line 124
    sget v0, Lcom/leaone/btcontrol/main/R$string;->rlPhoneNumberTip:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->showToast(I)V

    return-void

    .line 128
    :cond_2a
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;->password:Lcom/chipsea/view/edit/CustomEditText;

    invoke-virtual {v0}, Lcom/chipsea/view/edit/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mPassword:Ljava/lang/String;

    .line 129
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 130
    sget v0, Lcom/leaone/btcontrol/main/R$string;->rlPwdEmptyTip:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->showToast(I)V

    return-void

    .line 133
    :cond_44
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->email:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->getVericode(Ljava/lang/String;I)V

    .line 134
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    return-void
.end method

.method private initView()V
    .registers 3

    .line 138
    new-instance v0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/account/RegisterActivity;Lcom/chipsea/btcontrol/activity/account/RegisterActivity$1;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;

    .line 139
    sget v1, Lcom/leaone/btcontrol/main/R$id;->register_phone_number:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/edit/CustomEditText;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;->phoneNumber:Lcom/chipsea/view/edit/CustomEditText;

    .line 140
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->register_password:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/edit/CustomEditText;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;->password:Lcom/chipsea/view/edit/CustomEditText;

    .line 141
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->ensure_password:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/edit/CustomEditText;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;->ensurePwd:Lcom/chipsea/view/edit/CustomEditText;

    .line 142
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->register:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;->register:Lcom/chipsea/view/text/CustomTextView;

    .line 143
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->xieyi_cb:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;->privacyCb:Landroid/widget/CheckBox;

    .line 144
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->protocol_txt_tv:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;->privacyTv:Landroid/widget/TextView;

    .line 145
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->yinsi_ctv:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;->yinsiCtv:Lcom/chipsea/view/text/CustomTextView;

    .line 146
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;->register:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 150
    new-instance v0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    .line 151
    invoke-static {p0}, Lcom/chipsea/view/dialog/LoadDialog;->getShowDialog(Landroid/content/Context;)Lcom/chipsea/view/dialog/LoadDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mDialog:Lcom/chipsea/view/dialog/LoadDialog;

    return-void
.end method

.method private register()V
    .registers 5

    .line 60
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;->phoneNumber:Lcom/chipsea/view/edit/CustomEditText;

    invoke-virtual {v0}, Lcom/chipsea/view/edit/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->email:Ljava/lang/String;

    const-string v1, ""

    .line 61
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 62
    sget v0, Lcom/leaone/btcontrol/main/R$string;->rlAccountEmptyTip:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->showToast(I)V

    return-void

    .line 66
    :cond_1c
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->email:Ljava/lang/String;

    invoke-static {v0}, Lcom/chipsea/code/util/StandardUtil;->isEmail(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2a

    .line 67
    sget v0, Lcom/leaone/btcontrol/main/R$string;->rlPhoneNumberTip:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->showToast(I)V

    return-void

    .line 71
    :cond_2a
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;->password:Lcom/chipsea/view/edit/CustomEditText;

    invoke-virtual {v0}, Lcom/chipsea/view/edit/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mPassword:Ljava/lang/String;

    .line 73
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 74
    sget v0, Lcom/leaone/btcontrol/main/R$string;->rlPwdEmptyTip:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->showToast(I)V

    return-void

    .line 78
    :cond_44
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;->ensurePwd:Lcom/chipsea/view/edit/CustomEditText;

    invoke-virtual {v0}, Lcom/chipsea/view/edit/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5c

    .line 79
    sget v0, Lcom/leaone/btcontrol/main/R$string;->rlPwdInputTip:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->showToast(I)V

    return-void

    .line 83
    :cond_5c
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mPassword:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x12

    if-gt v0, v1, :cond_99

    const/4 v1, 0x6

    if-ge v0, v1, :cond_6a

    goto :goto_99

    .line 89
    :cond_6a
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mPassword:Ljava/lang/String;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;->ensurePwd:Lcom/chipsea/view/edit/CustomEditText;

    invoke-virtual {v1}, Lcom/chipsea/view/edit/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_84

    .line 90
    sget v0, Lcom/leaone/btcontrol/main/R$string;->rlPwdDifferentTip:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->showToast(I)V

    return-void

    .line 95
    :cond_84
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->email:Ljava/lang/String;

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mPassword:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->regist(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    .line 97
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mDialog:Lcom/chipsea/view/dialog/LoadDialog;

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/LoadDialog;->show()V

    return-void

    .line 85
    :cond_99
    :goto_99
    sget v0, Lcom/leaone/btcontrol/main/R$string;->rlLengthLimitTip:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->showToast(I)V

    return-void
.end method


# virtual methods
.method public canle()V
    .registers 3

    .line 176
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;->register:Lcom/chipsea/view/text/CustomTextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setEnabled(Z)V

    .line 177
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;->register:Lcom/chipsea/view/text/CustomTextView;

    sget v1, Lcom/leaone/btcontrol/main/R$drawable;->account_no_button_solid_corner_box:I

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setBackgroundResource(I)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    .line 38
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onCreate(Landroid/os/Bundle;)V

    .line 39
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_register:I

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$color;->activityBackground:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    sget v1, Lcom/leaone/btcontrol/main/R$string;->logonRegister:I

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->setContentSubView(IIII)V

    .line 40
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->initView()V

    return-void
.end method

.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    .line 170
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->showToast(Ljava/lang/String;)V

    .line 171
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->closeLoadDailog()V

    return-void
.end method

.method protected onOtherClick(Landroid/view/View;)V
    .registers 3

    .line 45
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;->register:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v0, :cond_a

    .line 47
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->register()V

    goto :goto_21

    .line 48
    :cond_a
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;->yinsiCtv:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v0, :cond_21

    .line 49
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/chipsea/btcontrol/activity/setting/LiencesActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 50
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->startActivity(Landroid/content/Intent;)V

    .line 51
    sget p1, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget v0, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->overridePendingTransition(II)V

    :cond_21
    :goto_21
    return-void
.end method

.method protected onPause()V
    .registers 1

    .line 102
    invoke-super {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onPause()V

    .line 103
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->closeLoadDailog()V

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 4

    .line 161
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->closeLoadDailog()V

    if-eqz p1, :cond_15

    .line 162
    invoke-static {}, Lcom/chipsea/mode/json/JsonLoginInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    if-ne p2, v0, :cond_15

    .line 163
    invoke-static {p0}, Lcom/chipsea/code/business/JsonBusiness;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/business/JsonBusiness;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/chipsea/code/business/JsonBusiness;->onRegist(Ljava/lang/Object;)V

    .line 164
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->skip()V

    :cond_15
    return-void
.end method

.method public skip()V
    .registers 3

    .line 205
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/chipsea/btcontrol/activity/account/LoginActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 206
    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->startActivity(Landroid/content/Intent;)V

    .line 207
    sget v0, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget v1, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {p0, v0, v1}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->overridePendingTransition(II)V

    .line 209
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->finish()V

    return-void
.end method

.method public sure()V
    .registers 3

    .line 182
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;->register:Lcom/chipsea/view/text/CustomTextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setEnabled(Z)V

    .line 183
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;->register:Lcom/chipsea/view/text/CustomTextView;

    sget v1, Lcom/leaone/btcontrol/main/R$drawable;->account_button_solid_corner_box:I

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setBackgroundResource(I)V

    return-void
.end method

.method public toyinsi(Landroid/view/View;)V
    .registers 3

    .line 187
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/chipsea/btcontrol/activity/setting/LiencesActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 188
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->startActivity(Landroid/content/Intent;)V

    .line 189
    sget p1, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget v0, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;->overridePendingTransition(II)V

    return-void
.end method
