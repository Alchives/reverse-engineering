.class public Lcom/chipsea/btcontrol/activity/account/LoginActivity;
.super Lcom/chipsea/btcontrol/activity/CommonActivity;
.source "LoginActivity.java"

# interfaces
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;
    }
.end annotation


# instance fields
.field private mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

.field private mDataEngine:Lcom/chipsea/code/engine/DataEngine;

.field private mDialog:Lcom/chipsea/view/dialog/LoadDialog;

.field private mViewHolder:Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;

.field private password:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;-><init>()V

    return-void
.end method

.method private closeLoadDialog()V
    .registers 2

    .line 159
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->mDialog:Lcom/chipsea/view/dialog/LoadDialog;

    if-eqz v0, :cond_a

    .line 160
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/LoadDialog;->dismiss()V

    const/4 v0, 0x0

    .line 161
    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->mDialog:Lcom/chipsea/view/dialog/LoadDialog;

    :cond_a
    return-void
.end method

.method private initView()V
    .registers 3

    .line 97
    new-instance v0, Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/account/LoginActivity;Lcom/chipsea/btcontrol/activity/account/LoginActivity$1;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;

    .line 98
    sget v1, Lcom/leaone/btcontrol/main/R$id;->login_phone_number:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/edit/CustomEditText;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;->phoneNumber:Lcom/chipsea/view/edit/CustomEditText;

    .line 99
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->login_password:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/edit/CustomEditText;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;->password:Lcom/chipsea/view/edit/CustomEditText;

    .line 100
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->login:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;->login:Lcom/chipsea/view/text/CustomTextView;

    .line 101
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->login_register:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;->register:Lcom/chipsea/view/text/CustomTextView;

    .line 102
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->login_forget_password:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;->forgetPasswod:Lcom/chipsea/view/text/CustomTextView;

    .line 104
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;->login:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;->register:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 106
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;->forgetPasswod:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 108
    new-instance v0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    .line 109
    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    .line 110
    invoke-static {p0}, Lcom/chipsea/view/dialog/LoadDialog;->getShowDialog(Landroid/content/Context;)Lcom/chipsea/view/dialog/LoadDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->mDialog:Lcom/chipsea/view/dialog/LoadDialog;

    return-void
.end method

.method private login()V
    .registers 8

    .line 71
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;->phoneNumber:Lcom/chipsea/view/edit/CustomEditText;

    invoke-virtual {v0}, Lcom/chipsea/view/edit/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v0, ""

    .line 72
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 73
    sget v0, Lcom/leaone/btcontrol/main/R$string;->rlAccountEmptyTip:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->showToast(I)V

    return-void

    .line 76
    :cond_1a
    invoke-static {v2}, Lcom/chipsea/code/util/StandardUtil;->isEmail(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_26

    .line 77
    sget v0, Lcom/leaone/btcontrol/main/R$string;->rlPhoneNumberTip:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->showToast(I)V

    return-void

    .line 80
    :cond_26
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;->password:Lcom/chipsea/view/edit/CustomEditText;

    invoke-virtual {v1}, Lcom/chipsea/view/edit/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->password:Ljava/lang/String;

    .line 81
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    .line 82
    sget v0, Lcom/leaone/btcontrol/main/R$string;->rlPwdTip:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->showToast(I)V

    return-void

    .line 86
    :cond_40
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->password:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x12

    if-gt v0, v1, :cond_5f

    const/4 v1, 0x6

    if-ge v0, v1, :cond_4e

    goto :goto_5f

    :cond_4e
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 91
    iget-object v6, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->password:Ljava/lang/String;

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->onLogin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->mDialog:Lcom/chipsea/view/dialog/LoadDialog;

    if-eqz v0, :cond_5e

    .line 93
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/LoadDialog;->show()V

    :cond_5e
    return-void

    .line 88
    :cond_5f
    :goto_5f
    sget v0, Lcom/leaone/btcontrol/main/R$string;->rlLengthLimitTip:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->showToast(I)V

    return-void
.end method

.method private onLogin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 13

    .line 152
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    if-eqz v0, :cond_15

    if-nez p5, :cond_7

    goto :goto_b

    .line 153
    :cond_7
    invoke-static {p5}, Lcom/chipsea/code/util/StandardUtil;->md5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    :goto_b
    move-object v5, p5

    const-string v6, "data"

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v6}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->login(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_15
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    .line 37
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onCreate(Landroid/os/Bundle;)V

    .line 38
    invoke-static {}, Lcom/chipsea/code/business/ActivityBusiness;->getInstance()Lcom/chipsea/code/business/ActivityBusiness;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/chipsea/code/business/ActivityBusiness;->addActivity(Landroid/app/Activity;)V

    .line 39
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_login:I

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$color;->activityBackground:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    sget v1, Lcom/leaone/btcontrol/main/R$string;->logonLogin:I

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->setContentSubView(IIII)V

    .line 40
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    .line 41
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->initView()V

    return-void
.end method

.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    .line 139
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->showToast(Ljava/lang/String;)V

    .line 140
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->closeLoadDialog()V

    return-void
.end method

.method public onOtherClick(Landroid/view/View;)V
    .registers 3

    .line 52
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;->login:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v0, :cond_a

    .line 53
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->login()V

    goto :goto_39

    .line 54
    :cond_a
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;->register:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v0, :cond_22

    .line 55
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 56
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->startActivity(Landroid/content/Intent;)V

    .line 57
    sget p1, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget v0, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->overridePendingTransition(II)V

    goto :goto_39

    .line 59
    :cond_22
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;->forgetPasswod:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v0, :cond_39

    .line 60
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 61
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->startActivity(Landroid/content/Intent;)V

    .line 62
    sget p1, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget v0, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->overridePendingTransition(II)V

    :cond_39
    :goto_39
    return-void
.end method

.method protected onPause()V
    .registers 1

    .line 46
    invoke-super {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onPause()V

    .line 47
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->closeLoadDialog()V

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 4

    .line 115
    const-class v0, Lcom/chipsea/mode/json/JsonLoginInfo;

    if-ne p2, v0, :cond_51

    if-eqz p1, :cond_2c

    .line 117
    new-instance p2, Lcom/google/gson/Gson;

    invoke-direct {p2}, Lcom/google/gson/Gson;-><init>()V

    .line 118
    invoke-virtual {p2, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 119
    const-class v0, Lcom/chipsea/mode/json/JsonLoginInfo;

    invoke-virtual {p2, p1, v0}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/json/JsonLoginInfo;

    .line 120
    new-instance p2, Lcom/chipsea/code/business/JsonBusiness;

    invoke-direct {p2, p0}, Lcom/chipsea/code/business/JsonBusiness;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->password:Ljava/lang/String;

    invoke-virtual {p2, p1, v0}, Lcom/chipsea/code/business/JsonBusiness;->onJsonLogin(Lcom/chipsea/mode/json/JsonLoginInfo;Ljava/lang/String;)V

    .line 121
    invoke-static {p0}, Lcom/chipsea/code/business/SyncBusiness;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/business/SyncBusiness;

    move-result-object p2

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonLoginInfo;->getRole()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/chipsea/code/business/SyncBusiness;->syncRoleData(Ljava/util/List;)V

    .line 123
    :cond_2c
    invoke-static {p0}, Lcom/chipsea/btcontrol/helper/AlarmBusiness;->setAllAlarm(Landroid/content/Context;)V

    .line 124
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 125
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p2}, Lcom/chipsea/code/engine/DataEngine;->hasMainRole()Z

    move-result p2

    if-eqz p2, :cond_42

    .line 126
    const-class p2, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    invoke-virtual {p1, p0, p2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    goto :goto_47

    .line 130
    :cond_42
    const-class p2, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;

    invoke-virtual {p1, p0, p2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 132
    :goto_47
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->startActivity(Landroid/content/Intent;)V

    .line 133
    sget p1, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget p2, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {p0, p1, p2}, Lcom/chipsea/btcontrol/activity/account/LoginActivity;->overridePendingTransition(II)V

    :cond_51
    return-void
.end method
