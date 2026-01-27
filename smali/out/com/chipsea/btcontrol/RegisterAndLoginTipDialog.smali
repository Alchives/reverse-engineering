.class public Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;
.super Lcom/chipsea/view/dialog/BaseDialog;
.source "RegisterAndLoginTipDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$ViewHolder;
    }
.end annotation


# instance fields
.field private instance:Landroid/app/Activity;

.field private mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

.field private mViewHolder:Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$ViewHolder;


# direct methods
.method public constructor <init>(Landroid/app/Activity;II)V
    .registers 6

    .line 27
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/BaseDialog;-><init>(Landroid/content/Context;)V

    .line 28
    iput-object p1, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->instance:Landroid/app/Activity;

    .line 29
    new-instance v0, Landroid/app/Dialog;

    sget v1, Lcom/leaone/btcontrol/main/R$style;->dialog_style:I

    invoke-direct {v0, p1, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->dialog:Landroid/app/Dialog;

    .line 30
    iget-object v0, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->dialog:Landroid/app/Dialog;

    new-instance v1, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$1;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$1;-><init>(Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 36
    invoke-static {p1}, Lcom/chipsea/view/dialog/LoadDialog;->getShowDialog(Landroid/content/Context;)Lcom/chipsea/view/dialog/LoadDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

    .line 37
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/main/R$layout;->item_register_login_tip_dialog:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 38
    iget-object v0, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->dialog:Landroid/app/Dialog;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/app/Dialog;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 39
    new-instance p2, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$ViewHolder;

    invoke-direct {p2, p0}, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$ViewHolder;-><init>(Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;)V

    iput-object p2, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->mViewHolder:Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$ViewHolder;

    .line 40
    sget p3, Lcom/leaone/btcontrol/main/R$id;->item_r_l_cancle:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    iput-object p3, p2, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$ViewHolder;->cancle:Landroid/widget/ImageView;

    .line 41
    iget-object p2, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->mViewHolder:Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$ViewHolder;

    sget p3, Lcom/leaone/btcontrol/main/R$id;->item_r_l_login:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p2, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$ViewHolder;->login:Landroid/widget/TextView;

    .line 42
    iget-object p2, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->mViewHolder:Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$ViewHolder;

    sget p3, Lcom/leaone/btcontrol/main/R$id;->item_r_l_register:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p2, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$ViewHolder;->register:Landroid/widget/TextView;

    .line 44
    iget-object p1, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->mViewHolder:Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$ViewHolder;->cancle:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 45
    iget-object p1, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->mViewHolder:Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$ViewHolder;->login:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 46
    iget-object p1, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->mViewHolder:Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$ViewHolder;->register:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;)V
    .registers 1

    .line 20
    invoke-direct {p0}, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->clossLoadDialog()V

    return-void
.end method

.method private clossLoadDialog()V
    .registers 2

    .line 67
    iget-object v0, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

    if-eqz v0, :cond_7

    .line 68
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/LoadDialog;->dismiss()V

    :cond_7
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 52
    iget-object v0, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->mViewHolder:Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$ViewHolder;->cancle:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_7

    goto :goto_54

    .line 53
    :cond_7
    iget-object v0, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->mViewHolder:Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$ViewHolder;->login:Landroid/widget/TextView;

    if-ne p1, v0, :cond_2e

    .line 54
    iget-object p1, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->instance:Landroid/app/Activity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->context:Landroid/content/Context;

    const-class v2, Lcom/chipsea/btcontrol/activity/account/LoginActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 55
    iget-object p1, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->instance:Landroid/app/Activity;

    sget v0, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget v1, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {p1, v0, v1}, Landroid/app/Activity;->overridePendingTransition(II)V

    .line 56
    invoke-static {}, Lcom/chipsea/code/business/ActivityBusiness;->getInstance()Lcom/chipsea/code/business/ActivityBusiness;

    move-result-object p1

    iget-object v0, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->instance:Landroid/app/Activity;

    invoke-virtual {p1, v0}, Lcom/chipsea/code/business/ActivityBusiness;->addActivity(Landroid/app/Activity;)V

    goto :goto_54

    .line 57
    :cond_2e
    iget-object v0, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->mViewHolder:Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog$ViewHolder;->register:Landroid/widget/TextView;

    if-ne p1, v0, :cond_54

    .line 58
    iget-object p1, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->instance:Landroid/app/Activity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->context:Landroid/content/Context;

    const-class v2, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 59
    iget-object p1, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->instance:Landroid/app/Activity;

    sget v0, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget v1, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {p1, v0, v1}, Landroid/app/Activity;->overridePendingTransition(II)V

    .line 60
    invoke-static {}, Lcom/chipsea/code/business/ActivityBusiness;->getInstance()Lcom/chipsea/code/business/ActivityBusiness;

    move-result-object p1

    iget-object v0, p0, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->instance:Landroid/app/Activity;

    invoke-virtual {p1, v0}, Lcom/chipsea/code/business/ActivityBusiness;->addActivity(Landroid/app/Activity;)V

    .line 62
    :cond_54
    :goto_54
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/RegisterAndLoginTipDialog;->dismiss()V

    return-void
.end method
