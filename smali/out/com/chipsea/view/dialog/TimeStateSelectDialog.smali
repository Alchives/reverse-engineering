.class public Lcom/chipsea/view/dialog/TimeStateSelectDialog;
.super Lcom/chipsea/view/dialog/BasePopudialog;
.source "TimeStateSelectDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;
    }
.end annotation


# instance fields
.field private mContext:Landroid/content/Context;

.field private mHolder:Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;

.field private rootView:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 21
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/BasePopudialog;-><init>(Landroid/content/Context;)V

    .line 22
    iput-object p1, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->mContext:Landroid/content/Context;

    .line 23
    invoke-direct {p0}, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->initRootView()V

    return-void
.end method

.method private initRootView()V
    .registers 4

    .line 27
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/view_library/R$layout;->item_time_state_select_view:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->rootView:Landroid/view/View;

    .line 29
    invoke-virtual {p0, v0}, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->setContentView(Landroid/view/View;)V

    const/4 v0, -0x1

    .line 30
    invoke-virtual {p0, v0}, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->setWidth(I)V

    .line 31
    invoke-virtual {p0, v0}, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->setHeight(I)V

    .line 32
    sget v0, Lcom/leaone/btcontrol/view_library/R$style;->popwindow_anim_style:I

    invoke-virtual {p0, v0}, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->setAnimationStyle(I)V

    .line 34
    new-instance v0, Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;

    invoke-direct {v0, p0}, Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;-><init>(Lcom/chipsea/view/dialog/TimeStateSelectDialog;)V

    iput-object v0, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;

    .line 35
    iget-object v1, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->rootView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/view_library/R$id;->item_time_cancle:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, v0, Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;->cancle:Landroid/view/View;

    .line 36
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;

    iget-object v1, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->rootView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/view_library/R$id;->item_time_state_1:I

    .line 37
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;->state1:Landroid/widget/TextView;

    .line 38
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;

    iget-object v1, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->rootView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/view_library/R$id;->item_time_state_2:I

    .line 39
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;->state2:Landroid/widget/TextView;

    .line 40
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;

    iget-object v1, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->rootView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/view_library/R$id;->item_time_state_3:I

    .line 41
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;->state3:Landroid/widget/TextView;

    .line 42
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;

    iget-object v1, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->rootView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/view_library/R$id;->item_time_state_cancle:I

    .line 43
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;->timeCancle:Landroid/widget/TextView;

    .line 45
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;->cancle:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 46
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;->state1:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 47
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;->state2:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 48
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;->state3:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 49
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;->timeCancle:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 62
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;->state1:Landroid/widget/TextView;

    if-ne p1, v0, :cond_12

    .line 63
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->onChangedListener:Lcom/chipsea/code/listener/OnChangedListener;

    if-eqz v0, :cond_35

    .line 64
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->onChangedListener:Lcom/chipsea/code/listener/OnChangedListener;

    sget v1, Lcom/leaone/btcontrol/view_library/R$string;->justOne:I

    invoke-interface {v0, p1, v1}, Lcom/chipsea/code/listener/OnChangedListener;->OnChanged(Landroid/view/View;I)V

    goto :goto_35

    .line 66
    :cond_12
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;->state2:Landroid/widget/TextView;

    if-ne p1, v0, :cond_24

    .line 67
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->onChangedListener:Lcom/chipsea/code/listener/OnChangedListener;

    if-eqz v0, :cond_35

    .line 68
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->onChangedListener:Lcom/chipsea/code/listener/OnChangedListener;

    sget v1, Lcom/leaone/btcontrol/view_library/R$string;->everyDay:I

    invoke-interface {v0, p1, v1}, Lcom/chipsea/code/listener/OnChangedListener;->OnChanged(Landroid/view/View;I)V

    goto :goto_35

    .line 70
    :cond_24
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/TimeStateSelectDialog$ViewHolder;->state3:Landroid/widget/TextView;

    if-ne p1, v0, :cond_35

    .line 71
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->onChangedListener:Lcom/chipsea/code/listener/OnChangedListener;

    if-eqz v0, :cond_35

    .line 72
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->onChangedListener:Lcom/chipsea/code/listener/OnChangedListener;

    sget v1, Lcom/leaone/btcontrol/view_library/R$string;->monToFri:I

    invoke-interface {v0, p1, v1}, Lcom/chipsea/code/listener/OnChangedListener;->OnChanged(Landroid/view/View;I)V

    .line 75
    :cond_35
    :goto_35
    invoke-virtual {p0}, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->dismiss()V

    return-void
.end method
