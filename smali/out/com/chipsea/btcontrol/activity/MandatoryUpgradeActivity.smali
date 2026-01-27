.class public Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;
.super Landroid/app/Activity;
.source "MandatoryUpgradeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;
    }
.end annotation


# instance fields
.field private appInfo:Lcom/chipsea/mode/json/JsonAppUpdateInfo;

.field private mViewHolder:Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private init()V
    .registers 4

    .line 33
    new-instance v0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$1;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;

    .line 34
    sget v1, Lcom/leaone/btcontrol/main/R$id;->upgrade_tip:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;->tip:Lcom/chipsea/view/text/CustomTextView;

    .line 35
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->upgrade_cancle:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;->cancel:Lcom/chipsea/view/text/CustomTextView;

    .line 36
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->upgrade_sure:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;->sure:Lcom/chipsea/view/text/CustomTextView;

    .line 37
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->upgrade_mandatory:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;->mandatury:Lcom/chipsea/view/text/CustomTextView;

    .line 38
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->upgrade_usually:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;->usually:Landroid/widget/LinearLayout;

    .line 40
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;->cancel:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 41
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;->sure:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 42
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;->mandatury:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 44
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->appInfo:Lcom/chipsea/mode/json/JsonAppUpdateInfo;

    if-eqz v0, :cond_bf

    .line 45
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->isMandaturyUpgrade()Z

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz v0, :cond_73

    .line 46
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;->mandatury:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setVisibility(I)V

    .line 47
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;->usually:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_81

    .line 49
    :cond_73
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;->mandatury:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, v2}, Lcom/chipsea/view/text/CustomTextView;->setVisibility(I)V

    .line 50
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;->usually:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 52
    :goto_81
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;->tip:Lcom/chipsea/view/text/CustomTextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget v2, Lcom/leaone/btcontrol/main/R$string;->settingAppUpdateTestHas:I

    invoke-virtual {p0, v2}, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->appInfo:Lcom/chipsea/mode/json/JsonAppUpdateInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->getVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/leaone/btcontrol/main/R$string;->settingAppUpdateTime:I

    invoke-virtual {p0, v2}, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->appInfo:Lcom/chipsea/mode/json/JsonAppUpdateInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->getUpgrade_time()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    :cond_bf
    return-void
.end method

.method private isMandaturyUpgrade()Z
    .registers 3

    .line 57
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->appInfo:Lcom/chipsea/mode/json/JsonAppUpdateInfo;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->getRequired()Ljava/lang/String;

    move-result-object v0

    const-string v1, "y"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method private upgrade()V
    .registers 4

    .line 77
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 78
    sget v1, Lcom/leaone/btcontrol/main/R$string;->appName:I

    const-string v2, "titleId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 79
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->appInfo:Lcom/chipsea/mode/json/JsonAppUpdateInfo;

    const-string v2, "JsonAppUpdateInfo"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 80
    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method


# virtual methods
.method public finish()V
    .registers 3

    .line 90
    invoke-super {p0}, Landroid/app/Activity;->finish()V

    .line 91
    sget v0, Lcom/leaone/btcontrol/main/R$anim;->upgrade_alpha_out:I

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->overridePendingTransition(II)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 65
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;->sure:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v0, :cond_d

    .line 66
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->upgrade()V

    .line 67
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->finish()V

    goto :goto_29

    .line 68
    :cond_d
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;->cancel:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v0, :cond_17

    .line 69
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->finish()V

    goto :goto_29

    .line 70
    :cond_17
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;->mandatury:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v0, :cond_29

    .line 71
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->upgrade()V

    .line 72
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity$ViewHolder;->mandatury:Lcom/chipsea/view/text/CustomTextView;

    sget v0, Lcom/leaone/btcontrol/main/R$string;->handlerUpgrading:I

    invoke-virtual {p1, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    :cond_29
    :goto_29
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 26
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 27
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_mandatory_upgrade:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->setContentView(I)V

    .line 28
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "JsonAppUpdateInfo"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/json/JsonAppUpdateInfo;

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->appInfo:Lcom/chipsea/mode/json/JsonAppUpdateInfo;

    .line 29
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->init()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 4

    const/4 v0, 0x4

    if-ne p1, v0, :cond_14

    .line 97
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->isMandaturyUpgrade()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 98
    invoke-static {}, Lcom/chipsea/code/business/ActivityBusiness;->getInstance()Lcom/chipsea/code/business/ActivityBusiness;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/chipsea/code/business/ActivityBusiness;->AppExit(Landroid/content/Context;)V

    goto :goto_14

    .line 100
    :cond_11
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/MandatoryUpgradeActivity;->finish()V

    .line 103
    :cond_14
    :goto_14
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
