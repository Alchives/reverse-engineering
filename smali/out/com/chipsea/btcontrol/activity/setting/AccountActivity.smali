.class public Lcom/chipsea/btcontrol/activity/setting/AccountActivity;
.super Lcom/chipsea/btcontrol/activity/CommonActivity;
.source "AccountActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/activity/setting/AccountActivity$ViewHolder;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "AccountActivity"


# instance fields
.field private mAccount:Lcom/chipsea/mode/AccountInfo;

.field private mDataEngine:Lcom/chipsea/code/engine/DataEngine;

.field private mViewHolder:Lcom/chipsea/btcontrol/activity/setting/AccountActivity$ViewHolder;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;-><init>()V

    return-void
.end method

.method private initView()V
    .registers 3

    .line 38
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/AccountActivity;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    .line 39
    new-instance v0, Lcom/chipsea/btcontrol/activity/setting/AccountActivity$ViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/activity/setting/AccountActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/setting/AccountActivity;Lcom/chipsea/btcontrol/activity/setting/AccountActivity$1;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/AccountActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/AccountActivity$ViewHolder;

    .line 40
    sget v1, Lcom/leaone/btcontrol/main/R$id;->account_value:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/AccountActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/AccountActivity$ViewHolder;->account:Lcom/chipsea/view/text/CustomTextView;

    .line 41
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/AccountActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/AccountActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->account_pw_button:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/AccountActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/AccountActivity$ViewHolder;->changePwdButotn:Landroid/widget/LinearLayout;

    .line 42
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/AccountActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/AccountActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/AccountActivity$ViewHolder;->changePwdButotn:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 44
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/AccountActivity;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/AccountActivity;->mAccount:Lcom/chipsea/mode/AccountInfo;

    .line 45
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/AccountActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/AccountActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/AccountActivity$ViewHolder;->account:Lcom/chipsea/view/text/CustomTextView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/setting/AccountActivity;->mAccount:Lcom/chipsea/mode/AccountInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/AccountInfo;->getEmail()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 32
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onCreate(Landroid/os/Bundle;)V

    .line 33
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_account:I

    sget v0, Lcom/leaone/btcontrol/main/R$string;->settingAccount:I

    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/setting/AccountActivity;->setContentSubView(II)V

    .line 34
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/AccountActivity;->initView()V

    return-void
.end method

.method protected onOtherClick(Landroid/view/View;)V
    .registers 5

    .line 50
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/AccountActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/AccountActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/AccountActivity$ViewHolder;->changePwdButotn:Landroid/widget/LinearLayout;

    if-ne p1, v0, :cond_24

    .line 51
    new-instance p1, Lcom/chipsea/view/dialog/PwdChangDialog;

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/AccountActivity;->mAccount:Lcom/chipsea/mode/AccountInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/AccountInfo;->getEmail()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/setting/AccountActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/AccountActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/setting/AccountActivity$ViewHolder;->changePwdButotn:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f666666    # 0.9f

    mul-float v1, v1, v2

    float-to-int v1, v1

    const/4 v2, -0x2

    invoke-direct {p1, p0, v0, v1, v2}, Lcom/chipsea/view/dialog/PwdChangDialog;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    .line 53
    invoke-virtual {p1}, Lcom/chipsea/view/dialog/PwdChangDialog;->showDialog()V

    :cond_24
    return-void
.end method
