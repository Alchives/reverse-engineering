.class public Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;
.super Lcom/chipsea/btcontrol/activity/CommonActivity;
.source "ForgetPwdActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;
    }
.end annotation


# instance fields
.field private email:Ljava/lang/String;

.field private instance:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;

.field private mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

.field private mViewHolder:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;

.field private newPassword:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;-><init>()V

    return-void
.end method

.method private getVerificationCode()V
    .registers 4

    .line 92
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;->phoneNumber:Lcom/chipsea/view/edit/CustomEditText;

    invoke-virtual {v0}, Lcom/chipsea/view/edit/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->email:Ljava/lang/String;

    const-string v1, ""

    .line 93
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 94
    sget v0, Lcom/leaone/btcontrol/main/R$string;->rlAccountEmptyTip:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->showToast(I)V

    return-void

    .line 98
    :cond_1c
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->email:Ljava/lang/String;

    invoke-static {v0}, Lcom/chipsea/code/util/StandardUtil;->isEmail(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2a

    .line 99
    sget v0, Lcom/leaone/btcontrol/main/R$string;->rlPhoneNumberTip:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->showToast(I)V

    return-void

    .line 103
    :cond_2a
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;->password:Lcom/chipsea/view/edit/CustomEditText;

    invoke-virtual {v0}, Lcom/chipsea/view/edit/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 104
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_42

    .line 105
    sget v0, Lcom/leaone/btcontrol/main/R$string;->rlPwdEmptyTip:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->showToast(I)V

    return-void

    .line 108
    :cond_42
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->email:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->getVericode(Ljava/lang/String;I)V

    return-void
.end method

.method private initView()V
    .registers 3

    .line 112
    new-instance v0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$1;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;

    .line 113
    sget v1, Lcom/leaone/btcontrol/main/R$id;->forget_phone_number:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/edit/CustomEditText;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;->phoneNumber:Lcom/chipsea/view/edit/CustomEditText;

    .line 114
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->forget_new_password:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/edit/CustomEditText;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;->password:Lcom/chipsea/view/edit/CustomEditText;

    .line 115
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->forget_sure_new_password:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/edit/CustomEditText;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;->surePassword:Lcom/chipsea/view/edit/CustomEditText;

    .line 116
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->forget_verification:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/edit/CustomEditText;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;->verificationCode:Lcom/chipsea/view/edit/CustomEditText;

    .line 117
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->forget_get_verification:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;->getVerificationCode:Lcom/chipsea/view/text/CustomTextView;

    .line 118
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->forget_pwd_Submit:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;->submit:Lcom/chipsea/view/text/CustomTextView;

    .line 120
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;->getVerificationCode:Lcom/chipsea/view/text/CustomTextView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->instance:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 121
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;->submit:Lcom/chipsea/view/text/CustomTextView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->instance:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 123
    new-instance v0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    .line 124
    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    return-void
.end method

.method private submit()V
    .registers 5

    .line 50
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;->phoneNumber:Lcom/chipsea/view/edit/CustomEditText;

    invoke-virtual {v0}, Lcom/chipsea/view/edit/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->email:Ljava/lang/String;

    const-string v1, ""

    .line 51
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 52
    sget v0, Lcom/leaone/btcontrol/main/R$string;->rlAccountEmptyTip:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->showToast(I)V

    return-void

    .line 56
    :cond_1c
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;->password:Lcom/chipsea/view/edit/CustomEditText;

    invoke-virtual {v0}, Lcom/chipsea/view/edit/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->newPassword:Ljava/lang/String;

    .line 57
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_36

    .line 58
    sget v0, Lcom/leaone/btcontrol/main/R$string;->rlPwdEmptyTip:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->showToast(I)V

    return-void

    .line 62
    :cond_36
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;->surePassword:Lcom/chipsea/view/edit/CustomEditText;

    invoke-virtual {v0}, Lcom/chipsea/view/edit/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 64
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4e

    .line 65
    sget v0, Lcom/leaone/btcontrol/main/R$string;->rlPwdInputTip:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->showToast(I)V

    return-void

    .line 69
    :cond_4e
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x12

    if-gt v1, v2, :cond_86

    const/4 v2, 0x6

    if-ge v1, v2, :cond_5a

    goto :goto_86

    .line 75
    :cond_5a
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->newPassword:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_68

    .line 76
    sget v0, Lcom/leaone/btcontrol/main/R$string;->rlPwdDifferentTip:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->showToast(I)V

    return-void

    .line 80
    :cond_68
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;->verificationCode:Lcom/chipsea/view/edit/CustomEditText;

    invoke-virtual {v0}, Lcom/chipsea/view/edit/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_7c

    .line 82
    sget v0, Lcom/leaone/btcontrol/main/R$string;->rlVerificationCodeTip:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->showToast(I)V

    return-void

    .line 85
    :cond_7c
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->email:Ljava/lang/String;

    iget-object v3, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->newPassword:Ljava/lang/String;

    invoke-virtual {v1, v2, v3, v0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->passwordReset(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 71
    :cond_86
    :goto_86
    sget v0, Lcom/leaone/btcontrol/main/R$string;->rlLengthLimitTip:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->showToast(I)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    .line 31
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onCreate(Landroid/os/Bundle;)V

    .line 32
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_forget_pwd:I

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$color;->activityBackground:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    sget v1, Lcom/leaone/btcontrol/main/R$string;->forgetPassword:I

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->setContentSubView(IIII)V

    .line 33
    iput-object p0, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->instance:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;

    .line 34
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->initView()V

    return-void
.end method

.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    .line 149
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->showToast(Ljava/lang/String;)V

    return-void
.end method

.method public onOtherClick(Landroid/view/View;)V
    .registers 3

    .line 39
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;->getVerificationCode:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v0, :cond_a

    .line 40
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->getVerificationCode()V

    goto :goto_13

    .line 41
    :cond_a
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;->submit:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v0, :cond_13

    .line 42
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->submit()V

    :cond_13
    :goto_13
    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 4

    if-nez p2, :cond_22

    .line 131
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;->getVerificationCode:Lcom/chipsea/view/text/CustomTextView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/chipsea/view/text/CustomTextView;->setClickable(Z)V

    .line 132
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;->getVerificationCode:Lcom/chipsea/view/text/CustomTextView;

    const-string p2, "180"

    invoke-virtual {p1, p2}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 133
    new-instance p1, Lcom/chipsea/code/business/VerifyCodeBusiness;

    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->instance:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;->getVerificationCode:Lcom/chipsea/view/text/CustomTextView;

    invoke-direct {p1, p2, v0}, Lcom/chipsea/code/business/VerifyCodeBusiness;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V

    .line 136
    invoke-virtual {p1}, Lcom/chipsea/code/business/VerifyCodeBusiness;->startTimer()V

    goto :goto_45

    .line 138
    :cond_22
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/engine/DataEngine;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object p1

    .line 139
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->newPassword:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/chipsea/mode/AccountInfo;->setPassword(Ljava/lang/String;)V

    .line 140
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/chipsea/code/engine/DataEngine;->setAccount(Lcom/chipsea/mode/AccountInfo;)V

    .line 141
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->newPassword:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/chipsea/mode/AccountInfo;->setPassword(Ljava/lang/String;)V

    .line 142
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/chipsea/code/engine/DataEngine;->setAccount(Lcom/chipsea/mode/AccountInfo;)V

    .line 143
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;->finish()V

    :goto_45
    return-void
.end method
