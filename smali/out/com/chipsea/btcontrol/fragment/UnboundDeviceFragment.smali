.class public Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;
.super Lcom/chipsea/btcontrol/newversion/view/fragment/BaseFragment;
.source "UnboundDeviceFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;
    }
.end annotation


# instance fields
.field private mViewHolder:Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/BaseFragment;-><init>()V

    return-void
.end method

.method private initView(Landroid/view/View;)V
    .registers 4

    .line 30
    new-instance v0, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;-><init>(Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$1;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;

    .line 31
    sget v1, Lcom/leaone/btcontrol/main/R$id;->about_okok:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;->about:Landroid/widget/TextView;

    .line 32
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->bound_okok:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;->bound:Landroid/widget/TextView;

    .line 33
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->setting_back:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;->back:Landroid/widget/ImageView;

    .line 34
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->title_ll:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, v0, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;->titleLl:Landroid/widget/LinearLayout;

    .line 35
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;->titleLl:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 36
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;->titleLl:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$color;->activityBackground:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 38
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;->about:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 39
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;->bound:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 40
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;->back:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 52
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;->about:Landroid/widget/TextView;

    if-ne p1, v0, :cond_7

    goto :goto_37

    .line 54
    :cond_7
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;->bound:Landroid/widget/TextView;

    if-ne p1, v0, :cond_2c

    .line 55
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 56
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;->startActivity(Landroid/content/Intent;)V

    .line 57
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;->instance:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    .line 58
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget v1, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/FragmentActivity;->overridePendingTransition(II)V

    goto :goto_37

    .line 59
    :cond_2c
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;->back:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_37

    .line 60
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;->instance:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :cond_37
    :goto_37
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5

    .line 23
    sget p3, Lcom/leaone/btcontrol/main/R$layout;->activity_device_unbound:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 24
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;->initView(Landroid/view/View;)V

    return-object p1
.end method
