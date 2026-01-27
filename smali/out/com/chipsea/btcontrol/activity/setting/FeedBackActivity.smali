.class public Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;
.super Lcom/chipsea/btcontrol/activity/CommonActivity;
.source "FeedBackActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity$ViewHolder;
    }
.end annotation


# instance fields
.field private api:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

.field private mViewHolder:Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity$ViewHolder;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;-><init>()V

    return-void
.end method

.method private initView()V
    .registers 3

    .line 31
    new-instance v0, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity$ViewHolder;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity$ViewHolder;

    .line 32
    sget v1, Lcom/leaone/btcontrol/main/R$id;->feed_back_content:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/edit/CustomEditText;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity$ViewHolder;->editText:Lcom/chipsea/view/edit/CustomEditText;

    .line 33
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->feed_back_send:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity$ViewHolder;->button:Lcom/chipsea/view/text/CustomTextView;

    .line 34
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity$ViewHolder;->button:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 35
    new-instance v0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;->api:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 25
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onCreate(Landroid/os/Bundle;)V

    .line 26
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_feed_back:I

    sget v0, Lcom/leaone/btcontrol/main/R$string;->settingFeedback:I

    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;->setContentSubView(II)V

    .line 27
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;->initView()V

    return-void
.end method

.method public onOtherClick(Landroid/view/View;)V
    .registers 4

    .line 45
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity$ViewHolder;->editText:Lcom/chipsea/view/edit/CustomEditText;

    invoke-virtual {p1}, Lcom/chipsea/view/edit/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_18

    .line 46
    sget p1, Lcom/leaone/btcontrol/main/R$string;->settingFeedBackTip:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;->showToast(I)V

    return-void

    .line 50
    :cond_18
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/engine/DataEngine;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object p1

    .line 51
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;->api:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-virtual {p1}, Lcom/chipsea/mode/AccountInfo;->getEmail()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity$ViewHolder;->editText:Lcom/chipsea/view/edit/CustomEditText;

    invoke-virtual {v1}, Lcom/chipsea/view/edit/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->feedback(Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;->api:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    new-instance v0, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity$1;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity$1;-><init>(Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;)V

    invoke-virtual {p1, v0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    return-void
.end method
