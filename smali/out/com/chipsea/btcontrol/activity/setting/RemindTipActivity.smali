.class public Lcom/chipsea/btcontrol/activity/setting/RemindTipActivity;
.super Landroid/app/Activity;
.source "RemindTipActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/activity/setting/RemindTipActivity$ViewHolder;
    }
.end annotation


# instance fields
.field private mViewHolder:Lcom/chipsea/btcontrol/activity/setting/RemindTipActivity$ViewHolder;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private initViews()V
    .registers 3

    .line 38
    new-instance v0, Lcom/chipsea/btcontrol/activity/setting/RemindTipActivity$ViewHolder;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/activity/setting/RemindTipActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/setting/RemindTipActivity;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindTipActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/RemindTipActivity$ViewHolder;

    .line 39
    sget v1, Lcom/leaone/btcontrol/main/R$id;->items_dialog_ok:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/RemindTipActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/RemindTipActivity$ViewHolder;->ok:Landroid/widget/TextView;

    .line 40
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindTipActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/RemindTipActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/RemindTipActivity$ViewHolder;->ok:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 27
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindTipActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/RemindTipActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/RemindTipActivity$ViewHolder;->ok:Landroid/widget/TextView;

    if-ne p1, v0, :cond_1e

    .line 28
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 29
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/setting/RemindTipActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-class v1, Lcom/chipsea/btcontrol/service/MusicService;

    invoke-virtual {v1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 30
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/setting/RemindTipActivity;->stopService(Landroid/content/Intent;)Z

    .line 33
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/setting/RemindTipActivity;->finish()V

    :cond_1e
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 20
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 21
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_remind_tip:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/setting/RemindTipActivity;->setContentView(I)V

    .line 22
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/RemindTipActivity;->initViews()V

    return-void
.end method
