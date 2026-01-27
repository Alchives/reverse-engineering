.class public Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;
.super Lcom/chipsea/btcontrol/activity/CommonActivity;
.source "GoogleFitActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "GoogleFitActivity"


# instance fields
.field private connectView:Lcom/chipsea/view/text/CustomTextView;

.field private mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

.field private newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

.field private tip:Lcom/chipsea/view/text/CustomTextView;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;)Lcom/chipsea/code/business/NewGoogleFit;
    .registers 1

    .line 21
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    return-object p0
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;)Lcom/chipsea/view/text/CustomTextView;
    .registers 1

    .line 21
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->connectView:Lcom/chipsea/view/text/CustomTextView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;)Lcom/chipsea/view/dialog/LoadDialog;
    .registers 1

    .line 21
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

    return-object p0
.end method

.method private closeLoadDailog()V
    .registers 2

    .line 94
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

    if-eqz v0, :cond_7

    .line 95
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/LoadDialog;->dismiss()V

    :cond_7
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    .line 70
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "+++\u8fd4\u56de\u503c++"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "GoogleFitActivity"

    invoke-static {v0, p3}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p3, 0x0

    const/4 v0, -0x1

    if-ne p2, v0, :cond_47

    .line 73
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    iget p2, p2, Lcom/chipsea/code/business/NewGoogleFit;->GOOGLE_FIT_PERMISSIONS_REQUEST_CODE:I

    if-ne p1, p2, :cond_3c

    .line 75
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/chipsea/code/business/NewGoogleFit;->setGoogleFitEnable(Z)V

    .line 76
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->connectView:Lcom/chipsea/view/text/CustomTextView;

    sget p2, Lcom/leaone/btcontrol/main/R$string;->settingGoogleFitdis:I

    invoke-virtual {p1, p2}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    .line 77
    sget p1, Lcom/leaone/btcontrol/main/R$string;->settingGoogleFitSuccess:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->showToast(I)V

    .line 78
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->tip:Lcom/chipsea/view/text/CustomTextView;

    sget p2, Lcom/leaone/btcontrol/main/R$string;->settingGoogleFitTip:I

    invoke-virtual {p1, p2}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    goto :goto_51

    .line 81
    :cond_3c
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    invoke-virtual {p1, p3}, Lcom/chipsea/code/business/NewGoogleFit;->setGoogleFitEnable(Z)V

    .line 82
    sget p1, Lcom/leaone/btcontrol/main/R$string;->settingGoogleFitFailed:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->showToast(I)V

    goto :goto_51

    .line 87
    :cond_47
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    invoke-virtual {p1, p3}, Lcom/chipsea/code/business/NewGoogleFit;->setGoogleFitEnable(Z)V

    .line 88
    sget p1, Lcom/leaone/btcontrol/main/R$string;->settingGoogleFitFailed:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->showToast(I)V

    .line 91
    :goto_51
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->closeLoadDailog()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 30
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onCreate(Landroid/os/Bundle;)V

    .line 31
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_google_fit:I

    sget v0, Lcom/leaone/btcontrol/main/R$string;->settingGoogleFit:I

    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->setContentSubView(II)V

    .line 32
    sget p1, Lcom/leaone/btcontrol/main/R$id;->google_fit_connect:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/chipsea/view/text/CustomTextView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->connectView:Lcom/chipsea/view/text/CustomTextView;

    .line 33
    sget p1, Lcom/leaone/btcontrol/main/R$id;->google_fit_tip:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/chipsea/view/text/CustomTextView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->tip:Lcom/chipsea/view/text/CustomTextView;

    .line 34
    invoke-static {p0}, Lcom/chipsea/view/dialog/LoadDialog;->getShowDialog(Landroid/content/Context;)Lcom/chipsea/view/dialog/LoadDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

    .line 35
    new-instance p1, Lcom/chipsea/code/business/NewGoogleFit;

    invoke-direct {p1, p0}, Lcom/chipsea/code/business/NewGoogleFit;-><init>(Landroidx/fragment/app/FragmentActivity;)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    .line 36
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->connectView:Lcom/chipsea/view/text/CustomTextView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/chipsea/view/text/CustomTextView;->setVisibility(I)V

    .line 43
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    invoke-virtual {p1}, Lcom/chipsea/code/business/NewGoogleFit;->isGooglePlayOK()Z

    move-result p1

    if-nez p1, :cond_40

    .line 44
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->tip:Lcom/chipsea/view/text/CustomTextView;

    sget v0, Lcom/leaone/btcontrol/main/R$string;->settingGoogleFitPlayServer:I

    invoke-virtual {p1, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    .line 47
    :cond_40
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->connectView:Lcom/chipsea/view/text/CustomTextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/chipsea/view/text/CustomTextView;->setVisibility(I)V

    .line 48
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->newGoogleFit:Lcom/chipsea/code/business/NewGoogleFit;

    invoke-virtual {p1}, Lcom/chipsea/code/business/NewGoogleFit;->isGoogleFitEnable()Z

    move-result p1

    if-eqz p1, :cond_56

    .line 49
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->connectView:Lcom/chipsea/view/text/CustomTextView;

    sget v0, Lcom/leaone/btcontrol/main/R$string;->settingGoogleFitdis:I

    invoke-virtual {p1, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    goto :goto_5d

    .line 51
    :cond_56
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->connectView:Lcom/chipsea/view/text/CustomTextView;

    sget v0, Lcom/leaone/btcontrol/main/R$string;->settingGoogleFit:I

    invoke-virtual {p1, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    .line 53
    :goto_5d
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->connectView:Lcom/chipsea/view/text/CustomTextView;

    new-instance v0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity$1;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity$1;-><init>(Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;)V

    invoke-virtual {p1, v0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onDestroy()V
    .registers 2

    .line 101
    invoke-super {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onDestroy()V

    .line 102
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->closeLoadDailog()V

    const/4 v0, 0x0

    .line 103
    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

    return-void
.end method
