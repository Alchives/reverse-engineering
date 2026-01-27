.class public Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;
.super Lcom/chipsea/btcontrol/activity/CommonActivity;
.source "AboutOkOkActivity.java"


# instance fields
.field private api:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

.field private check:Lcom/chipsea/view/text/CustomTextView;

.field private mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

.field private mTipDialog:Lcom/chipsea/view/dialog/TipDialog;

.field private version:Lcom/chipsea/view/text/CustomTextView;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;)V
    .registers 1

    .line 24
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->closeLoadDialog()V

    return-void
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;)Lcom/chipsea/view/dialog/TipDialog;
    .registers 1

    .line 24
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->mTipDialog:Lcom/chipsea/view/dialog/TipDialog;

    return-object p0
.end method

.method static synthetic access$102(Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;Lcom/chipsea/view/dialog/TipDialog;)Lcom/chipsea/view/dialog/TipDialog;
    .registers 2

    .line 24
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->mTipDialog:Lcom/chipsea/view/dialog/TipDialog;

    return-object p1
.end method

.method static synthetic access$200(Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;)Lcom/chipsea/view/dialog/LoadDialog;
    .registers 1

    .line 24
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

    return-object p0
.end method

.method static synthetic access$300(Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;)Lcom/chipsea/btcontrol/helper/HttpsBusiness;
    .registers 1

    .line 24
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->api:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    return-object p0
.end method

.method private closeLoadDialog()V
    .registers 2

    .line 87
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

    if-eqz v0, :cond_7

    .line 88
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/LoadDialog;->dismiss()V

    :cond_7
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 33
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onCreate(Landroid/os/Bundle;)V

    .line 34
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_about_okok:I

    sget v0, Lcom/leaone/btcontrol/main/R$string;->settingAboutOkok:I

    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->setContentSubView(II)V

    .line 35
    invoke-static {p0}, Lcom/chipsea/view/dialog/LoadDialog;->getShowDialog(Landroid/content/Context;)Lcom/chipsea/view/dialog/LoadDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

    .line 36
    new-instance p1, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-direct {p1, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->api:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    .line 37
    new-instance v0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1;-><init>(Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;)V

    invoke-virtual {p1, v0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    .line 67
    sget p1, Lcom/leaone/btcontrol/main/R$id;->about_okok_version:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/chipsea/view/text/CustomTextView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->version:Lcom/chipsea/view/text/CustomTextView;

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget v1, Lcom/leaone/btcontrol/main/R$string;->settingVersion:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 69
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/code/engine/DataEngine;->getVersionName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 68
    invoke-virtual {p1, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 70
    sget p1, Lcom/leaone/btcontrol/main/R$id;->about_check_update:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/chipsea/view/text/CustomTextView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->check:Lcom/chipsea/view/text/CustomTextView;

    .line 71
    new-instance v0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$2;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$2;-><init>(Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;)V

    invoke-virtual {p1, v0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onDestroy()V
    .registers 1

    .line 82
    invoke-super {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onDestroy()V

    .line 83
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->closeLoadDialog()V

    return-void
.end method
