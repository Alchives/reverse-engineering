.class public Lcom/chipsea/btcontrol/activity/setting/RemindWeightDialog;
.super Landroid/app/Activity;
.source "RemindWeightDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/activity/setting/RemindWeightDialog$ViewHolder;
    }
.end annotation


# instance fields
.field private mViewHolder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightDialog$ViewHolder;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private initViews()V
    .registers 3

    .line 38
    new-instance v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightDialog$ViewHolder;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightDialog$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/setting/RemindWeightDialog;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightDialog;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightDialog$ViewHolder;

    .line 39
    sget v1, Lcom/leaone/btcontrol/main/R$id;->items_dialog_ok:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightDialog$ViewHolder;->ok:Landroid/widget/TextView;

    .line 40
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightDialog;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightDialog$ViewHolder;->ok:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 26
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightDialog;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightDialog$ViewHolder;->ok:Landroid/widget/TextView;

    if-ne p1, v0, :cond_18

    .line 27
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "com.leaone.btcontrol.en"

    const-string v1, "com.chipsea.btcontrol.service.MusicService"

    .line 28
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 30
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightDialog;->stopService(Landroid/content/Intent;)Z

    .line 33
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightDialog;->finish()V

    :cond_18
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 19
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 20
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->item_remind_weight_dialog:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightDialog;->setContentView(I)V

    .line 21
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightDialog;->initViews()V

    return-void
.end method
