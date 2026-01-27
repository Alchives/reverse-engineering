.class public Lcom/chipsea/view/dialog/PwdChangDialog;
.super Lcom/chipsea/view/dialog/BaseDialog;
.source "PwdChangDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;
    }
.end annotation


# instance fields
.field private instance:Lcom/chipsea/view/dialog/PwdChangDialog;

.field private mApi:Lcom/chipsea/code/business/ApiImpl;

.field private mHolder:Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;

.field private mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

.field private newPassword:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;II)V
    .registers 8

    .line 39
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/BaseDialog;-><init>(Landroid/content/Context;)V

    .line 40
    iput-object p0, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->instance:Lcom/chipsea/view/dialog/PwdChangDialog;

    .line 41
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/view_library/R$layout;->item_pwd_change_view:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 43
    iget-object v1, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->dialog:Landroid/app/Dialog;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/app/Dialog;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 44
    invoke-static {p1}, Lcom/chipsea/view/dialog/LoadDialog;->getShowDialog(Landroid/content/Context;)Lcom/chipsea/view/dialog/LoadDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

    .line 45
    invoke-direct {p0, v0}, Lcom/chipsea/view/dialog/PwdChangDialog;->initView(Landroid/view/View;)V

    .line 46
    invoke-direct {p0, p2}, Lcom/chipsea/view/dialog/PwdChangDialog;->initValue(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/view/dialog/PwdChangDialog;)Ljava/lang/String;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->newPassword:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/chipsea/view/dialog/PwdChangDialog;)Lcom/chipsea/view/dialog/PwdChangDialog;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->instance:Lcom/chipsea/view/dialog/PwdChangDialog;

    return-object p0
.end method

.method static synthetic access$200(Lcom/chipsea/view/dialog/PwdChangDialog;Ljava/lang/String;)V
    .registers 2

    .line 23
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/PwdChangDialog;->showToast(Ljava/lang/String;)V

    return-void
.end method

.method private initValue(Ljava/lang/String;)V
    .registers 6

    if-eqz p1, :cond_1b

    .line 51
    iget-object v0, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->mHolder:Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;->account:Lcom/chipsea/view/text/CustomTextView;

    iget-object v1, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->context:Landroid/content/Context;

    sget v2, Lcom/leaone/btcontrol/view_library/R$string;->settingAccountNumber:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 53
    :cond_1b
    iget-object p1, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->mHolder:Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;->head:Lcom/chipsea/view/CircleImageView;

    iget-object v0, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getMainRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getIcon_image_path()Ljava/lang/String;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/view_library/R$mipmap;->default_head_image:I

    invoke-static {p1, v0, v1}, Lcom/chipsea/code/business/ImageBusiness;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 54
    new-instance p1, Lcom/chipsea/code/business/ApiImpl;

    iget-object v0, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->context:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/chipsea/code/business/ApiImpl;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->mApi:Lcom/chipsea/code/business/ApiImpl;

    .line 55
    new-instance v0, Lcom/chipsea/view/dialog/PwdChangDialog$1;

    invoke-direct {v0, p0}, Lcom/chipsea/view/dialog/PwdChangDialog$1;-><init>(Lcom/chipsea/view/dialog/PwdChangDialog;)V

    invoke-virtual {p1, v0}, Lcom/chipsea/code/business/ApiImpl;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    return-void
.end method

.method private initView(Landroid/view/View;)V
    .registers 4

    .line 74
    new-instance v0, Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;-><init>(Lcom/chipsea/view/dialog/PwdChangDialog;Lcom/chipsea/view/dialog/PwdChangDialog$1;)V

    iput-object v0, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->mHolder:Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;

    .line 75
    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->change_pwd_cancel:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;->cancel:Landroid/widget/ImageView;

    .line 76
    iget-object v0, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->mHolder:Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->change_pwd_head_image:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/CircleImageView;

    iput-object v1, v0, Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;->head:Lcom/chipsea/view/CircleImageView;

    .line 77
    iget-object v0, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->mHolder:Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->change_pwd_account:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;->account:Lcom/chipsea/view/text/CustomTextView;

    .line 78
    iget-object v0, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->mHolder:Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->change_pwd_sure:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;->sure:Lcom/chipsea/view/text/CustomTextView;

    .line 79
    iget-object v0, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->mHolder:Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->change_pwd_old:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/edit/CustomEditText;

    iput-object v1, v0, Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;->oldPwd:Lcom/chipsea/view/edit/CustomEditText;

    .line 80
    iget-object v0, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->mHolder:Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->change_pwd_new:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/edit/CustomEditText;

    iput-object v1, v0, Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;->newPwd:Lcom/chipsea/view/edit/CustomEditText;

    .line 81
    iget-object v0, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->mHolder:Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->change_pwd_new_sure:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/chipsea/view/edit/CustomEditText;

    iput-object p1, v0, Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;->surePwd:Lcom/chipsea/view/edit/CustomEditText;

    .line 83
    iget-object p1, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->mHolder:Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;->cancel:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 84
    iget-object p1, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->mHolder:Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;->sure:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {p1, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private showToast(I)V
    .registers 4

    .line 141
    iget-object v0, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->context:Landroid/content/Context;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private showToast(Ljava/lang/String;)V
    .registers 4

    .line 137
    iget-object v0, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->context:Landroid/content/Context;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method public getNewPassWoed()Ljava/lang/String;
    .registers 2

    .line 88
    iget-object v0, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->mHolder:Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;

    if-eqz v0, :cond_f

    .line 89
    iget-object v0, v0, Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;->surePwd:Lcom/chipsea/view/edit/CustomEditText;

    invoke-virtual {v0}, Lcom/chipsea/view/edit/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_f
    const/4 v0, 0x0

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 96
    iget-object v0, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->mHolder:Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;->sure:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v0, :cond_88

    .line 97
    iget-object p1, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->mHolder:Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;->oldPwd:Lcom/chipsea/view/edit/CustomEditText;

    invoke-virtual {p1}, Lcom/chipsea/view/edit/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, ""

    .line 98
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    .line 99
    sget p1, Lcom/leaone/btcontrol/view_library/R$string;->settingOldPwdTip:I

    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/PwdChangDialog;->showToast(I)V

    return-void

    .line 102
    :cond_20
    iget-object v1, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->mHolder:Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;->newPwd:Lcom/chipsea/view/edit/CustomEditText;

    invoke-virtual {v1}, Lcom/chipsea/view/edit/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->newPassword:Ljava/lang/String;

    .line 103
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3a

    .line 104
    sget p1, Lcom/leaone/btcontrol/view_library/R$string;->settingNewPwdTip:I

    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/PwdChangDialog;->showToast(I)V

    return-void

    .line 108
    :cond_3a
    iget-object v1, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->mHolder:Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;->surePwd:Lcom/chipsea/view/edit/CustomEditText;

    invoke-virtual {v1}, Lcom/chipsea/view/edit/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 109
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_52

    .line 110
    sget p1, Lcom/leaone/btcontrol/view_library/R$string;->rlPwdInputTip:I

    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/PwdChangDialog;->showToast(I)V

    return-void

    .line 114
    :cond_52
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x12

    if-gt v0, v2, :cond_82

    const/4 v2, 0x6

    if-ge v0, v2, :cond_5e

    goto :goto_82

    .line 120
    :cond_5e
    iget-object v0, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->newPassword:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6c

    .line 121
    sget p1, Lcom/leaone/btcontrol/view_library/R$string;->settingSamPwdTip:I

    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/PwdChangDialog;->showToast(I)V

    return-void

    .line 125
    :cond_6c
    iget-object v0, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->newPassword:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7a

    .line 126
    sget p1, Lcom/leaone/btcontrol/view_library/R$string;->settingDiffrentPwdTip:I

    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/PwdChangDialog;->showToast(I)V

    return-void

    .line 130
    :cond_7a
    iget-object v0, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->mApi:Lcom/chipsea/code/business/ApiImpl;

    iget-object v1, p0, Lcom/chipsea/view/dialog/PwdChangDialog;->newPassword:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lcom/chipsea/code/business/ApiImpl;->passwordChange(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8b

    .line 116
    :cond_82
    :goto_82
    sget p1, Lcom/leaone/btcontrol/view_library/R$string;->rlLengthLimitTip:I

    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/PwdChangDialog;->showToast(I)V

    return-void

    .line 132
    :cond_88
    invoke-virtual {p0}, Lcom/chipsea/view/dialog/PwdChangDialog;->dismiss()V

    :goto_8b
    return-void
.end method
