.class public Lcom/chipsea/btcontrol/activity/account/LogonActivity;
.super Landroid/app/Activity;
.source "LogonActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;
    }
.end annotation


# instance fields
.field private mDataEngine:Lcom/chipsea/code/engine/DataEngine;

.field private mViewHolder:Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private initLoginButton()V
    .registers 4

    .line 77
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;->login:Lcom/chipsea/view/text/CustomTextView;

    sget v1, Lcom/leaone/btcontrol/main/R$drawable;->white_corner_box:I

    .line 78
    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setBackgroundResource(I)V

    .line 79
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;->login:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/leaone/btcontrol/main/R$color;->activityBackground:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setTextColor(I)V

    .line 81
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;->register:Lcom/chipsea/view/text/CustomTextView;

    sget v1, Lcom/leaone/btcontrol/main/R$drawable;->transpatrent_solid_white_stroke_box:I

    .line 82
    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setBackgroundResource(I)V

    .line 83
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;->register:Lcom/chipsea/view/text/CustomTextView;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setTextColor(I)V

    return-void
.end method

.method private initRegesterButton()V
    .registers 4

    .line 87
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;->register:Lcom/chipsea/view/text/CustomTextView;

    sget v1, Lcom/leaone/btcontrol/main/R$drawable;->white_corner_box:I

    .line 88
    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setBackgroundResource(I)V

    .line 89
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;->register:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/leaone/btcontrol/main/R$color;->activityBackground:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setTextColor(I)V

    .line 91
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;->login:Lcom/chipsea/view/text/CustomTextView;

    sget v1, Lcom/leaone/btcontrol/main/R$drawable;->transpatrent_solid_white_stroke_box:I

    .line 92
    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setBackgroundResource(I)V

    .line 93
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;->login:Lcom/chipsea/view/text/CustomTextView;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setTextColor(I)V

    return-void
.end method

.method private initView()V
    .registers 3

    .line 32
    new-instance v0, Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/account/LogonActivity;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;

    .line 33
    sget v1, Lcom/leaone/btcontrol/main/R$id;->logon_visitor:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;->visitor:Lcom/chipsea/view/text/CustomTextView;

    .line 34
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->logon_register:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;->register:Lcom/chipsea/view/text/CustomTextView;

    .line 35
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->logon_login:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;->login:Lcom/chipsea/view/text/CustomTextView;

    .line 36
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->logon_liences:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;->liences:Lcom/chipsea/view/text/CustomTextView;

    .line 38
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;->visitor:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 39
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;->register:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 40
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;->login:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 41
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;->liences:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 43
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 56
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;->visitor:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v0, :cond_16

    .line 58
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p1}, Lcom/chipsea/code/engine/DataEngine;->creatVisitorAccount()V

    .line 59
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 60
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->finish()V

    goto :goto_47

    .line 61
    :cond_16
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;->register:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v0, :cond_27

    .line 62
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->initRegesterButton()V

    .line 63
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_47

    .line 64
    :cond_27
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;->login:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v0, :cond_38

    .line 65
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->initLoginButton()V

    .line 66
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/chipsea/btcontrol/activity/account/LoginActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_47

    .line 67
    :cond_38
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/account/LogonActivity$ViewHolder;->liences:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v0, :cond_46

    .line 68
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/chipsea/btcontrol/activity/setting/LiencesActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_47

    :cond_46
    const/4 p1, 0x0

    :goto_47
    if-eqz p1, :cond_53

    .line 71
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->startActivity(Landroid/content/Intent;)V

    .line 72
    sget p1, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget v0, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->overridePendingTransition(II)V

    :cond_53
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 25
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 26
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_logon:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->setContentView(I)V

    .line 27
    invoke-static {}, Lcom/chipsea/code/business/ActivityBusiness;->getInstance()Lcom/chipsea/code/business/ActivityBusiness;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/chipsea/code/business/ActivityBusiness;->addActivity(Landroid/app/Activity;)V

    .line 28
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/account/LogonActivity;->initView()V

    return-void
.end method
